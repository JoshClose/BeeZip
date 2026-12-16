//! The provider: one archive shown at one folder until its close event is set (docs/M18.md
//! §3.2, §3.4 to §3.6, §3.8). ProjFS calls it on threads of its own; everything it keeps is
//! behind locks.

use std::{
    collections::{HashMap, HashSet},
    ffi::c_void,
    io::Read,
    panic::{AssertUnwindSafe, catch_unwind},
    path::{Path, PathBuf},
    sync::{
        Arc, Mutex, MutexGuard, PoisonError,
        atomic::{AtomicBool, AtomicPtr, AtomicUsize, Ordering},
    },
    time::{Duration, SystemTime, UNIX_EPOCH},
};

use beezip_core::{
    ArchiveReader, Ctx, Entry, EntryKind, EntrySink, Error, ErrorKind, OpenOptions, Progress,
    Result, Selection,
    format::bhive::crypt::{SlotSecret, SlotView},
};
use windows_sys::{
    Win32::Storage::ProjectedFileSystem::{
        PRJ_CALLBACK_DATA, PRJ_CALLBACKS, PRJ_CB_DATA_FLAG_ENUM_RESTART_SCAN,
        PRJ_CB_DATA_FLAG_ENUM_RETURN_SINGLE_ENTRY, PRJ_DIR_ENTRY_BUFFER_HANDLE,
        PRJ_FILE_BASIC_INFO, PRJ_FLAG_NONE, PRJ_NAMESPACE_VIRTUALIZATION_CONTEXT, PRJ_NOTIFICATION,
        PRJ_NOTIFICATION_FILE_HANDLE_CLOSED_FILE_DELETED,
        PRJ_NOTIFICATION_FILE_HANDLE_CLOSED_FILE_MODIFIED,
        PRJ_NOTIFICATION_FILE_HANDLE_CLOSED_NO_MODIFICATION, PRJ_NOTIFICATION_FILE_OPENED,
        PRJ_NOTIFICATION_FILE_OVERWRITTEN, PRJ_NOTIFICATION_FILE_PRE_CONVERT_TO_FULL,
        PRJ_NOTIFICATION_FILE_RENAMED, PRJ_NOTIFICATION_HARDLINK_CREATED, PRJ_NOTIFICATION_MAPPING,
        PRJ_NOTIFICATION_NEW_FILE_CREATED, PRJ_NOTIFICATION_PARAMETERS,
        PRJ_NOTIFICATION_PRE_DELETE, PRJ_NOTIFICATION_PRE_RENAME,
        PRJ_NOTIFICATION_PRE_SET_HARDLINK, PRJ_NOTIFY_FILE_HANDLE_CLOSED_FILE_DELETED,
        PRJ_NOTIFY_FILE_HANDLE_CLOSED_FILE_MODIFIED, PRJ_NOTIFY_FILE_HANDLE_CLOSED_NO_MODIFICATION,
        PRJ_NOTIFY_FILE_OPENED, PRJ_NOTIFY_FILE_OVERWRITTEN, PRJ_NOTIFY_FILE_PRE_CONVERT_TO_FULL,
        PRJ_NOTIFY_FILE_RENAMED, PRJ_NOTIFY_HARDLINK_CREATED, PRJ_NOTIFY_NEW_FILE_CREATED,
        PRJ_NOTIFY_PRE_DELETE, PRJ_NOTIFY_PRE_RENAME, PRJ_NOTIFY_PRE_SET_HARDLINK,
        PRJ_PLACEHOLDER_INFO, PRJ_STARTVIRTUALIZING_OPTIONS, PRJ_UPDATE_ALLOW_DIRTY_METADATA,
        PRJ_UPDATE_FAILURE_CAUSES, PRJ_VIRTUALIZATION_INSTANCE_INFO,
    },
    core::{GUID, HRESULT, PCWSTR},
};

use super::{
    prj,
    sys::{self, CloseEvent},
};
use crate::{
    Added, FolderMode, Folders, STATE_VERSION, Serve, State,
    budget::{self, Budget},
    folders::summary,
    remove::Found,
    rules::{self, AddedSet, Change, ChangedSet, GoneSet, Item},
    spool::Spool,
    tree::{Node, Tree},
};

const S_OK: HRESULT = 0;
const E_FAIL: HRESULT = 0x8000_4005_u32 as HRESULT;
const E_OUTOFMEMORY: HRESULT = 0x8007_000E_u32 as HRESULT;
const ERROR_FILE_NOT_FOUND: u32 = 2;
const ERROR_ACCESS_DENIED: u32 = 5;
const ERROR_HANDLE_EOF: u32 = 38;
const ERROR_INVALID_PARAMETER: u32 = 87;
const ERROR_INSUFFICIENT_BUFFER: u32 = 122;
const ERROR_OPERATION_ABORTED: u32 = 995;
const ERROR_FILE_CORRUPT: u32 = 1392;

/// HRESULT_FROM_WIN32.
const fn hr(code: u32) -> HRESULT {
    ((code & 0xFFFF) | 0x8007_0000) as HRESULT
}

/// What PrjWriteFileData is given at a time: 4 MiB, rounded to the instance's alignment.
const CHUNK: usize = 4 << 20;
/// Marks BeeZip's placeholders, with the node's number in ContentID.
const PROVIDER_ID: &[u8; 8] = b"BEEZIP01";

/// The notifications the folder asks for, on everything in it.
const NOTIFY: u32 = PRJ_NOTIFY_FILE_OPENED
    | PRJ_NOTIFY_NEW_FILE_CREATED
    | PRJ_NOTIFY_FILE_OVERWRITTEN
    | PRJ_NOTIFY_PRE_DELETE
    | PRJ_NOTIFY_PRE_RENAME
    | PRJ_NOTIFY_PRE_SET_HARDLINK
    | PRJ_NOTIFY_FILE_RENAMED
    | PRJ_NOTIFY_HARDLINK_CREATED
    | PRJ_NOTIFY_FILE_PRE_CONVERT_TO_FULL
    | PRJ_NOTIFY_FILE_HANDLE_CLOSED_NO_MODIFICATION
    | PRJ_NOTIFY_FILE_HANDLE_CLOSED_FILE_MODIFIED
    | PRJ_NOTIFY_FILE_HANDLE_CLOSED_FILE_DELETED;

fn lock<T>(m: &Mutex<T>) -> MutexGuard<'_, T> {
    m.lock().unwrap_or_else(PoisonError::into_inner)
}

/// The archive as the background process reads it: what opened it where the folder was asked
/// for, and nobody to ask.
struct MountCtx<'a> {
    way_in: &'a crate::WayIn,
    cancel: Option<Arc<AtomicBool>>,
}

impl Ctx for MountCtx<'_> {
    fn is_cancelled(&self) -> bool {
        self.cancel
            .as_ref()
            .is_some_and(|c| c.load(Ordering::Relaxed))
    }

    fn progress(&mut self, _: &Progress) {}

    fn warn(&mut self, _: String) {}

    fn password(&mut self, _: Option<&str>, attempt: u32) -> Result<String> {
        match &self.way_in.password {
            Some(p) if attempt == 0 => Ok(p.to_string()),
            Some(_) => Err(Error::new(ErrorKind::WrongPassword, "wrong password")),
            None => Err(Error::new(
                ErrorKind::PasswordRequired,
                "the archive needs a password, and none was given",
            )),
        }
    }

    fn overwrite(&mut self, existing: &Path) -> Result<beezip_core::OverwriteChoice> {
        Err(Error::new(
            ErrorKind::Conflict,
            format!("{} is in the way", existing.display()),
        ))
    }

    fn kept_secret(&mut self, slot: &SlotView<'_>) -> Option<SlotSecret> {
        self.way_in.secret_for(&slot.kept_id())
    }
}

fn open_reader(archive: &Path, way_in: &crate::WayIn) -> Result<Box<dyn ArchiveReader>> {
    let mut cx = MountCtx {
        way_in,
        cancel: None,
    };
    let mut opened = beezip_core::open(archive, &OpenOptions::default(), &mut cx)?;
    opened.reader.entries(&mut cx)?;
    Ok(opened.reader)
}

/// An enumeration in progress.
struct Enum {
    dir: Option<usize>,
    /// The children the search expression matched, in order.
    list: Vec<usize>,
    next: usize,
    captured: bool,
}

pub(crate) struct Provider {
    tree: Tree,
    archive: PathBuf,
    way_in: crate::WayIn,
    /// Decoded once into the spool (§3.5), or read directly.
    spool: Option<Spool>,
    /// The entries the tree's files take their data from: what the spool keeps.
    needed: HashSet<usize>,
    /// Readers not in use: GetFileData takes one, or opens another.
    readers: Mutex<Vec<Box<dyn ArchiveReader>>>,
    enums: Mutex<HashMap<u128, Enum>>,
    cancels: Mutex<HashMap<i32, Arc<AtomicBool>>>,
    chunk: AtomicUsize,
    context: AtomicPtr<c_void>,
    stopping: Arc<AtomicBool>,
    budget: Mutex<Budget>,
    evicting: Mutex<HashSet<usize>>,
    eviction_running: AtomicBool,
    added: Mutex<AddedSet>,
    /// The archive's files the person wrote to or replaced: theirs now (§3.6).
    changed: Mutex<ChangedSet>,
    /// The archive's files the person renamed away (§3.6).
    gone: Mutex<GoneSet>,
    added_changed: AtomicBool,
    /// The archive's files the person renamed, still placeholders, to be made full files by
    /// [`make_full`]: only those are theirs to keep when ProjFS has stopped.
    to_full: Mutex<Vec<String>>,
}

/// The provider behind a callback's InstanceContext, which holds one count of its `Arc`.
///
/// # Safety
/// `data` is the callback's PRJ_CALLBACK_DATA, of an instance started by [`run`].
unsafe fn provider<'a>(data: *const PRJ_CALLBACK_DATA) -> &'a Provider {
    // SAFETY: ProjFS passes the InstanceContext given to PrjStartVirtualizing: an
    // `Arc<Provider>` that `run` keeps alive until PrjStopVirtualizing has returned.
    unsafe { &*((*data).InstanceContext as *const Provider) }
}

/// One more count of the provider's `Arc`, for a thread of its own.
///
/// # Safety
/// As [`provider`].
unsafe fn provider_arc(data: *const PRJ_CALLBACK_DATA) -> Arc<Provider> {
    // SAFETY: the pointer came from `Arc::into_raw`, and that count is still held.
    unsafe {
        let ptr = (*data).InstanceContext as *const Provider;
        Arc::increment_strong_count(ptr);
        Arc::from_raw(ptr)
    }
}

/// The callback's path, as UTF-16 without its NUL.
///
/// # Safety
/// `p` is null or NUL-terminated.
unsafe fn units<'a>(p: PCWSTR) -> &'a [u16] {
    if p.is_null() {
        return &[];
    }
    let mut n = 0;
    // SAFETY: the caller promises a terminator.
    while unsafe { *p.add(n) } != 0 {
        n += 1;
    }
    // SAFETY: `n` units were just read.
    unsafe { std::slice::from_raw_parts(p, n) }
}

/// Runs a callback's body; a panic must never unwind into ProjFS.
fn guarded(f: impl FnOnce() -> HRESULT) -> HRESULT {
    catch_unwind(AssertUnwindSafe(f)).unwrap_or(E_FAIL)
}

fn guid_u128(g: &GUID) -> u128 {
    (u128::from(g.data1) << 96)
        | (u128::from(g.data2) << 80)
        | (u128::from(g.data3) << 64)
        | u128::from(u64::from_be_bytes(g.data4))
}

/// 100 ns ticks since 1601, as ProjFS takes times; 0 for none (it then uses the current time).
fn filetime(t: Option<SystemTime>) -> i64 {
    const EPOCH: i128 = 116_444_736_000_000_000;
    let Some(t) = t else { return 0 };
    let ticks: i128 = match t.duration_since(UNIX_EPOCH) {
        Ok(d) => (d.as_nanos() / 100) as i128,
        Err(e) => -((e.duration().as_nanos() / 100) as i128),
    };
    i64::try_from(ticks + EPOCH).unwrap_or(0).max(0)
}

fn basic_info(n: &Node) -> PRJ_FILE_BASIC_INFO {
    let modified = filetime(n.modified);
    let created = filetime(n.created);
    PRJ_FILE_BASIC_INFO {
        IsDirectory: n.dir,
        FileSize: if n.dir { 0 } else { n.size as i64 },
        CreationTime: if created != 0 { created } else { modified },
        LastAccessTime: modified,
        LastWriteTime: modified,
        ChangeTime: modified,
        FileAttributes: n.attrs,
    }
}

impl Provider {
    fn path_str(path: &[u16]) -> String {
        String::from_utf16_lossy(path)
    }

    /// Whether `path` is one of the archive's items: in the tree, and neither something the
    /// person added in its place nor a file of the archive they replaced, which is theirs now.
    /// An empty path is outside the folder, not its root: ProjFS names a file moved in from
    /// elsewhere that way, and the root itself is never renamed or deleted under it.
    fn archive_item(&self, path: &str) -> Option<usize> {
        if path.is_empty() || lock(&self.added).contains(path) || lock(&self.changed).contains(path)
        {
            return None;
        }
        self.tree.lookup_str(path)
    }

    /// `path` as the rules see it: one of the archive's items or not, a folder or not.
    fn item(&self, path: &str) -> Item {
        self.archive_item(path)
            .map(|n| Item {
                archive: true,
                dir: self.tree.nodes[n].dir,
            })
            .unwrap_or_default()
    }

    /// The archive's file at `path` was overwritten, or written to: the person's from now on,
    /// and kept apart at Close with what they added.
    fn mark_changed(&self, path: &str) {
        if let Some(n) = self.archive_item(path).filter(|&n| !self.tree.nodes[n].dir) {
            lock(&self.changed).changed(&self.tree.rel_path(n));
            lock(&self.budget).forget(n);
            self.added_changed.store(true, Ordering::Release);
        }
    }

    fn context(&self) -> PRJ_NAMESPACE_VIRTUALIZATION_CONTEXT {
        self.context.load(Ordering::Acquire)
    }
}

// ---- Enumeration ----

unsafe extern "system" fn start_enum(data: *const PRJ_CALLBACK_DATA, id: *const GUID) -> HRESULT {
    guarded(|| {
        // SAFETY: ProjFS's arguments, valid for the call.
        let (p, path, id) = unsafe { (provider(data), units((*data).FilePathName), &*id) };
        let dir = p.tree.lookup(path).filter(|&n| p.tree.nodes[n].dir);
        lock(&p.enums).insert(
            guid_u128(id),
            Enum {
                dir,
                list: Vec::new(),
                next: 0,
                captured: false,
            },
        );
        S_OK
    })
}

unsafe extern "system" fn end_enum(data: *const PRJ_CALLBACK_DATA, id: *const GUID) -> HRESULT {
    guarded(|| {
        // SAFETY: ProjFS's arguments.
        let (p, id) = unsafe { (provider(data), &*id) };
        if lock(&p.enums).remove(&guid_u128(id)).is_some() {
            S_OK
        } else {
            hr(ERROR_INVALID_PARAMETER)
        }
    })
}

/// The children of `dir` that `expr` (NUL-terminated, or null) matches.
fn matching(p: &Provider, dir: Option<usize>, expr: PCWSTR) -> Vec<usize> {
    let Some(dir) = dir else { return Vec::new() };
    let kids = &p.tree.nodes[dir].children;
    // SAFETY: NUL-terminated or null.
    let e = unsafe { units(expr) };
    if e.is_empty() || e == [u16::from(b'*')] {
        return kids.clone();
    }
    let Ok(prj) = prj::load() else {
        return Vec::new();
    };
    // SAFETY: NUL-terminated.
    if unsafe { (prj.does_name_contain_wild_cards)(expr) } == 0 {
        // A plain name: one lookup, compared as the file system compares.
        let mut name = e.to_vec();
        name.push(0);
        return p.tree.child(dir, &name).into_iter().collect();
    }
    kids.iter()
        .copied()
        // SAFETY: both NUL-terminated.
        .filter(|&k| unsafe { (prj.file_name_match)(p.tree.nodes[k].wname.as_ptr(), expr) } != 0)
        .collect()
}

unsafe extern "system" fn get_enum(
    data: *const PRJ_CALLBACK_DATA,
    id: *const GUID,
    expr: PCWSTR,
    buffer: PRJ_DIR_ENTRY_BUFFER_HANDLE,
) -> HRESULT {
    guarded(|| {
        // SAFETY: ProjFS's arguments.
        let (p, flags, id) = unsafe { (provider(data), (*data).Flags, &*id) };
        let Ok(prj) = prj::load() else {
            return E_FAIL;
        };
        let mut map = lock(&p.enums);
        let Some(s) = map.get_mut(&guid_u128(id)) else {
            return hr(ERROR_INVALID_PARAMETER);
        };
        let restart = flags & PRJ_CB_DATA_FLAG_ENUM_RESTART_SCAN != 0;
        let single = flags & PRJ_CB_DATA_FLAG_ENUM_RETURN_SINGLE_ENTRY != 0;
        if !s.captured || restart {
            s.list = matching(p, s.dir, expr);
            s.next = 0;
            s.captured = true;
        }
        let mut added = 0usize;
        while s.next < s.list.len() {
            let node = &p.tree.nodes[s.list[s.next]];
            let info = basic_info(node);
            // SAFETY: a NUL-terminated name, a filled struct, ProjFS's buffer handle.
            let r = unsafe { (prj.fill_dir_entry_buffer)(node.wname.as_ptr(), &info, buffer) };
            if r == hr(ERROR_INSUFFICIENT_BUFFER) {
                // The buffer always takes one entry: none means something is wrong.
                return if added == 0 { r } else { S_OK };
            }
            if r != S_OK {
                return r;
            }
            added += 1;
            s.next += 1;
            if single {
                break;
            }
        }
        S_OK
    })
}

// ---- Placeholders and data ----

unsafe extern "system" fn get_placeholder_info(data: *const PRJ_CALLBACK_DATA) -> HRESULT {
    guarded(|| {
        // SAFETY: ProjFS's argument.
        let (p, path, ctx) = unsafe {
            (
                provider(data),
                units((*data).FilePathName),
                (*data).NamespaceVirtualizationContext,
            )
        };
        let Ok(prj) = prj::load() else {
            return E_FAIL;
        };
        let Some(n) = p.tree.lookup(path) else {
            return hr(ERROR_FILE_NOT_FOUND);
        };
        let node = &p.tree.nodes[n];
        let mut info = PRJ_PLACEHOLDER_INFO {
            FileBasicInfo: basic_info(node),
            ..Default::default()
        };
        info.VersionInfo.ProviderID[..8].copy_from_slice(PROVIDER_ID);
        info.VersionInfo.ContentID[..8].copy_from_slice(&(n as u64).to_le_bytes());
        // The name as the tree spells it, not as asked.
        let name = p.tree.rel_path_w(n);
        // SAFETY: the callback's context, a NUL-terminated path, a filled struct of that size.
        unsafe {
            (prj.write_placeholder_info)(
                ctx,
                name.as_ptr(),
                &info,
                size_of::<PRJ_PLACEHOLDER_INFO>() as u32,
            )
        }
    })
}

/// A buffer from PrjAllocateAlignedBuffer, freed when dropped.
struct Aligned {
    ptr: *mut c_void,
    len: usize,
}

impl Aligned {
    fn new(ctx: PRJ_NAMESPACE_VIRTUALIZATION_CONTEXT, len: usize) -> Option<Self> {
        let prj = prj::load().ok()?;
        // SAFETY: the instance's context.
        let ptr = unsafe { (prj.allocate_aligned_buffer)(ctx, len) };
        (!ptr.is_null()).then_some(Self { ptr, len })
    }

    fn slice(&mut self) -> &mut [u8] {
        // SAFETY: `len` bytes were allocated.
        unsafe { std::slice::from_raw_parts_mut(self.ptr.cast(), self.len) }
    }
}

impl Drop for Aligned {
    fn drop(&mut self) {
        if let Ok(prj) = prj::load() {
            // SAFETY: allocated by PrjAllocateAlignedBuffer.
            unsafe { (prj.free_aligned_buffer)(self.ptr) };
        }
    }
}

fn core_hr(e: &Error) -> HRESULT {
    match e.kind {
        ErrorKind::PasswordRequired | ErrorKind::WrongPassword | ErrorKind::KeyRequired => {
            hr(ERROR_ACCESS_DENIED)
        }
        ErrorKind::Cancelled => hr(ERROR_OPERATION_ABORTED),
        _ => hr(ERROR_FILE_CORRUPT),
    }
}

/// Where a callback's data goes: its context and stream.
struct Target {
    ctx: PRJ_NAMESPACE_VIRTUALIZATION_CONTEXT,
    stream: GUID,
}

/// Writes `length` bytes from `offset` of a file, read by `read` (which fills a buffer and
/// says how much it put there; 0 at the end), in aligned chunks.
fn write_out(
    p: &Provider,
    to: &Target,
    offset: u64,
    length: u32,
    cancel: &AtomicBool,
    mut read: impl FnMut(&mut [u8]) -> std::result::Result<usize, HRESULT>,
) -> HRESULT {
    let Ok(prj) = prj::load() else {
        return E_FAIL;
    };
    let chunk = p.chunk.load(Ordering::Relaxed);
    let Some(mut buf) = Aligned::new(to.ctx, chunk.min(length.max(1) as usize)) else {
        return E_OUTOFMEMORY;
    };
    let end = offset + u64::from(length);
    let mut pos = offset;
    while pos < end {
        if cancel.load(Ordering::Relaxed) || p.stopping.load(Ordering::Relaxed) {
            return hr(ERROR_OPERATION_ABORTED);
        }
        let want = (end - pos).min(buf.len as u64) as usize;
        let slice = &mut buf.slice()[..want];
        let mut got = 0;
        while got < want {
            match read(&mut slice[got..]) {
                Ok(0) => break,
                Ok(n) => got += n,
                Err(h) => return h,
            }
        }
        if got == 0 {
            return hr(ERROR_HANDLE_EOF);
        }
        // SAFETY: the callback's context and stream, an aligned buffer holding `got` bytes;
        // `pos` is the callback's offset plus whole chunks.
        let h = unsafe { (prj.write_file_data)(to.ctx, &to.stream, buf.ptr, pos, got as u32) };
        if h != S_OK {
            return h;
        }
        pos += got as u64;
        if got < want && pos < end {
            return hr(ERROR_HANDLE_EOF);
        }
    }
    S_OK
}

/// A file's data straight from the archive, with a reader of the pool.
fn serve_direct(
    p: &Provider,
    to: &Target,
    entry: usize,
    offset: u64,
    length: u32,
    cancel: &Arc<AtomicBool>,
) -> HRESULT {
    let reader = lock(&p.readers).pop();
    let mut reader = match reader {
        Some(r) => r,
        None => match open_reader(&p.archive, &p.way_in) {
            Ok(r) => r,
            Err(e) => return core_hr(&e),
        },
    };
    let result = (|| {
        let mut cx = MountCtx {
            way_in: &p.way_in,
            cancel: Some(cancel.clone()),
        };
        let mut r = match reader.open_entry(entry, &mut cx) {
            Ok(r) => r,
            Err(e) => return core_hr(&e),
        };
        // A compressed entry can't seek: reach `offset` by reading.
        match std::io::copy(&mut r.by_ref().take(offset), &mut std::io::sink()) {
            Ok(n) if n == offset => {}
            Ok(_) => return hr(ERROR_HANDLE_EOF),
            Err(_) => return hr(ERROR_FILE_CORRUPT),
        }
        write_out(p, to, offset, length, cancel, |buf| {
            loop {
                match r.read(buf) {
                    Ok(n) => return Ok(n),
                    Err(e) if e.kind() == std::io::ErrorKind::Interrupted => {}
                    Err(e) => return Err(core_hr(&Error::from_io(&e))),
                }
            }
        })
    })();
    lock(&p.readers).push(reader);
    result
}

/// What the one pass keeps (§3.5): every file entry the tree uses, in the spool.
struct SpoolSink<'a> {
    spool: &'a Spool,
    needed: &'a HashSet<usize>,
}

impl EntrySink for SpoolSink<'_> {
    fn entry(&mut self, entry: &Entry, data: &mut dyn Read, _: &mut dyn Ctx) -> Result<()> {
        if !self.spool.go_on() {
            return Err(Error::cancelled());
        }
        if entry.kind == EntryKind::File && self.needed.contains(&entry.id) {
            self.spool.append(entry.id, data)
        } else {
            std::io::copy(data, &mut std::io::sink()).map_err(|e| Error::from_io(&e))?;
            Ok(())
        }
    }
}

/// Starts the one pass, on a thread of its own.
fn start_pass(p: Arc<Provider>) {
    std::thread::spawn(move || {
        let Some(spool) = &p.spool else { return };
        let result = (|| {
            let mut cx = MountCtx {
                way_in: &p.way_in,
                cancel: Some(p.stopping.clone()),
            };
            let mut opened = beezip_core::open(&p.archive, &OpenOptions::default(), &mut cx)?;
            let mut sink = SpoolSink {
                spool,
                needed: &p.needed,
            };
            opened.reader.extract(&Selection::all(), &mut sink, &mut cx)
        })();
        spool.finish(result);
    });
}

/// A file's data from the spool, once the pass has reached it.
fn serve_spooled(
    p: &Arc<Provider>,
    spool: &Spool,
    to: &Target,
    entry: usize,
    offset: u64,
    length: u32,
    cancel: &Arc<AtomicBool>,
) -> HRESULT {
    let (at, len) = match spool.wait_for(entry, || start_pass(p.clone())) {
        Ok(found) => found,
        Err(e) => return core_hr(&e),
    };
    if offset.saturating_add(u64::from(length)) > len {
        return hr(ERROR_HANDLE_EOF);
    }
    let mut pos = at + offset;
    write_out(p, to, offset, length, cancel, |buf| {
        let n = spool.read_at(buf, pos).map_err(|e| core_hr(&e))?;
        pos += n as u64;
        Ok(n)
    })
}

unsafe extern "system" fn get_file_data(
    data: *const PRJ_CALLBACK_DATA,
    offset: u64,
    length: u32,
) -> HRESULT {
    guarded(|| {
        // SAFETY: ProjFS's argument.
        let (p, path, command, to, version) = unsafe {
            let d = &*data;
            (
                provider_arc(data),
                units(d.FilePathName),
                d.CommandId,
                Target {
                    ctx: d.NamespaceVirtualizationContext,
                    stream: d.DataStreamId,
                },
                d.VersionInfo,
            )
        };
        // By the node number the placeholder carries, which follows it when it is renamed (a
        // file of the archive moved aside to save another in its place); else by the path.
        let by_version = (!version.is_null())
            .then(|| {
                // SAFETY: non-null, ProjFS's.
                let v = unsafe { &*version };
                (&v.ProviderID[..8] == PROVIDER_ID).then(|| {
                    let mut b = [0u8; 8];
                    b.copy_from_slice(&v.ContentID[..8]);
                    u64::from_le_bytes(b) as usize
                })
            })
            .flatten();
        let Some(n) = by_version
            .filter(|&n| n < p.tree.nodes.len())
            .or_else(|| p.tree.lookup(path))
        else {
            return hr(ERROR_FILE_NOT_FOUND);
        };
        let node = &p.tree.nodes[n];
        let Some(entry) = node.entry.filter(|_| !node.dir) else {
            return hr(ERROR_FILE_NOT_FOUND);
        };
        let cancel = Arc::new(AtomicBool::new(false));
        lock(&p.cancels).insert(command, cancel.clone());
        let result = match &p.spool {
            Some(spool) => serve_spooled(&p, spool, &to, entry, offset, length, &cancel),
            None => serve_direct(&p, &to, entry, offset, length, &cancel),
        };
        lock(&p.cancels).remove(&command);
        if result == S_OK {
            lock(&p.budget).hydrated(n, node.size);
            evict_if_over(&p);
        }
        result
    })
}

unsafe extern "system" fn query_file_name(data: *const PRJ_CALLBACK_DATA) -> HRESULT {
    guarded(|| {
        // SAFETY: ProjFS's argument.
        let (p, path) = unsafe { (provider(data), units((*data).FilePathName)) };
        if p.tree.lookup(path).is_some() {
            S_OK
        } else {
            hr(ERROR_FILE_NOT_FOUND)
        }
    })
}

unsafe extern "system" fn cancel_command(data: *const PRJ_CALLBACK_DATA) {
    guarded(|| {
        // SAFETY: ProjFS's argument.
        let (p, command) = unsafe { (provider(data), (*data).CommandId) };
        if let Some(flag) = lock(&p.cancels).get(&command) {
            flag.store(true, Ordering::Relaxed);
        }
        S_OK
    });
}

// ---- The budget ----

/// Past the budget, turns the files read longest ago back into placeholders, on a thread of its
/// own (§3.5).
fn evict_if_over(p: &Arc<Provider>) {
    if !lock(&p.budget).over() || p.eviction_running.swap(true, Ordering::AcqRel) {
        return;
    }
    let p = p.clone();
    std::thread::spawn(move || {
        let gone = lock(&p.budget).evictions();
        if let Ok(prj) = prj::load() {
            for (n, size) in gone {
                if p.stopping.load(Ordering::Relaxed) {
                    break;
                }
                let path = p.tree.rel_path_w(n);
                lock(&p.evicting).insert(n);
                let mut cause: PRJ_UPDATE_FAILURE_CAUSES = 0;
                // SAFETY: the running instance's context, a NUL-terminated path, an out value.
                let h = unsafe {
                    (prj.delete_file)(
                        p.context(),
                        path.as_ptr(),
                        PRJ_UPDATE_ALLOW_DIRTY_METADATA,
                        &mut cause,
                    )
                };
                lock(&p.evicting).remove(&n);
                if h != S_OK {
                    lock(&p.budget).kept(n, size);
                }
            }
        }
        p.eviction_running.store(false, Ordering::Release);
    });
}

// ---- Notifications ----

/// In a debug build, `BEEZIP_OPEN_LOG` names a file each notification is written to, for the
/// manual checks.
fn debug_log(line: impl FnOnce() -> String) {
    static LOG: std::sync::OnceLock<Option<Mutex<std::fs::File>>> = std::sync::OnceLock::new();
    let log = LOG.get_or_init(|| {
        let path = std::env::var_os("BEEZIP_OPEN_LOG").filter(|_| cfg!(debug_assertions))?;
        std::fs::OpenOptions::new()
            .create(true)
            .append(true)
            .open(path)
            .ok()
            .map(Mutex::new)
    });
    if let Some(file) = log {
        use std::io::Write;
        let _ = writeln!(lock(file), "{}", line());
    }
}

unsafe extern "system" fn notification(
    data: *const PRJ_CALLBACK_DATA,
    is_dir: bool,
    n: PRJ_NOTIFICATION,
    dest: PCWSTR,
    _params: *mut PRJ_NOTIFICATION_PARAMETERS,
) -> HRESULT {
    guarded(|| {
        // SAFETY: ProjFS's arguments.
        let (p, path, dest, pid) = unsafe {
            (
                provider(data),
                Provider::path_str(units((*data).FilePathName)),
                Provider::path_str(units(dest)),
                (*data).TriggeringProcessId,
            )
        };
        let verdict = |allowed: bool| {
            if allowed {
                S_OK
            } else {
                hr(ERROR_ACCESS_DENIED)
            }
        };
        debug_log(|| {
            format!("notification {n} dir={is_dir} path={path:?} dest={dest:?} pid={pid}")
        });
        match n {
            PRJ_NOTIFICATION_PRE_DELETE => {
                let item = p.archive_item(&path);
                if item.is_some_and(|n| lock(&p.evicting).contains(&n)) {
                    return S_OK;
                }
                let allowed = rules::allowed(
                    Change::Delete,
                    p.item(&path),
                    item.is_some() && sys::is_antimalware(pid),
                    None,
                );
                verdict(allowed)
            }
            // An empty destination is out of the folder.
            PRJ_NOTIFICATION_PRE_RENAME => verdict(rules::allowed(
                Change::Rename,
                p.item(&path),
                false,
                (!dest.is_empty()).then(|| p.item(&dest)),
            )),
            PRJ_NOTIFICATION_PRE_SET_HARDLINK => {
                verdict(rules::allowed(Change::Hardlink, p.item(&path), false, None))
            }
            // Saving in place: the person's from now on (§3.6).
            PRJ_NOTIFICATION_FILE_PRE_CONVERT_TO_FULL => {
                let allowed = rules::allowed(Change::Write, p.item(&path), false, None);
                if allowed && !is_dir {
                    p.mark_changed(&path);
                }
                verdict(allowed)
            }
            // Made by the person, or made again after antimalware deleted the archive's: theirs.
            PRJ_NOTIFICATION_NEW_FILE_CREATED => {
                lock(&p.added).created(&path, is_dir);
                p.added_changed.store(true, Ordering::Release);
                S_OK
            }
            // A file renamed is the person's under its new name, the archive's or a changed
            // one, and so is one put in place of the archive's; the archive's name stays empty
            // until Close, or until something takes it. Neither goes back to a placeholder.
            PRJ_NOTIFICATION_FILE_RENAMED => {
                let from = p.archive_item(&path);
                if let Some(n) = from {
                    lock(&p.budget).forget(n);
                }
                if !dest.is_empty()
                    && let Some(n) = p.archive_item(&dest)
                {
                    lock(&p.budget).forget(n);
                }
                // The archive's file at the old name, whoever's content it had, is gone from
                // the folder: putting the changes into the archive takes it out (§3.6).
                if !is_dir
                    && let Some(n) = p.tree.lookup_str(&path)
                    && !p.tree.nodes[n].dir
                {
                    lock(&p.gone).renamed(&p.tree.rel_path(n));
                }
                lock(&p.changed).forget(&path);
                lock(&p.added).renamed(&path, &dest, is_dir);
                if from.is_some() && !is_dir && !dest.is_empty() {
                    lock(&p.to_full).push(dest);
                }
                p.added_changed.store(true, Ordering::Release);
                S_OK
            }
            // Windows can't be asked first (S5): the file's content is already the person's.
            PRJ_NOTIFICATION_FILE_OVERWRITTEN => {
                if !is_dir {
                    p.mark_changed(&path);
                }
                S_OK
            }
            PRJ_NOTIFICATION_HARDLINK_CREATED => {
                if !dest.is_empty() {
                    lock(&p.added).created(&dest, false);
                    p.added_changed.store(true, Ordering::Release);
                }
                S_OK
            }
            PRJ_NOTIFICATION_FILE_OPENED => {
                if !is_dir && let Some(n) = p.archive_item(&path) {
                    lock(&p.budget).opened(n);
                }
                S_OK
            }
            PRJ_NOTIFICATION_FILE_HANDLE_CLOSED_NO_MODIFICATION => {
                if !is_dir && let Some(n) = p.archive_item(&path) {
                    lock(&p.budget).closed(n);
                }
                S_OK
            }
            PRJ_NOTIFICATION_FILE_HANDLE_CLOSED_FILE_MODIFIED => {
                if !is_dir && let Some(n) = p.archive_item(&path) {
                    lock(&p.budget).closed(n);
                    p.mark_changed(&path);
                }
                S_OK
            }
            PRJ_NOTIFICATION_FILE_HANDLE_CLOSED_FILE_DELETED => {
                if lock(&p.changed).forget(&path) {
                    p.added_changed.store(true, Ordering::Release);
                } else if lock(&p.added).contains(&path) {
                    lock(&p.added).deleted(&path);
                    p.added_changed.store(true, Ordering::Release);
                } else if let Some(n) = p.tree.lookup_str(&path) {
                    // Deleted by antimalware: gone from the folder until it closes.
                    let mut b = lock(&p.budget);
                    b.closed(n);
                    b.forget(n);
                }
                S_OK
            }
            _ => S_OK,
        }
    })
}

// ---- Running ----

/// A random id, 32 hex digits.
fn new_id() -> String {
    uuid::Uuid::new_v4().simple().to_string()
}

fn guid(id: &str) -> GUID {
    let v = u128::from_str_radix(id, 16).unwrap_or(0);
    GUID::from_u128(v)
}

/// Makes the archive's files the person renamed full files, outside ProjFS's callbacks: opened
/// for writing, nothing written, ProjFS fills one from the archive and turns it into a full
/// file, theirs to keep at Close (§3.6). One gone already (a safe save's old copy, deleted) is
/// skipped; one held without write sharing is tried again next time.
fn make_full(p: &Provider, folder: &Path) {
    const ERROR_SHARING_VIOLATION: i32 = 32;
    let paths = std::mem::take(&mut *lock(&p.to_full));
    for rel in paths {
        if let Err(e) = std::fs::OpenOptions::new()
            .write(true)
            .open(folder.join(&rel))
            && e.raw_os_error() == Some(ERROR_SHARING_VIOLATION)
        {
            lock(&p.to_full).push(rel);
        }
    }
}

/// What the person added, changed and renamed away, as the notifications said.
fn tracked(p: &Provider, folder: &Path) -> Added {
    let (added, changed) = (lock(&p.added), lock(&p.changed));
    let found = Found {
        top: added.top_most(),
        changed: changed.list(),
        gone: lock(&p.gone).still_gone(|rel| added.contains(rel) || changed.contains(rel)),
    };
    drop((added, changed));
    summary(folder, &found)
}

/// What the person added and changed, from what is on disk once ProjFS has stopped: full files
/// and folders are theirs; one the archive has a file of is a changed file.
fn on_disk(p: &Provider, folder: &Path) -> Option<Added> {
    let mut found = Found::default();
    for (rel, dir) in super::scan::added(folder).ok()? {
        let archive_file = !dir
            && p.tree
                .lookup_str(&rel)
                .is_some_and(|n| !p.tree.nodes[n].dir);
        if archive_file {
            found.changed.push(rel);
        } else {
            found.top.push((rel, dir));
        }
    }
    found.gone = lock(&p.gone).still_gone(|rel| found.has(rel));
    Some(summary(folder, &found))
}

fn budget_limit(folder: &Path) -> u64 {
    // Debug builds take BEEZIP_OPEN_BUDGET (bytes), so the tests can see files go back.
    if cfg!(debug_assertions)
        && let Some(v) = std::env::var_os("BEEZIP_OPEN_BUDGET")
        && let Some(n) = v.to_str().and_then(|s| s.parse::<u64>().ok())
    {
        return n;
    }
    budget::limit(sys::free_space(folder))
}

/// Serves the folder until its close event is set; see [`crate::serve`].
pub(crate) fn run(serve: Serve, ready: impl FnOnce(&State)) -> Result<State> {
    let prj = prj::load_or_err()?;
    let archive = std::path::absolute(&serve.archive).unwrap_or(serve.archive.clone());
    // The parts there are: a `.bhive` opens with one missing between them (volume.rs).
    let parts = match beezip_core::volume::find_set_with_gaps(&archive)? {
        Some(set) => set.parts,
        None => vec![archive.clone()],
    };
    let _held = sys::hold(&parts)?;

    let mut cx = MountCtx {
        way_in: &serve.way_in,
        cancel: None,
    };
    let mut opened = beezip_core::open(&archive, &OpenOptions::default(), &mut cx)?;
    let info = opened.reader.info(&mut cx)?;
    let solid =
        info.solid || !beezip_core::format::caps_for(info.format, &info.codecs).random_access;
    let tree = Tree::build(opened.reader.entries(&mut cx)?, prj::cmp);
    let entries = opened.reader.entries(&mut cx)?;
    let encrypted = tree.files().any(|n| {
        tree.nodes[n]
            .entry
            .and_then(|e| entries.get(e))
            .is_some_and(|e| e.encrypted)
    });
    if encrypted && serve.way_in.password.is_none() && serve.way_in.kept.is_empty() {
        return Err(Error::new(
            ErrorKind::PasswordRequired,
            "the archive's files are encrypted, and no password was given",
        ));
    }
    let needed: HashSet<usize> = tree.files().filter_map(|n| tree.nodes[n].entry).collect();

    let folders = &serve.folders;
    let id = new_id();
    // The event first: from here on the folder is seen as running, so no cleanup takes it.
    let event = CloseEvent::create(&id)?;
    let name = folders.free_name(&archive);
    let folder = folders.folder(&name);
    let mut state = State {
        version: STATE_VERSION,
        name: name.clone(),
        archive: archive.clone(),
        folder: folder.clone(),
        mode: FolderMode::Projfs,
        id: id.clone(),
        pid: std::process::id(),
        started: beezip_core::time::rfc3339(SystemTime::now()),
        ready: false,
        left_out: tree.left_out,
        added: Added::default(),
    };
    folders.write_state(&state)?;
    let undo = |folders: &Folders, e: Error| {
        let _ = std::fs::remove_dir(&folder);
        let _ = folders.remove_state(&name);
        e
    };
    if let Err(e) = std::fs::create_dir(&folder) {
        return Err(undo(folders, Error::io(folder.display(), &e)));
    }
    sys::mark_not_indexed(&folder);
    let spool = if solid {
        match Spool::create(&folders.spool_file(&name)) {
            Ok(s) => Some(s),
            Err(e) => return Err(undo(folders, e)),
        }
    } else {
        None
    };
    let folder_w = sys::wide(&folder);
    let instance = guid(&id);
    // SAFETY: a NUL-terminated path; no target (the root itself), no version info.
    let h = unsafe {
        (prj.mark_directory_as_placeholder)(
            folder_w.as_ptr(),
            std::ptr::null(),
            std::ptr::null(),
            &instance,
        )
    };
    if h != S_OK {
        return Err(undo(
            folders,
            Error::new(
                ErrorKind::Io,
                format!("ProjFS can't use {}: {h:#010x}", folder.display()),
            ),
        ));
    }

    let provider = Arc::new(Provider {
        tree,
        archive,
        way_in: serve.way_in.clone(),
        spool,
        needed,
        readers: Mutex::new(vec![opened.reader]),
        enums: Mutex::new(HashMap::new()),
        cancels: Mutex::new(HashMap::new()),
        chunk: AtomicUsize::new(CHUNK),
        context: AtomicPtr::new(std::ptr::null_mut()),
        stopping: Arc::new(AtomicBool::new(false)),
        budget: Mutex::new(Budget::new(budget_limit(&folder))),
        evicting: Mutex::new(HashSet::new()),
        eviction_running: AtomicBool::new(false),
        added: Mutex::new(AddedSet::default()),
        changed: Mutex::new(ChangedSet::default()),
        gone: Mutex::new(GoneSet::default()),
        added_changed: AtomicBool::new(false),
        to_full: Mutex::new(Vec::new()),
    });
    let callbacks = PRJ_CALLBACKS {
        StartDirectoryEnumerationCallback: Some(start_enum),
        EndDirectoryEnumerationCallback: Some(end_enum),
        GetDirectoryEnumerationCallback: Some(get_enum),
        GetPlaceholderInfoCallback: Some(get_placeholder_info),
        GetFileDataCallback: Some(get_file_data),
        QueryFileNameCallback: Some(query_file_name),
        NotificationCallback: Some(notification),
        CancelCommandCallback: Some(cancel_command),
    };
    let empty = sys::wide("");
    let mut mapping = [PRJ_NOTIFICATION_MAPPING {
        NotificationBitMask: NOTIFY,
        NotificationRoot: empty.as_ptr(),
    }];
    let options = PRJ_STARTVIRTUALIZING_OPTIONS {
        Flags: PRJ_FLAG_NONE,
        PoolThreadCount: 0,
        ConcurrentThreadCount: 0,
        NotificationMappings: mapping.as_mut_ptr(),
        NotificationMappingsCount: 1,
    };
    // One count of the Arc goes to ProjFS as the instance context, taken back after stopping.
    let instance_context = Arc::into_raw(provider.clone());
    let mut ctx: PRJ_NAMESPACE_VIRTUALIZATION_CONTEXT = std::ptr::null_mut();
    // SAFETY: a NUL-terminated root, a callback table, a context pointer and options that
    // outlive the instance (until PrjStopVirtualizing below).
    let h = unsafe {
        (prj.start_virtualizing)(
            folder_w.as_ptr(),
            &callbacks,
            instance_context.cast(),
            &options,
            &mut ctx,
        )
    };
    if h != S_OK {
        // SAFETY: the count given above; ProjFS never started, so nothing else uses it.
        drop(unsafe { Arc::from_raw(instance_context) });
        return Err(undo(
            folders,
            Error::new(
                ErrorKind::Io,
                format!("ProjFS can't start on {}: {h:#010x}", folder.display()),
            ),
        ));
    }
    provider.context.store(ctx, Ordering::Release);
    let mut info = PRJ_VIRTUALIZATION_INSTANCE_INFO::default();
    // SAFETY: the running instance; an out struct.
    if unsafe { (prj.get_virtualization_instance_info)(ctx, &mut info) } == S_OK {
        let align = info.WriteAlignment.max(1) as usize;
        provider
            .chunk
            .store((CHUNK / align).max(1) * align, Ordering::Relaxed);
    }

    state.folder = sys::final_path(&folder);
    state.ready = true;
    let _ = folders.write_state(&state);
    if folders.sets_run_once() {
        sys::set_run_once();
    }
    ready(&state);
    if serve.explorer {
        sys::open_explorer(&state.folder);
    }

    // Until closed: keep the state's added files current, at most once a second, and make the
    // files renamed meanwhile full ones, the last of them before ProjFS stops.
    loop {
        let closing = event.wait(Some(Duration::from_secs(1)));
        make_full(&provider, &folder);
        if closing {
            break;
        }
        if provider.added_changed.swap(false, Ordering::AcqRel) {
            state.added = tracked(&provider, &folder);
            let _ = folders.write_state(&state);
        }
    }

    provider.stopping.store(true, Ordering::Release);
    if let Some(spool) = &provider.spool {
        spool.stop();
    }
    for flag in lock(&provider.cancels).values() {
        flag.store(true, Ordering::Relaxed);
    }
    // SAFETY: the running instance; not used afterwards.
    unsafe { (prj.stop_virtualizing)(ctx) };
    // SAFETY: the count given to ProjFS, which calls back no more.
    drop(unsafe { Arc::from_raw(instance_context) });
    // What is on disk now is the truth: anything a notification missed is found too.
    state.added = on_disk(&provider, &folder).unwrap_or_else(|| tracked(&provider, &folder));
    let _ = folders.write_state(&state);
    Ok(state)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn ids_make_guids() {
        let id = new_id();
        assert_eq!(id.len(), 32);
        assert_ne!(guid_u128(&guid(&id)), 0);
        assert_eq!(
            guid_u128(&guid(&id)),
            u128::from_str_radix(&id, 16).unwrap_or(0)
        );
    }

    #[test]
    fn times() {
        assert_eq!(filetime(None), 0);
        assert_eq!(filetime(Some(UNIX_EPOCH)), 116_444_736_000_000_000);
    }
}
