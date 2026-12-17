//! Format detection (docs/M1.md §3.3).
//!
//! 1. Read the first 64 KiB (and, for a file, the last 64 KiB + 22 bytes) into a [`Probe`].
//! 2. Every format and codec sniffs it. The highest [`Confidence`] wins and the extension
//!    breaks ties; a match on the extension alone is a `Guess`.
//! 3. When a codec wins, decode up to 64 KiB of its output and probe again, at most
//!    `max_layers` deep: `x.tar.zst` is `[zstd, tar]`, `notes.txt.gz` is `[gzip, stream]`.
//! 4. When nothing matches, `file-format` supplies a label such as "Portable Network Graphics".
//!    BeeZip's own sniffers decide everything else.

use std::{
    fmt,
    fs::File,
    io::{self, Cursor, Read, Seek, SeekFrom},
    path::{Path, PathBuf},
};

use file_format::FileFormat;

use crate::{
    CodecId, Error, ErrorKind, Limits, Result,
    backend::{External, sniff::nsis_header},
    codec::{codecs, strip_extension},
    format::{
        FormatId, bhive::layout as bhive, cab::header_at as cab_header, formats,
        lzh::header_at as lzh_header, rar::signature as rar_signature,
        sevenz::start_header as sevenz_start_header, zip::is_sfx,
    },
    io::read_prefix,
    volume::{Gaps, SetKind, VolumeReader, VolumeSet, find_set_with_gaps, missing_part},
};

/// How sure a sniffer is. `Guess` is an extension match only.
#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Hash)]
pub enum Confidence {
    Guess,
    /// Magic bytes only.
    Likely,
    /// Magic bytes plus a structural check, such as the tar header checksum.
    Certain,
}

impl Confidence {
    pub const fn name(self) -> &'static str {
        match self {
            Self::Guess => "guess",
            Self::Likely => "likely",
            Self::Certain => "certain",
        }
    }
}

/// What sniffers look at.
#[derive(Debug, Clone, Copy, Default)]
pub struct Probe<'a> {
    /// The first bytes, up to [`HEAD_LEN`].
    pub head: &'a [u8],
    /// The last bytes, up to [`TAIL_LEN`], when they were read (the outer layer of a file).
    pub tail: &'a [u8],
    /// The total length, if known.
    pub len: Option<u64>,
    /// The file name, lowercased, for extension checks.
    pub name: Option<&'a str>,
}

/// How much of the start of a stream sniffers see.
pub const HEAD_LEN: usize = 64 * 1024;
/// How much of the end: a zip end-of-central-directory record with the longest comment.
pub const TAIL_LEN: usize = 64 * 1024 + 22;

/// One layer of a file: a codec, or the format at the bottom.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
pub enum LayerKind {
    Codec(CodecId),
    Format(FormatId),
}

impl LayerKind {
    pub fn name(self) -> &'static str {
        match self {
            Self::Codec(c) => c.name(),
            Self::Format(f) => f.name(),
        }
    }

    fn extensions(self) -> &'static [&'static str] {
        match self {
            Self::Codec(c) => c.codec().extensions(),
            Self::Format(f) => f.format().extensions(),
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Layer {
    pub kind: LayerKind,
    pub confidence: Confidence,
}

/// What a file is.
#[derive(Debug, Clone, PartialEq, Eq, Default)]
pub struct Detection {
    /// Outermost first. When anything was recognised the last layer is a format: an archive,
    /// or the stream format for a compressed file that isn't one.
    pub layers: Vec<Layer>,
    /// A zip inside an executable.
    pub sfx: bool,
    /// `file-format`'s name for data that isn't an archive: the file itself when nothing
    /// matched, or the decoded content of a stream.
    pub label: Option<String>,
    /// Whether the file's extension fits the outermost layer.
    pub extension_agrees: bool,
    /// The parts of a volume set, first part first; just the file itself otherwise. Empty for
    /// data detected in memory.
    pub volumes: Vec<PathBuf>,
    /// `volumes` is a numbered set (`a.7z.001`…), detected and read as one joined file.
    pub joined: bool,
    /// What a numbered set lacks: parts missing before its last, parts cut short. Only a
    /// `.bhive` is detected with any: reading where they lack bytes is damage to its cells
    /// there, which their checksums catch, and the rest of the archive reads (volume.rs). Any
    /// other format with a part missing is `NotFound`.
    pub gaps: Gaps,
    /// Where the archive starts inside an SFX, when its reader must be shown it from there
    /// (7z); 0 otherwise. zip and UnRAR find the archive themselves.
    pub offset: u64,
}

impl Detection {
    pub fn codecs(&self) -> Vec<CodecId> {
        self.layers
            .iter()
            .filter_map(|l| match l.kind {
                LayerKind::Codec(c) => Some(c),
                LayerKind::Format(_) => None,
            })
            .collect()
    }

    pub fn format(&self) -> Option<FormatId> {
        self.layers.iter().find_map(|l| match l.kind {
            LayerKind::Format(f) => Some(f),
            LayerKind::Codec(_) => None,
        })
    }

    /// `"zstd → tar"`, or `"gzip"` for a bare compressed file. Empty when nothing matched.
    pub fn chain(&self) -> String {
        self.layers
            .iter()
            .filter(|l| l.kind != LayerKind::Format(FormatId::Stream))
            .map(|l| l.kind.name())
            .collect::<Vec<_>>()
            .join(" → ")
    }

    /// The archive format and codecs to open, or `UnsupportedFormat`.
    pub fn require_archive(&self) -> Result<(FormatId, Vec<CodecId>)> {
        match self.format() {
            Some(f) => Ok((f, self.codecs())),
            None => Err(Error::unsupported_format(match &self.label {
                Some(label) => format!("not an archive or compressed file ({label})"),
                None => "not an archive or compressed file".to_owned(),
            })),
        }
    }
}

impl fmt::Display for Detection {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.write_str(&self.chain())
    }
}

/// Detects a file on disk. Any part of a numbered volume set (`a.7z.002`) is detected as the
/// joined set: the head of part 1, the tail of the last part, and the name without `.001`
/// (docs/M3.md §3.5). A set of anything else is the one-entry stream view of the joined file.
/// A set with parts missing before its last or cut short is a `.bhive` read through the holes
/// ([`lay_out`]), or `NotFound`, naming the first missing part.
pub fn detect_path(path: &Path, limits: &Limits) -> Result<Detection> {
    match find_set_with_gaps(path)? {
        Some(set) if set.kind == SetKind::Numbered => {
            let (reader, gaps) = lay_out(&set)?;
            let len = reader.len();
            // The tail stops short of a hole, which a small last part may leave in it.
            let tail = read_tail_from(&mut reader.reopen(), len, reader.after_holes())
                .map_err(|e| Error::io(format!("reading {}", path.display()), &e))?;
            let name = set.name.to_lowercase();
            let open = || -> io::Result<Box<dyn Read + Send>> { Ok(Box::new(reader.reopen())) };
            let detected = detect_with(&open, &tail, Some(len), Some(name), None, limits);
            if !gaps.is_empty() {
                let bhive = detected
                    .as_ref()
                    .is_ok_and(|d| d.layers.len() == 1 && d.format() == Some(FormatId::Bhive));
                if !bhive {
                    return Err(not_laid_out(&set));
                }
            }
            let mut det = detected?;
            if det.format().is_none() {
                det.layers.push(Layer {
                    kind: LayerKind::Format(FormatId::Stream),
                    confidence: Confidence::Certain,
                });
            }
            det.volumes = set.parts;
            det.joined = true;
            det.gaps = gaps;
            Ok(det)
        }
        // RAR, ARJ and ACE name their own volumes, and their readers open them one by one:
        // detect the first part, and keep the set only if it is of that format.
        Some(set) => {
            let mut det = detect_file(&set.parts[0], limits)?;
            let format = match set.kind {
                SetKind::Arj => FormatId::Arj,
                SetKind::Ace => FormatId::Ace,
                SetKind::RarParts | SetKind::RarOld | SetKind::Numbered => FormatId::Rar,
            };
            if det.format() == Some(format) {
                det.volumes = set.parts;
                return Ok(det);
            }
            let mut det = detect_file(path, limits)?;
            det.volumes = vec![path.to_path_buf()];
            Ok(det)
        }
        None => {
            let mut det = detect_file(path, limits)?;
            det.volumes = vec![path.to_path_buf()];
            Ok(det)
        }
    }
}

/// How a numbered set is read. Whole, its parts are joined as they are. Otherwise only a
/// `.bhive` is read, through its holes ([`VolumeReader::equal`]): a writer makes every part but
/// the last as long, so a missing part is a hole that long and a shorter part was cut short.
/// Part 1 missing leaves a plain `.bhive`'s 16-byte header known (docs/bhive.md §3.1), found
/// from the footer's index block; an encrypted one's key block is in it, so it is refused. A
/// set of parts of several sizes, none missing, is joined as it is when its footer's index
/// lies where that puts it: 7-Zip can write parts of several sizes.
fn lay_out(set: &VolumeSet) -> Result<(VolumeReader, Gaps)> {
    let joined = || Ok((VolumeReader::open(&set.parts)?, Gaps::default()));
    let sizes = set
        .parts
        .iter()
        .map(|p| std::fs::metadata(p).map(|m| m.len()))
        .collect::<io::Result<Vec<u64>>>()
        .map_err(|e| Error::io("reading the volumes", &e))?;
    let before_last = &sizes[..sizes.len().saturating_sub(1)];
    if set.missing.is_empty() && before_last.windows(2).all(|w| w[0] == w[1]) {
        return joined();
    }
    let part_1_missing = set.missing.first().is_some_and(|m| number(m) == Some(1));
    let head = if part_1_missing {
        let laid =
            VolumeReader::equal(&set.parts, &set.missing, &[]).map_err(|_| not_laid_out(set))?;
        match index_tag(&mut laid.reopen(), &set.parts) {
            Some(tag) if tag == bhive::INDEX_TAG => bhive::header().to_vec(),
            Some(tag) if tag == bhive::SEALED_INDEX_TAG => {
                return Err(Error::new(
                    ErrorKind::NotFound,
                    format!(
                        "{}: it holds the key block of this encrypted archive, so nothing in it \
                         can be read without it",
                        missing_part(&set.missing[0]).message
                    ),
                ));
            }
            _ => return Err(not_laid_out(set)),
        }
    } else {
        let mut magic = [0u8; 8];
        let is_bhive = File::open(&set.parts[0])
            .and_then(|mut f| f.read_exact(&mut magic))
            .is_ok_and(|()| magic == bhive::MAGIC);
        if !is_bhive {
            return match set.missing.is_empty() {
                true => joined(),
                false => Err(not_laid_out(set)),
            };
        }
        Vec::new()
    };
    let laid = match VolumeReader::equal(&set.parts, &set.missing, &head) {
        Ok(laid) => laid,
        Err(_) if set.missing.is_empty() => return joined(),
        Err(_) => return Err(not_laid_out(set)),
    };
    if set.missing.is_empty() {
        let mut as_is = VolumeReader::open(&set.parts)?;
        let tag = index_tag(&mut as_is, &set.parts);
        if tag.is_some_and(|t| t == bhive::INDEX_TAG || t == bhive::SEALED_INDEX_TAG) {
            return joined();
        }
    }
    let gaps = Gaps {
        missing: set.missing.clone(),
        short: laid.short(),
        head,
    };
    Ok((laid, gaps))
}

/// The tag at the index offset the last part's footer gives, read from `reader`: `None` without
/// a footer, or when the offset is past the end or in a hole.
fn index_tag(reader: &mut VolumeReader, parts: &[PathBuf]) -> Option<[u8; 4]> {
    let mut last = File::open(parts.last()?).ok()?;
    let len = last.metadata().ok()?.len();
    let mut footer = [0u8; bhive::FOOTER_LEN];
    last.seek(SeekFrom::Start(len.checked_sub(footer.len() as u64)?))
        .ok()?;
    last.read_exact(&mut footer).ok()?;
    let at = bhive::parse_footer(&footer)?;
    let mut tag = [0u8; 4];
    reader.seek(SeekFrom::Start(at)).ok()?;
    reader.read_exact(&mut tag).ok()?;
    Some(tag)
}

/// A part's number in its set.
fn number(p: &Path) -> Option<u64> {
    let name = p.file_name()?.to_string_lossy().into_owned();
    crate::volume::numbered_name(&name).map(|(_, n, _)| n)
}

/// A set that can only be read through its holes, and isn't a `.bhive`: `NotFound`, naming the
/// first missing part; `Corrupt`, naming the first part cut short, when none is.
fn not_laid_out(set: &VolumeSet) -> Error {
    if let Some(first) = set.missing.first() {
        return missing_part(first);
    }
    let short = VolumeReader::equal(&set.parts, &[], &[])
        .ok()
        .and_then(|r| r.short().into_iter().next());
    match short {
        Some(p) => Error::corrupt(format!(
            "{} is shorter than the volumes around it: it was cut short",
            p.file_name().unwrap_or_default().to_string_lossy()
        )),
        None => Error::corrupt("the volumes aren't laid out as one set"),
    }
}

fn detect_file(path: &Path, limits: &Limits) -> Result<Detection> {
    let mut file =
        File::open(path).map_err(|e| Error::io(format!("opening {}", path.display()), &e))?;
    let len = file
        .metadata()
        .map_err(|e| Error::io(format!("reading {}", path.display()), &e))?
        .len();
    let tail = read_tail(&mut file, len)
        .map_err(|e| Error::io(format!("reading {}", path.display()), &e))?;
    let sfx = overlay_archive(&mut file, len);
    let name = path.file_name().map(|n| n.to_string_lossy().to_lowercase());
    let open = || -> io::Result<Box<dyn Read + Send>> { Ok(Box::new(File::open(path)?)) };
    detect_with(&open, &tail, Some(len), name, sfx, limits)
}

/// Detects data in memory, as the fuzzers do.
pub fn detect_bytes(data: &[u8], name: Option<&str>, limits: &Limits) -> Detection {
    let tail = &data[data.len().saturating_sub(TAIL_LEN)..];
    let sfx = overlay_archive(&mut Cursor::new(data), data.len() as u64);
    let open = || -> io::Result<Box<dyn Read + Send + '_>> { Ok(Box::new(Cursor::new(data))) };
    // Reading from memory can't fail with an I/O error.
    detect_with(
        &open,
        tail,
        Some(data.len() as u64),
        name.map(str::to_lowercase),
        sfx,
        limits,
    )
    .unwrap_or_default()
}

/// Where a PE image ends, from the section table in its head: the start of its overlay, which
/// is where 7-Zip's `7z.sfx` and WinRAR's SFX modules put the archive (docs/M3.md §3.5).
pub fn pe_overlay(head: &[u8]) -> Option<u64> {
    let u16_at = |i: usize| Some(u16::from_le_bytes([*head.get(i)?, *head.get(i + 1)?]));
    let u32_at = |i: usize| {
        Some(u32::from_le_bytes([
            *head.get(i)?,
            *head.get(i + 1)?,
            *head.get(i + 2)?,
            *head.get(i + 3)?,
        ]))
    };
    if !head.starts_with(b"MZ") {
        return None;
    }
    let pe = usize::try_from(u32_at(0x3C)?).ok()?;
    if head.get(pe..pe.checked_add(4)?)? != b"PE\0\0" {
        return None;
    }
    let sections = usize::from(u16_at(pe + 6)?);
    let optional = usize::from(u16_at(pe + 20)?);
    let table = pe + 24 + optional;
    let mut end = 0u64;
    for s in 0..sections.min(96) {
        let at = table + s * 40;
        let size = u64::from(u32_at(at + 16)?);
        let ptr = u64::from(u32_at(at + 20)?);
        end = end.max(ptr + size);
    }
    (end > 0).then_some(end)
}

/// An archive at the overlay of a PE file: its offset and its format layer. 7z, RAR, CAB and LHA
/// SFX modules put theirs there (docs/M5.md §5.5, §5.6), and NSIS its installer's data
/// (docs/M6.md §3.2).
fn overlay_archive<R: Read + Seek>(r: &mut R, len: u64) -> Option<(u64, Layer)> {
    r.seek(SeekFrom::Start(0)).ok()?;
    let head = read_prefix(r, HEAD_LEN);
    let at = pe_overlay(&head)?;
    if at.checked_add(32)? > len {
        return None;
    }
    r.seek(SeekFrom::Start(at)).ok()?;
    // An LHA header and its checksum, or a cabinet's header.
    let start = read_prefix(r, 4096);
    let _ = r.seek(SeekFrom::Start(0));
    let rest = len - at;
    let (at, kind, confidence) = sevenz_start_header(&start)
        .map(|c| (FormatId::SevenZ, c))
        .or_else(|| rar_signature(&start).map(|c| (FormatId::Rar, c)))
        .or_else(|| cab_header(&start, Some(rest)).map(|c| (FormatId::Cab, c)))
        .or_else(|| lzh_header(&start).map(|c| (FormatId::Lzh, c)))
        .map(|(kind, c)| (at, kind, c))
        .or_else(|| {
            nsis_in(&start, at).map(|(at, c)| (at, FormatId::External(External::Nsis), c))
        })?;
    Some((
        at,
        Layer {
            kind: LayerKind::Format(kind),
            confidence,
        },
    ))
}

/// NSIS's first header in the overlay's first bytes (`start`, read from `at`), and where it is.
/// NSIS's loader and 7-Zip look for it at every 512-byte boundary of the file; every installer
/// and uninstaller looked at had it at the overlay's start, but a few boundaries after that cost
/// nothing more to check.
fn nsis_in(start: &[u8], at: u64) -> Option<(u64, Confidence)> {
    let end = at.saturating_add(start.len() as u64);
    (at.next_multiple_of(512)..end)
        .step_by(512)
        .find_map(|pos| {
            let i = usize::try_from(pos - at).ok()?;
            nsis_header(start.get(i..)?).map(|c| (pos, c))
        })
}

fn read_tail<R: Read + Seek>(file: &mut R, len: u64) -> io::Result<Vec<u8>> {
    read_tail_from(file, len, 0)
}

/// The last [`TAIL_LEN`] bytes, or fewer, none of them before `from`.
fn read_tail_from<R: Read + Seek>(file: &mut R, len: u64, from: u64) -> io::Result<Vec<u8>> {
    let want = len.min(TAIL_LEN as u64).min(len.saturating_sub(from));
    file.seek(SeekFrom::Start(len - want))?;
    let mut tail = Vec::new();
    file.take(want).read_to_end(&mut tail)?;
    file.seek(SeekFrom::Start(0))?;
    Ok(tail)
}

type Opener<'s> = dyn Fn() -> io::Result<Box<dyn Read + Send + 's>> + 's;

fn detect_with<'s>(
    open: &Opener<'s>,
    tail: &[u8],
    len: Option<u64>,
    name: Option<String>,
    sfx: Option<(u64, Layer)>,
    limits: &Limits,
) -> Result<Detection> {
    let mut det = Detection::default();
    let mut codec_layers: Vec<CodecId> = Vec::new();
    let mut name = name;
    let outer_name = name.clone();

    loop {
        // A fresh stream through every codec found so far. A decoder that refuses to start
        // (over the memory limit, say) leaves nothing to probe.
        let head = match open_chain(open, &codec_layers, limits)? {
            Some(mut r) => read_prefix(&mut r, HEAD_LEN),
            None => Vec::new(),
        };
        let outer = codec_layers.is_empty();
        let probe = Probe {
            head: &head,
            tail: if outer { tail } else { &[] },
            // Inside a codec the length is only known when the whole output fit in the head.
            len: if outer {
                len
            } else {
                (head.len() < HEAD_LEN).then_some(head.len() as u64)
            },
            name: name.as_deref(),
        };

        // An extension alone doesn't stand against content file-format recognises: a PNG named
        // `a.zip` is a PNG.
        let best = best_match(&probe).filter(|l| {
            l.confidence > Confidence::Guess
                || FileFormat::from_bytes(&head) == FileFormat::ArbitraryBinaryData
        });
        match best {
            Some(
                layer @ Layer {
                    kind: LayerKind::Format(f),
                    ..
                },
            ) => {
                det.sfx = outer && f == FormatId::Zip && is_sfx(&probe);
                det.layers.push(layer);
                break;
            }
            Some(
                layer @ Layer {
                    kind: LayerKind::Codec(c),
                    ..
                },
            ) if codec_layers.len() < limits.max_layers => {
                det.layers.push(layer);
                codec_layers.push(c);
                name = name.and_then(|n| strip_extension(&n, c));
            }
            // An executable with an archive at its overlay: a 7z or RAR SFX.
            _ if outer && sfx.is_some() => {
                if let Some((offset, layer)) = sfx {
                    det.layers.push(layer);
                    det.sfx = true;
                    det.offset = offset;
                }
                break;
            }
            // Nothing recognised, or too deep: what's left is data.
            _ => {
                if !outer {
                    det.layers.push(Layer {
                        kind: LayerKind::Format(FormatId::Stream),
                        confidence: Confidence::Certain,
                    });
                }
                det.label = label(&head);
                break;
            }
        }
    }

    det.extension_agrees = extension_agrees(&det, outer_name.as_deref());
    Ok(det)
}

fn open_chain<'s>(
    open: &Opener<'s>,
    codecs: &[CodecId],
    limits: &Limits,
) -> Result<Option<Box<dyn Read + Send + 's>>> {
    let mut r = open().map_err(|e| Error::io("reading the file", &e))?;
    for c in codecs {
        r = match c.decoder(r, limits) {
            Ok(d) => d,
            Err(_) => return Ok(None),
        };
    }
    Ok(Some(r))
}

/// The best layer for a probe: highest confidence, then an extension match, then the order
/// formats come before codecs.
fn best_match(probe: &Probe<'_>) -> Option<Layer> {
    let ext = |exts: &[&str]| {
        probe
            .name
            .is_some_and(|n| exts.iter().any(|e| n.ends_with(e)))
    };
    let mut candidates: Vec<(Confidence, bool, LayerKind)> = Vec::new();
    for f in formats() {
        let kind = LayerKind::Format(f.id());
        let by_ext = ext(f.extensions());
        if let Some(c) = f.sniff(probe) {
            candidates.push((c, by_ext, kind));
        } else if by_ext && f.id().external().is_none() {
            // The formats 7-Zip reads are claimed by their content only: `.img`, `.raw` and
            // `.exe` say too little.
            candidates.push((Confidence::Guess, true, kind));
        }
    }
    for c in codecs() {
        let kind = LayerKind::Codec(c.id());
        let by_ext = ext(c.extensions());
        if let Some(conf) = c.sniff(probe) {
            candidates.push((conf, by_ext, kind));
        } else if by_ext && !probe.head.is_empty() {
            candidates.push((Confidence::Guess, true, kind));
        }
    }
    // `max_by_key` keeps the last maximum, so iterate in reverse to prefer earlier entries.
    candidates
        .into_iter()
        .rev()
        .max_by_key(|(conf, by_ext, _)| (*conf, *by_ext))
        .map(|(confidence, _, kind)| Layer { kind, confidence })
}

fn label(head: &[u8]) -> Option<String> {
    if head.is_empty() {
        return Some("Empty".to_owned());
    }
    Some(FileFormat::from_bytes(head).name().to_owned())
}

fn extension_agrees(det: &Detection, name: Option<&str>) -> bool {
    let Some(name) = name else {
        return true;
    };
    match det.layers.first() {
        Some(layer) if det.sfx => {
            name.ends_with(".exe") || layer.kind.extensions().iter().any(|e| name.ends_with(e))
        }
        Some(layer) => layer.kind.extensions().iter().any(|e| name.ends_with(e)),
        // Not an archive: the name shouldn't claim to be one, and should fit what it is.
        None => !formats()
            .filter(|f| f.id().external().is_none())
            .map(|f| f.extensions())
            .chain(codecs().map(|c| c.extensions()))
            .flatten()
            .any(|e| name.ends_with(e)),
    }
}

#[cfg(test)]
mod tests {
    use std::io::Write;

    use super::*;
    use crate::EncodeOpts;

    fn compress(codec: CodecId, data: &[u8]) -> Vec<u8> {
        let mut out = Vec::new();
        let mut enc = codec
            .codec()
            .encoder(Box::new(&mut out), &EncodeOpts::default())
            .unwrap();
        enc.write_all(data).unwrap();
        enc.finish().unwrap();
        out
    }

    fn kinds(det: &Detection) -> Vec<LayerKind> {
        det.layers.iter().map(|l| l.kind).collect()
    }

    fn tar_header() -> Vec<u8> {
        let mut h = vec![0u8; 512];
        h[..5].copy_from_slice(b"a.txt");
        h[100..107].copy_from_slice(b"0000644");
        h[124..135].copy_from_slice(b"00000000005");
        h[136..147].copy_from_slice(b"00000000000");
        h[156] = b'0';
        h[257..263].copy_from_slice(b"ustar\0");
        h[263..265].copy_from_slice(b"00");
        let sum: u32 = h
            .iter()
            .enumerate()
            .map(|(i, &b)| {
                if (148..156).contains(&i) {
                    32
                } else {
                    u32::from(b)
                }
            })
            .sum();
        h[148..155].copy_from_slice(format!("{sum:06o}\0").as_bytes());
        h.extend_from_slice(b"hello");
        h.resize(512 * 4, 0);
        h
    }

    #[test]
    fn compressed_tar_is_two_layers() {
        let tar = tar_header();
        let det = detect_bytes(
            &compress(CodecId::Zstd, &tar),
            Some("x.tar.zst"),
            &Limits::default(),
        );
        assert_eq!(
            kinds(&det),
            [
                LayerKind::Codec(CodecId::Zstd),
                LayerKind::Format(FormatId::Tar)
            ]
        );
        assert_eq!(det.chain(), "zstd → tar");
        assert!(det.extension_agrees);
        assert_eq!(det.layers[1].confidence, Confidence::Certain);
    }

    #[test]
    fn bare_compressed_file_is_a_stream() {
        let det = detect_bytes(
            &compress(CodecId::Gzip, b"just some notes\n"),
            Some("notes.txt.gz"),
            &Limits::default(),
        );
        assert_eq!(
            kinds(&det),
            [
                LayerKind::Codec(CodecId::Gzip),
                LayerKind::Format(FormatId::Stream)
            ]
        );
        assert_eq!(det.chain(), "gzip");
        assert_eq!(det.label.as_deref(), Some("Plain Text"));
    }

    #[test]
    fn nesting_stops_at_max_layers() {
        let mut data = b"inner".to_vec();
        for _ in 0..5 {
            data = compress(CodecId::Gzip, &data);
        }
        let det = detect_bytes(&data, Some("x.gz"), &Limits::default());
        assert_eq!(det.codecs(), [CodecId::Gzip; 4]);
        assert_eq!(det.format(), Some(FormatId::Stream));
    }

    #[test]
    fn non_archives_get_a_label() {
        let png = b"\x89PNG\r\n\x1a\n\0\0\0\rIHDR";
        let det = detect_bytes(png, Some("a.png"), &Limits::default());
        assert!(det.layers.is_empty());
        assert_eq!(det.label.as_deref(), Some("Portable Network Graphics"));
        assert!(det.extension_agrees);
        assert!(det.require_archive().is_err());

        let det = detect_bytes(png, Some("a.zip"), &Limits::default());
        assert!(!det.extension_agrees);
    }

    #[test]
    fn extension_alone_is_a_guess() {
        let garbage = [0u8, 1, 2, 3, 0xFF, 0xFE, 0x80, 0x81, 7, 9];
        let det = detect_bytes(&garbage, Some("x.tar"), &Limits::default());
        assert_eq!(
            det.layers,
            [Layer {
                kind: LayerKind::Format(FormatId::Tar),
                confidence: Confidence::Guess
            }]
        );
    }

    #[test]
    fn magic_beats_the_extension() {
        let det = detect_bytes(
            &compress(CodecId::Xz, b"data"),
            Some("mislabelled.gz"),
            &Limits::default(),
        );
        assert_eq!(det.codecs(), [CodecId::Xz]);
        assert!(!det.extension_agrees);
    }

    #[test]
    #[cfg(windows)]
    fn explorer_is_an_executable_not_an_archive() {
        let exe = Path::new(r"C:\Windows\explorer.exe");
        let det = detect_path(exe, &Limits::default()).unwrap();
        assert!(det.layers.is_empty(), "{det:?}");
        assert_eq!(det.label.as_deref(), Some("Portable Executable"));
        assert!(!det.sfx);
    }

    #[test]
    fn empty_input() {
        let det = detect_bytes(b"", None, &Limits::default());
        assert!(det.layers.is_empty());
        assert_eq!(det.label.as_deref(), Some("Empty"));
    }

    fn format_of(data: &[u8], name: &str) -> Option<FormatId> {
        detect_bytes(data, Some(name), &Limits::default()).format()
    }

    fn mbr_sniff(data: &[u8]) -> Option<Confidence> {
        let probe = Probe {
            head: &data[..data.len().min(HEAD_LEN)],
            len: Some(data.len() as u64),
            ..Probe::default()
        };
        crate::backend::sniff::sniff(External::Mbr, &probe)
    }

    /// A partitioned disk ranks below ISO and the file systems, which can hold a partition
    /// table too, and a GPT disk's protective MBR is GPT's (docs/M6.md §3.2).
    #[test]
    fn disks_rank_below_iso_and_file_systems() {
        use crate::backend::sniff::images::{fat12, gpt, mbr, ntfs, put32, vhd_footer};
        let ext = |k| Some(FormatId::External(k));

        // An isohybrid ISO: a partition table for USB sticks, and ISO 9660 at 32 KiB.
        for mut iso in [mbr(80, &[(0x80, 0x17, 1, 79)]), gpt(80, 512)] {
            iso[32768] = 1;
            iso[32769..32774].copy_from_slice(b"CD001");
            iso[32774] = 1;
            assert_eq!(format_of(&iso, "x.iso"), Some(FormatId::Iso));
            assert_eq!(format_of(&iso, "x.img"), Some(FormatId::Iso));
        }

        // A FAT floppy whose boot sector also passes for a partition table.
        let mut floppy = fat12();
        floppy[446] = 0x80;
        floppy[450] = 0x01;
        put32(&mut floppy, 454, 1);
        put32(&mut floppy, 458, 2879);
        assert_eq!(mbr_sniff(&floppy), Some(Confidence::Likely));
        assert_eq!(format_of(&floppy, "x.img"), ext(External::Fat));

        let mut volume = ntfs();
        volume.resize(1 << 20, 0);
        assert_eq!(format_of(&volume, "x.img"), ext(External::Ntfs));

        // GPT, with a protective MBR and with a hybrid one.
        assert_eq!(format_of(&gpt(128, 512), "x.img"), ext(External::Gpt));
        let mut hybrid = gpt(128, 512);
        put32(&mut hybrid, 458, 63);
        hybrid[462 + 4] = 0x0C;
        put32(&mut hybrid, 462 + 8, 64);
        put32(&mut hybrid, 462 + 12, 64);
        assert_eq!(mbr_sniff(&hybrid), None);
        assert_eq!(format_of(&hybrid, "x.img"), ext(External::Gpt));

        let disk = mbr(128, &[(0x80, 0x0C, 8, 120)]);
        assert_eq!(format_of(&disk, "x.img"), ext(External::Mbr));
        assert_eq!(format_of(&disk, "disk"), ext(External::Mbr));

        // A fixed VHD is the disk it holds and a footer.
        let mut vhd = disk.clone();
        vhd.extend(vhd_footer(2));
        assert_eq!(format_of(&vhd, "x.vhd"), ext(External::Vhd));
        assert_eq!(format_of(&vhd, "x.img"), ext(External::Vhd));
    }

    /// An uncompressed DMG holds a bare HFS+ volume, and stays a DMG.
    #[test]
    fn a_dmg_of_an_hfs_volume_is_a_dmg() {
        let mut dmg = vec![0u8; 8192];
        dmg[1024..1028].copy_from_slice(b"H+\0\x04");
        dmg[1024 + 0x28..1024 + 0x2C].copy_from_slice(&4096u32.to_be_bytes());
        dmg[1024 + 0x2C..1024 + 0x30].copy_from_slice(&2u32.to_be_bytes());
        let mut koly = vec![0u8; 512];
        koly[..4].copy_from_slice(b"koly");
        koly[4..8].copy_from_slice(&4u32.to_be_bytes());
        koly[8..12].copy_from_slice(&512u32.to_be_bytes());
        dmg.extend(koly);
        assert_eq!(
            format_of(&dmg[..8192], "x.hfs"),
            Some(FormatId::External(External::Hfs))
        );
        assert_eq!(format_of(&dmg, "x.dmg"), Some(FormatId::Dmg));
        assert_eq!(format_of(&dmg, "x.img"), Some(FormatId::Dmg));
    }

    /// A Compound File that isn't an installer (a Word document) isn't claimed.
    #[test]
    fn an_office_document_is_not_an_installer() {
        use crate::backend::sniff::images::{WORD, compound};
        let det = detect_bytes(&compound(WORD, 1, 8), Some("x.doc"), &Limits::default());
        assert!(det.layers.is_empty(), "{det:?}");
    }

    /// The least PE image, its one section ending at 0x400, where the overlay starts.
    fn exe_with_overlay(overlay: &[u8]) -> Vec<u8> {
        let mut exe = vec![0u8; 0x400];
        exe[..2].copy_from_slice(b"MZ");
        exe[0x3C..0x40].copy_from_slice(&0x80u32.to_le_bytes());
        exe[0x80..0x84].copy_from_slice(b"PE\0\0");
        exe[0x86..0x88].copy_from_slice(&1u16.to_le_bytes());
        let section = 0x80 + 24;
        exe[section + 16..section + 20].copy_from_slice(&0x200u32.to_le_bytes());
        exe[section + 20..section + 24].copy_from_slice(&0x200u32.to_le_bytes());
        exe.extend_from_slice(overlay);
        exe.resize(exe.len() + 0x2000, 0x5A);
        exe
    }

    #[test]
    fn an_nsis_installer_is_found_in_the_overlay() {
        use crate::backend::sniff::images::nsis;
        let nsis_layer = Layer {
            kind: LayerKind::Format(FormatId::External(External::Nsis)),
            confidence: Confidence::Certain,
        };
        let det = detect_bytes(
            &exe_with_overlay(&nsis(0)),
            Some("setup.exe"),
            &Limits::default(),
        );
        assert_eq!(det.layers, [nsis_layer]);
        assert!(det.sfx);
        assert_eq!(det.offset, 0x400);
        assert!(det.extension_agrees);

        // An uninstaller, its header a boundary further on.
        let mut later = vec![0u8; 512];
        later.extend(nsis(1));
        let det = detect_bytes(
            &exe_with_overlay(&later),
            Some("uninst.exe"),
            &Limits::default(),
        );
        assert_eq!(det.layers, [nsis_layer]);
        assert_eq!(det.offset, 0x600);

        // Not on a boundary, or with flags NSIS doesn't know: an executable.
        let mut off = vec![0u8; 100];
        off.extend(nsis(0));
        for overlay in [off, nsis(0x31)] {
            let det = detect_bytes(
                &exe_with_overlay(&overlay),
                Some("a.exe"),
                &Limits::default(),
            );
            assert!(det.layers.is_empty(), "{det:?}");
            assert!(!det.sfx);
        }
    }
}
