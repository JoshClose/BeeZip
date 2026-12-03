// Prevents an extra console window on Windows in release builds. Do not remove.
#![cfg_attr(not(debug_assertions), windows_subsystem = "windows")]

fn main() {
    // The sign-in cleanup of archives opened as folders (docs/M18.md §3.2): RunOnce starts this
    // windowed program, so no console opens; it cleans up and exits before any window.
    if std::env::args_os()
        .nth(1)
        .is_some_and(|a| a == beezip_commands::mount::CLEANUP_ARG)
    {
        beezip_commands::mount::cleanup_at_sign_in();
        return;
    }
    beezip_desktop_lib::run();
}
