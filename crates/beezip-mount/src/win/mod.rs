//! The Windows side: ProjectedFSLib.dll loaded at run time, the provider, and the Win32 calls
//! around them. The crate's only unsafe code.

pub(crate) mod explorer;
pub(crate) mod prj;
pub(crate) mod provider;
pub(crate) mod scan;
pub(crate) mod sys;
