//! The BeeZip desktop app: a Tauri shell over the shared command engine.

mod drag;
mod ipc;
mod job;
mod open;
mod opened;
mod prompts;
mod reveal;
mod save;
mod update;

use std::{
    path::Path,
    sync::{Arc, Mutex},
    time::{Duration, Instant, SystemTime},
};

use beezip_commands::{Engine, EngineOptions, Policy, Theme, config, registry};
use tauri::{Emitter, Listener, Manager, RunEvent, WindowEvent};

use crate::{
    open::{MAIN, Pending, Warnings},
    opened::{ENTRY_CHANGED, Forget, OPENED_FORGET, Opened},
    prompts::GuiInteractor,
};

/// How long quitting waits for cancelled jobs to remove their partial files, as `beezip mcp`
/// does on disconnect.
const EXIT_WAIT: Duration = Duration::from_secs(10);

#[cfg_attr(mobile, tauri::mobile_entry_point)]
pub fn run() {
    // The config is read at startup (docs/M1.md §4.1), and replaced by `settings.set`
    // (docs/M4.md §7.3); its warnings go to the page.
    let loaded = config::load();
    let warnings = loaded.warnings.clone();
    let theme = loaded
        .config
        .as_ref()
        .map(|c| c.desktop.theme)
        .unwrap_or_default();
    let options = EngineOptions {
        // The settings page's Install: a click on the menu starts this app.
        shell_app: std::env::current_exe().ok(),
        ..EngineOptions::from_loaded(loaded, Policy::unrestricted())
    };
    let engine = Engine::with_options(registry(), options);
    let gui = Arc::new(GuiInteractor::new({
        let engine = engine.clone();
        move |job| engine.is_cancelled(job)
    }));
    let app = tauri::Builder::default()
        // First, as the plugin requires: a second BeeZip.exe hands its arguments to this one
        // and exits before it builds anything.
        .plugin(tauri_plugin_single_instance::init(|app, args, cwd| {
            open::forward(app, &args, &cwd);
        }))
        .plugin(tauri_plugin_opener::init())
        .plugin(tauri_plugin_dialog::init())
        // Updates (docs/M6.md §9.4), driven from Rust only: the page has no updater permission.
        .plugin(tauri_plugin_updater::Builder::new().build())
        .manage(engine)
        .manage(gui)
        .manage(Warnings(Mutex::new(warnings)))
        .manage(Arc::new(Opened::default()))
        .manage(Pending::default())
        .manage(reveal::Revealed::default())
        .manage(update::Updates::default())
        // Back from an editor: entries opened from the tabs that changed (docs/M5.md §8.3).
        .on_window_event(|window, event| {
            if let WindowEvent::ThemeChanged(theme) = event {
                reveal::theme_changed(window, *theme);
            }
            if window.label() == MAIN && matches!(event, WindowEvent::Focused(true)) {
                let app = window.app_handle();
                for changed in app.state::<Arc<Opened>>().changed() {
                    let _ = app.emit_to(MAIN, ENTRY_CHANGED, changed);
                }
            }
        })
        .setup(move |app| {
            // Whether a password may take more than half this machine's memory (docs/M14.md
            // §5): a message box on the window in front, asked from the job's thread.
            let handle = app.handle().clone();
            app.state::<Arc<GuiInteractor>>()
                .ask_memory_with(move |_job, need, total| ask_memory(&handle, need, total));
            let handle = app.handle().clone();
            app.listen_any(OPENED_FORGET, move |event| {
                if let Ok(forget) = serde_json::from_str::<Forget>(event.payload()) {
                    handle.state::<Arc<Opened>>().forget(&forget.paths);
                }
            });
            // App-wide, before any window exists, so each opens in the right theme and later
            // windows and changes follow it (docs/M4.md §7.5). On this, the main thread, the
            // call takes effect at once.
            app.handle().set_theme(tauri_theme(theme));
            // Drag-out's window, on this thread (docs/M6.md §8.4). Without it, dragging rows out
            // fails with a message and Extract still works.
            #[cfg(windows)]
            if let Err(e) = drag::init() {
                eprintln!("BeeZip: dragging out won't work: {e}");
            }
            // Requests nobody read: BeeZip wasn't running, or couldn't start (§3.3). And drag
            // folders a BeeZip killed during a drop left behind (docs/M6.md §16 PR 7).
            std::thread::spawn(|| {
                job::sweep(&job::jobs_dir(), SystemTime::now(), job::MAX_REQUEST_AGE);
                drag::sweep(&drag::drag_dir(), SystemTime::now(), drag::MAX_FOLDER_AGE);
            });
            // A development build's own folder root (docs/M18.md): its folders open in Explorer
            // from the page as the real root's do.
            #[cfg(debug_assertions)]
            allow_open_root(app.handle())?;
            let args: Vec<String> = std::env::args().collect();
            let cwd = std::env::current_dir().unwrap_or_default();
            let launch = open::parse_args(&args, Path::new(&cwd));
            open::show(app.handle(), open::plan(app.handle(), launch))?;
            Ok(())
        })
        .invoke_handler(tauri::generate_handler![
            ipc::cmd_run,
            ipc::cmd_cancel,
            ipc::cmd_respond,
            ipc::cmd_list,
            ipc::cmd_launched,
            ipc::cmd_lock,
            reveal::cmd_ready,
            save::cmd_save_text,
            drag::cmd_drag_out,
            update::cmd_update_check,
            update::cmd_update_install
        ])
        .build(tauri::generate_context!())
        .expect("error while building the BeeZip app");
    app.run(|app, event| match event {
        RunEvent::Exit => cancel_and_wait(app),
        // Files Finder opens with BeeZip, at startup or later (docs/M6.md §8.3).
        #[cfg(target_os = "macos")]
        RunEvent::Opened { urls } => {
            let paths = urls.iter().filter_map(|u| u.to_file_path().ok()).collect();
            open::opened(app, paths);
        }
        _ => {}
    });
}

/// Lets the page open the folders under a development build's folder root (`BEEZIP_OPEN_ROOT`,
/// docs/M18.md) in Explorer, as capabilities/default.json lets it open the real root's.
#[cfg(debug_assertions)]
fn allow_open_root(app: &tauri::AppHandle) -> tauri::Result<()> {
    let Ok(folders) = beezip_commands::mount::Folders::user() else {
        return Ok(());
    };
    if folders.is_real() {
        return Ok(());
    }
    let folder = serde_json::json!({ "path": folders.root().join("*") });
    app.add_capability(
        tauri::ipc::CapabilityBuilder::new("open-root")
            .windows([MAIN, "job-*"])
            .permission_scoped("opener:allow-open-path", vec![folder], Vec::new()),
    )
}

/// `[desktop] theme` as Tauri takes it: `None` follows Windows.
fn tauri_theme(theme: Theme) -> Option<tauri::Theme> {
    match theme {
        Theme::System => None,
        Theme::Light => Some(tauri::Theme::Light),
        Theme::Dark => Some(tauri::Theme::Dark),
    }
}

/// Asks whether a password slot may use `need` MiB of this machine's `total`, in a message box
/// on BeeZip's window in front, or the main one. It waits on the job's thread; no by default.
fn ask_memory(app: &tauri::AppHandle, need: u64, total: u64) -> bool {
    use tauri_plugin_dialog::{DialogExt, MessageDialogButtons, MessageDialogKind};
    let mut dialog = app
        .dialog()
        .message(prompts::memory_question(need, total))
        .title("BeeZip")
        .kind(MessageDialogKind::Warning)
        .buttons(MessageDialogButtons::OkCancelCustom(
            "Use it".to_string(),
            "Don't open it".to_string(),
        ));
    let windows = app.webview_windows();
    let front = windows
        .values()
        .find(|w| w.is_focused().unwrap_or(false))
        .or_else(|| windows.get(MAIN));
    if let Some(window) = front {
        dialog = dialog.parent(window);
    }
    dialog.blocking_show()
}

/// Cancels whatever still runs and waits, up to [`EXIT_WAIT`], for it to clean up. Quitting
/// does this, and so does the updater just before it starts the installer.
pub(crate) fn cancel_and_wait(app: &tauri::AppHandle) {
    let engine = app.state::<Engine>();
    let gui = app.state::<Arc<GuiInteractor>>();
    for job in engine.jobs() {
        engine.cancel(job.id);
        gui.cancel_job(job.id);
    }
    let start = Instant::now();
    while !engine.jobs().is_empty() && start.elapsed() < EXIT_WAIT {
        std::thread::sleep(Duration::from_millis(50));
    }
}

#[cfg(test)]
mod tests {
    #![allow(clippy::unwrap_used)]

    /// A command missing from build.rs's app manifest or from the capability is refused at
    /// run time, by Tauri's ACL, and only there.
    #[test]
    fn every_command_is_declared_and_granted() {
        let lib = include_str!("lib.rs");
        let start = lib.find("generate_handler![").unwrap();
        let handler = &lib[start..start + lib[start..].find(']').unwrap()];
        let commands: Vec<&str> = handler
            .split(|c: char| !(c.is_ascii_alphanumeric() || c == '_' || c == ':'))
            .filter_map(|w| w.rsplit("::").next())
            .filter(|w| w.starts_with("cmd_"))
            .collect();
        assert!(commands.contains(&"cmd_drag_out"), "{commands:?}");
        let build = include_str!("../build.rs");
        let granted = include_str!("../capabilities/default.json");
        for c in &commands {
            assert!(build.contains(&format!("\"{c}\"")), "{c} isn't in build.rs");
            let permission = format!("\"allow-{}\"", c.replace('_', "-"));
            assert!(granted.contains(&permission), "{c} isn't granted");
        }
    }
}
