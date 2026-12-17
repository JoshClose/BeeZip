//! Opening an archive: input → codec decoders → format (docs/M1.md §2, docs/M3.md §3.2).
//!
//! The input is an [`Input`]: a file, a numbered volume set joined by [`VolumeReader`], or
//! either seen from an offset (the 7z inside an SFX). Every format reads through it, so zip,
//! tar and the stream view read volume sets with no code of their own.

use std::{
    fs::File,
    io::{self, BufReader, Read, Seek, SeekFrom},
    path::{Path, PathBuf},
    time::SystemTime,
};

use crate::{
    CodecId, Ctx, Error, Limits, Result,
    backend::External,
    detect::{Detection, detect_path},
    format::{
        ArchiveReader, FormatId, ace::AceReader, ar::ArReader, arc::ArcReader, arj::ArjReader,
        bhive::BhiveReader, cab::CabReader, chm, cpio::CpioReader, cramfs, deb::DebReader,
        dmg::DmgReader, iso::IsoReader, lzh::LzhReader, msi, nsis, pkg::PkgReader, rar::RarReader,
        rpm::RpmReader, sevenz::SevenZReader, squashfs::SquashfsReader, stream::StreamReader,
        tar::TarReader, volume::DiskReader, wim, xar::XarReader, zip::ZipReader, zoo::ZooReader,
    },
    io::{BUF_SIZE, Counter, CountingReader},
    limits::{Budget, Guarded, RatioGuard},
    names::NameDecoding,
    volume::{Gaps, VolumeReader, numbered_name, truncated_hint},
};

/// How to open an archive.
#[derive(Debug, Clone)]
pub struct OpenOptions {
    pub limits: Limits,
    /// The job's `max_total_bytes` budget; share it with the `FsSink`.
    pub budget: Budget,
    /// How names stored as bytes are read (docs/M5.md §6).
    pub names: NameDecoding,
    /// Workers for reading: extracting a zip to disk and decoding xz (docs/M6.md §6.3, §6.4).
    /// `0` is one per logical core; `1`, the default here, reads on the job's thread only.
    pub threads: u32,
    /// A zip with fewer files than this to extract is extracted on the job's thread: workers
    /// cost more than they save on a few files. 64; tests lower it.
    pub min_parallel_files: usize,
    /// Open a `.bhive` whose index is missing or damaged from the records before its cells,
    /// listing what they still hold (docs/bhive.md §8). Without it such an archive is `Corrupt`.
    pub recover: bool,
    /// Open this version of a `.bhive` added to in place, numbered from 1 for the first
    /// (docs/bhive.md §6.3), instead of the current one. Another format, or a version the
    /// archive doesn't have, is `InvalidArgs`.
    pub version: Option<u32>,
}

impl Default for OpenOptions {
    fn default() -> Self {
        Self {
            limits: Limits::default(),
            budget: Budget::default(),
            names: NameDecoding::default(),
            threads: 1,
            min_parallel_files: 64,
            recover: false,
            version: None,
        }
    }
}

impl OpenOptions {
    pub fn new(limits: Limits) -> Self {
        let budget = Budget::new(&limits);
        Self {
            limits,
            budget,
            ..Self::default()
        }
    }

    /// The same, reading names with `names`.
    pub fn with_names(self, names: NameDecoding) -> Self {
        Self { names, ..self }
    }

    /// The same, with `threads` workers for reading.
    pub fn with_threads(self, threads: u32) -> Self {
        Self { threads, ..self }
    }
}

#[derive(Debug)]
enum InputKind {
    File(File),
    Volumes(VolumeReader),
}

/// One `Read + Seek` input. Positions are relative to `start`, so an archive inside an SFX
/// reads as if it began the file.
#[derive(Debug)]
pub struct Input {
    inner: InputKind,
    start: u64,
    /// Bytes from `start` to the end.
    len: u64,
}

impl Input {
    /// A plain file, from its start.
    pub fn file(file: File) -> Result<Self> {
        let len = file
            .metadata()
            .map_err(|e| Error::io("reading the file", &e))?
            .len();
        Ok(Self {
            inner: InputKind::File(file),
            start: 0,
            len,
        })
    }

    /// From `start` on: the archive inside a self-extracting executable.
    pub fn from_offset(mut self, start: u64) -> Result<Self> {
        let start = self.start + start.min(self.len);
        self.len = self.len.saturating_sub(start - self.start);
        self.start = start;
        self.seek(SeekFrom::Start(0))
            .map_err(|e| Error::io("seeking in the file", &e))?;
        Ok(self)
    }

    pub fn len(&self) -> u64 {
        self.len
    }

    pub fn is_empty(&self) -> bool {
        self.len == 0
    }

    /// Where a volume set's bytes are missing (volume.rs), in order: reading there is
    /// `Corrupt`. Empty for a plain file.
    pub fn holes(&self) -> Vec<std::ops::Range<u64>> {
        match &self.inner {
            InputKind::File(_) => Vec::new(),
            InputKind::Volumes(v) => v
                .holes()
                .into_iter()
                .filter(|h| h.end > self.start)
                .map(|h| h.start.saturating_sub(self.start)..h.end - self.start)
                .collect(),
        }
    }
}

impl Read for Input {
    fn read(&mut self, buf: &mut [u8]) -> io::Result<usize> {
        match &mut self.inner {
            InputKind::File(f) => f.read(buf),
            InputKind::Volumes(v) => v.read(buf),
        }
    }
}

impl Seek for Input {
    fn seek(&mut self, pos: SeekFrom) -> io::Result<u64> {
        let abs = match pos {
            SeekFrom::Start(n) => SeekFrom::Start(self.start.saturating_add(n)),
            SeekFrom::End(d) => SeekFrom::End(d),
            SeekFrom::Current(d) => SeekFrom::Current(d),
        };
        let at = match &mut self.inner {
            InputKind::File(f) => f.seek(abs)?,
            InputKind::Volumes(v) => v.seek(abs)?,
        };
        if at < self.start {
            let back = SeekFrom::Start(self.start);
            match &mut self.inner {
                InputKind::File(f) => f.seek(back)?,
                InputKind::Volumes(v) => v.seek(back)?,
            };
            return Err(io::Error::new(
                io::ErrorKind::InvalidInput,
                "seek before the start of the archive",
            ));
        }
        Ok(at - self.start)
    }
}

/// An input and the codecs to decode it with. Readers reopen it to make another pass.
#[derive(Debug, Clone)]
pub struct Source {
    /// The file, or a set's first part.
    pub path: PathBuf,
    /// Every part of a volume set, first part first; just `path` for a plain file.
    pub volumes: Vec<PathBuf>,
    /// The volumes are a numbered set, read joined. RAR's own volumes aren't joined: UnRAR
    /// opens them one by one.
    pub joined: bool,
    /// Where the archive starts in the input (inside an SFX).
    pub offset: u64,
    pub codecs: Vec<CodecId>,
    pub limits: Limits,
    pub budget: Budget,
    /// How names stored as bytes are read.
    pub names: NameDecoding,
    /// Workers for reading, as [`OpenOptions::threads`] gives them.
    pub threads: u32,
    pub min_parallel_files: usize,
    /// As [`OpenOptions::recover`] says.
    pub recover: bool,
    /// As [`OpenOptions::version`] says.
    pub version: Option<u32>,
    /// Bytes of the input read so far in the current pass: progress and the ratio limit.
    pub counter: Counter,
    /// The input's size: the whole set's for a volume set.
    pub size: u64,
    pub modified: Option<SystemTime>,
    /// The joined set's reader, kept so each pass reuses the sizes taken when it opened.
    set: Option<std::sync::Arc<VolumeReader>>,
}

impl Source {
    /// A plain file.
    pub fn new(path: &Path, codecs: Vec<CodecId>, opts: &OpenOptions) -> Result<Self> {
        Self::with_volumes(&[path.to_path_buf()], false, codecs, opts)
    }

    /// `volumes`, joined when `joined` (a numbered set).
    pub fn with_volumes(
        volumes: &[PathBuf],
        joined: bool,
        codecs: Vec<CodecId>,
        opts: &OpenOptions,
    ) -> Result<Self> {
        Self::with_gaps(volumes, &Gaps::default(), joined, codecs, opts)
    }

    /// As [`with_volumes`](Self::with_volumes), with a joined set read through the holes
    /// detection found in it ([`VolumeReader::with_gaps`]).
    pub fn with_gaps(
        volumes: &[PathBuf],
        gaps: &Gaps,
        joined: bool,
        codecs: Vec<CodecId>,
        opts: &OpenOptions,
    ) -> Result<Self> {
        let path = volumes
            .first()
            .cloned()
            .ok_or_else(|| Error::invalid_args("no input"))?;
        let meta = std::fs::metadata(&path)
            .map_err(|e| Error::io(format!("opening {}", path.display()), &e))?;
        let (size, set) = if joined {
            let set = VolumeReader::with_gaps(volumes, gaps)?;
            (set.len(), Some(std::sync::Arc::new(set)))
        } else {
            (meta.len(), None)
        };
        Ok(Self {
            path,
            volumes: volumes.to_vec(),
            joined,
            offset: 0,
            codecs,
            limits: opts.limits.clone(),
            budget: opts.budget.clone(),
            names: opts.names,
            threads: opts.threads,
            min_parallel_files: opts.min_parallel_files,
            recover: opts.recover,
            version: opts.version,
            counter: Counter::new(),
            size,
            modified: meta.modified().ok(),
            set,
        })
    }

    /// The input from the archive's start, not counted.
    pub fn input(&self) -> Result<Input> {
        let input = match &self.set {
            Some(set) => {
                let r = set.reopen();
                let len = r.len();
                Input {
                    inner: InputKind::Volumes(r),
                    start: 0,
                    len,
                }
            }
            None => {
                let file = File::open(&self.path)
                    .map_err(|e| Error::io(format!("opening {}", self.path.display()), &e))?;
                Input::file(file)?
            }
        };
        if self.offset > 0 {
            input.from_offset(self.offset)
        } else {
            Ok(input)
        }
    }

    /// The raw input, counted from zero.
    pub fn open_file(&self) -> Result<CountingReader<Input>> {
        let input = self.input()?;
        self.counter.set(0);
        Ok(CountingReader::new(input, self.counter.clone()))
    }

    /// The decoded stream, from the start. An outermost xz layer is decoded on several
    /// threads when `threads` allows and the file has the blocks for it (docs/M6.md §6.4).
    pub fn open_stream(&self) -> Result<Box<dyn Read + Send>> {
        let mt = match self.codecs.split_first() {
            Some((CodecId::Xz, rest)) if self.threads != 1 => crate::codec::xz_decoder_mt(
                self.input()?,
                &self.limits,
                self.threads,
                &self.counter,
            )
            .map(|r| (r, rest)),
            _ => None,
        };
        let (mut r, rest) = match mt {
            Some(mt) => mt,
            None => {
                let file = BufReader::with_capacity(BUF_SIZE, self.open_file()?);
                (Box::new(file) as Box<dyn Read + Send>, &self.codecs[..])
            }
        };
        for c in rest {
            r = c.decoder(r, &self.limits)?;
        }
        Ok(r)
    }

    /// Wraps an entry's data in the ratio and total-size checks.
    pub fn guard<R: Read>(&self, data: R) -> Guarded<R> {
        Guarded::new(
            data,
            RatioGuard::new(&self.counter, &self.limits),
            self.budget.clone(),
        )
    }

    /// The input's name: the joined name for a numbered set (`a.7z` for `a.7z.001`).
    pub fn file_name(&self) -> String {
        let name = self
            .path
            .file_name()
            .map(|n| n.to_string_lossy().into_owned())
            .unwrap_or_default();
        if self.joined
            && let Some((base, _, _)) = numbered_name(&name)
        {
            return base.to_owned();
        }
        name
    }
}

/// An open archive.
pub struct Opened {
    pub detection: Detection,
    pub reader: Box<dyn ArchiveReader>,
    /// Counts the input's bytes read in the current pass; give it to `FsOptions::input`.
    pub input: Counter,
    pub size: u64,
}

/// A disk, file system, installer, WIM image, CHM help file, CramFS image or NSIS installer
/// through BeeZip's own reader (docs/M7.md §2 to docs/M10.md §2). Since M11 nothing goes to
/// another program: what a reader doesn't support is its own `UnsupportedOperation`, saying
/// what it is (docs/M11.md §7).
fn external(source: Source, kind: External, cx: &mut dyn Ctx) -> Result<Box<dyn ArchiveReader>> {
    match kind {
        External::Msi => msi::open(source, cx),
        External::Wim => wim::open(source, cx),
        External::Chm => chm::open(source, cx),
        External::Cramfs => cramfs::open(source, cx),
        External::Nsis => nsis::open(source, cx),
        _ => Ok(Box::new(DiskReader::open(source, kind, cx)?)),
    }
}

/// What a set read through its holes is told: which parts are missing or cut short, and what
/// that costs. One note for each.
pub fn gaps_notes(gaps: &Gaps) -> Vec<String> {
    let list = |parts: &[PathBuf]| {
        let names: Vec<String> = parts
            .iter()
            .map(|p| {
                p.file_name()
                    .map(|n| n.to_string_lossy().into_owned())
                    .unwrap_or_default()
            })
            .collect();
        match names.as_slice() {
            [one] => (one.clone(), "is", "it"),
            [rest @ .., last] => (format!("{} and {last}", rest.join(", ")), "are", "them"),
            [] => (String::new(), "is", "it"),
        }
    };
    let mut notes = Vec::new();
    if !gaps.missing.is_empty() {
        let (list, verb, them) = list(&gaps.missing);
        notes.push(format!(
            "{list} {verb} missing: the files with any of their bytes in {them} can't be read"
        ));
    }
    if !gaps.short.is_empty() {
        let (list, verb, them) = list(&gaps.short);
        notes.push(format!(
            "{list} {verb} cut short: the files with any of their bytes past {end} can't be read",
            end = if them == "it" {
                "its end"
            } else {
                "their ends"
            }
        ));
    }
    notes
}

/// Detects `path` and opens it. Any part of a volume set opens the whole set.
pub fn open(path: &Path, opts: &OpenOptions, cx: &mut dyn Ctx) -> Result<Opened> {
    let detection = detect_path(path, &opts.limits)?;
    let (format, codecs) = detection.require_archive()?;
    if opts.version.is_some() && format != FormatId::Bhive {
        return Err(Error::invalid_args(
            "only a .bhive has earlier versions to open",
        ));
    }
    let mut source = Source::with_gaps(
        &detection.volumes,
        &detection.gaps,
        detection.joined,
        codecs,
        opts,
    )?;
    for note in gaps_notes(&detection.gaps) {
        cx.warn(note);
    }
    if matches!(format, FormatId::SevenZ | FormatId::Cab | FormatId::Lzh) {
        // The archive inside an SFX, seen from its start.
        source.offset = detection.offset;
    }
    let input = source.counter.clone();
    let size = source.size;
    // A set read through its holes says which parts lack bytes itself, not that the last may.
    let hint = source.joined && detection.gaps.is_empty();
    let opened = (|| -> Result<Box<dyn ArchiveReader>> {
        Ok(match format {
            FormatId::Bhive => Box::new(BhiveReader::open(source, cx)?),
            FormatId::Zip => Box::new(ZipReader::open(source, detection.sfx, cx)?),
            FormatId::Tar => Box::new(TarReader::new(source)),
            FormatId::Stream => Box::new(StreamReader::open(source)?),
            FormatId::SevenZ => Box::new(SevenZReader::open(source, detection.sfx, cx)?),
            FormatId::Rar => RarReader::open(source, detection.sfx, cx)?,
            FormatId::Cpio => Box::new(CpioReader::new(source)),
            FormatId::Ar => Box::new(ArReader::open(source, cx)?),
            FormatId::Deb => Box::new(DebReader::open(source, cx)?),
            FormatId::Rpm => Box::new(RpmReader::open(source, cx)?),
            FormatId::Cab => Box::new(CabReader::open(source, cx)?),
            FormatId::Lzh => Box::new(LzhReader::open(source, cx)?),
            FormatId::Iso => Box::new(IsoReader::open(source, cx)?),
            FormatId::Squashfs => Box::new(SquashfsReader::open(source, cx)?),
            FormatId::Dmg => Box::new(DmgReader::open(source, cx)?),
            FormatId::Arj => Box::new(ArjReader::open(source, cx)?),
            FormatId::Ace => Box::new(AceReader::open(source, cx)?),
            FormatId::Zoo => Box::new(ZooReader::open(source, cx)?),
            FormatId::Arc => Box::new(ArcReader::open(source, cx)?),
            FormatId::Pkg => Box::new(PkgReader::open(source, cx)?),
            FormatId::Xar => Box::new(XarReader::open(source, cx)?),
            FormatId::External(kind) => external(source, kind, cx)?,
        })
    })();
    let reader = opened.map_err(|e| match hint {
        true => truncated_hint(e, &detection.volumes),
        false => e,
    })?;
    Ok(Opened {
        detection,
        reader,
        input,
        size,
    })
}
