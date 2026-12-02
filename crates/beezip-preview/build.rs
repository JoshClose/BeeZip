//! Passes `beezip_preview.def` to link.exe, which exports COM's two entry points as PRIVATE
//! (docs/M4.md §4.4), and embeds a manifest asking for Common Controls 6 as resource 2, the one
//! Windows reads for a DLL (docs/M16.md §3): the pane's list is created inside that manifest's
//! activation context, so it has the themed look whatever the host's own manifest says.

fn main() {
    println!("cargo:rerun-if-changed=beezip_preview.def");
    let msvc = std::env::var("CARGO_CFG_TARGET_ENV").is_ok_and(|e| e == "msvc");
    if msvc {
        let dir = std::env::var("CARGO_MANIFEST_DIR").unwrap_or_default();
        let def = std::path::Path::new(&dir).join("beezip_preview.def");
        println!("cargo:rustc-cdylib-link-arg=/DEF:{}", def.display());
        println!("cargo:rustc-cdylib-link-arg=/MANIFEST:EMBED,ID=2");
        println!("cargo:rustc-cdylib-link-arg=/MANIFESTUAC:NO");
        println!(
            "cargo:rustc-cdylib-link-arg=/MANIFESTDEPENDENCY:type='win32' \
             name='Microsoft.Windows.Common-Controls' version='6.0.0.0' \
             processorArchitecture='*' publicKeyToken='6595b64144ccf1df' language='*'"
        );
    }
}
