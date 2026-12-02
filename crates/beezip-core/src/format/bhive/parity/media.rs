//! What recovery data reads and writes through: an archive read at any offset, by any thread, and
//! a file written at any offset. Reading is behind [`ReadAt`] so that a test can make chosen
//! ranges fail, as a disk's bad sectors do: a range that can't be read is damage, not an error.

use std::{
    fs::File,
    io::{self, Seek, SeekFrom, Write},
    sync::Mutex,
};

/// Bytes read at an offset, from any thread.
pub trait ReadAt: Send + Sync {
    /// Fills `buf` from `offset`: all of it, or an error, also past the end.
    fn read_exact_at(&self, offset: u64, buf: &mut [u8]) -> io::Result<()>;
}

impl ReadAt for File {
    #[cfg(unix)]
    fn read_exact_at(&self, offset: u64, buf: &mut [u8]) -> io::Result<()> {
        std::os::unix::fs::FileExt::read_exact_at(self, buf, offset)
    }

    /// `seek_read` moves the handle's position, which a clone shares: a writer that reads back
    /// through a clone seeks before it writes again.
    #[cfg(windows)]
    fn read_exact_at(&self, mut offset: u64, mut buf: &mut [u8]) -> io::Result<()> {
        use std::os::windows::fs::FileExt;
        while !buf.is_empty() {
            match self.seek_read(buf, offset) {
                Ok(0) => return Err(io::ErrorKind::UnexpectedEof.into()),
                Ok(n) => {
                    buf = &mut buf[n..];
                    offset += n as u64;
                }
                Err(e) if e.kind() == io::ErrorKind::Interrupted => {}
                Err(e) => return Err(e),
            }
        }
        Ok(())
    }
}

impl ReadAt for [u8] {
    fn read_exact_at(&self, offset: u64, buf: &mut [u8]) -> io::Result<()> {
        let from = usize::try_from(offset).ok().filter(|&f| f <= self.len());
        match from.and_then(|f| self.get(f..f + buf.len())) {
            Some(src) => {
                buf.copy_from_slice(src);
                Ok(())
            }
            None => Err(io::ErrorKind::UnexpectedEof.into()),
        }
    }
}

impl ReadAt for Vec<u8> {
    fn read_exact_at(&self, offset: u64, buf: &mut [u8]) -> io::Result<()> {
        self.as_slice().read_exact_at(offset, buf)
    }
}

impl<T: ReadAt + ?Sized> ReadAt for &T {
    fn read_exact_at(&self, offset: u64, buf: &mut [u8]) -> io::Result<()> {
        (**self).read_exact_at(offset, buf)
    }
}

/// A `Write + Seek` behind a lock, read at an offset: a buffer a writer writes to and reads back
/// from, as the fixtures and tests write archives in memory.
impl<W: io::Read + Seek + Send> ReadAt for Mutex<W> {
    fn read_exact_at(&self, offset: u64, buf: &mut [u8]) -> io::Result<()> {
        let mut w = self
            .lock()
            .map_err(|_| io::Error::other("a poisoned lock"))?;
        let at = w.stream_position()?;
        let read = w
            .seek(SeekFrom::Start(offset))
            .and_then(|_| w.read_exact(buf));
        w.seek(SeekFrom::Start(at))?;
        read
    }
}

/// Bytes written at an offset: the mended archive, or the archive a block is added to.
pub trait WriteAt {
    fn write_all_at(&mut self, offset: u64, buf: &[u8]) -> io::Result<()>;
}

impl<W: Write + Seek + ?Sized> WriteAt for W {
    fn write_all_at(&mut self, offset: u64, buf: &[u8]) -> io::Result<()> {
        self.seek(SeekFrom::Start(offset))?;
        self.write_all(buf)
    }
}

/// A reader whose chosen ranges fail, as bad sectors do.
#[cfg(test)]
pub struct Faulty<R> {
    pub inner: R,
    pub bad: Vec<std::ops::Range<u64>>,
}

#[cfg(test)]
impl<R: ReadAt> ReadAt for Faulty<R> {
    fn read_exact_at(&self, offset: u64, buf: &mut [u8]) -> io::Result<()> {
        let end = offset + buf.len() as u64;
        if self.bad.iter().any(|r| r.start < end && offset < r.end) {
            return Err(io::Error::other("a sector that doesn't read"));
        }
        self.inner.read_exact_at(offset, buf)
    }
}
