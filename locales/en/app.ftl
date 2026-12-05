# BeeZip's app, in English: the source every other language translates (docs/M19.md).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip couldn't find it.
error-UnsupportedFormat = BeeZip can't open this type of file.
error-UnsupportedOperation = BeeZip can't do that with this archive.
error-PasswordRequired = It needs a password.
error-WrongPassword = The password is wrong.
error-Corrupt = The archive is damaged.
error-OutsideSandbox = That's outside the folders BeeZip may write to here.
error-KeyRequired = It's encrypted, and nothing here opens it.
error-SignatureRequired = It isn't signed by the signer it has to be.
error-Conflict = Something is already there.
error-LimitExceeded = It goes past one of BeeZip's limits.
error-Cancelled = Cancelled.
error-BackendUnavailable = Something BeeZip needs for this isn't available.
error-Io = Reading or writing a file failed.
error-Unsafe = Some entries were left out: extracting them wasn't safe.
error-InvalidArgs = BeeZip was asked for something it can't do.
error-Internal = Something went wrong in BeeZip.

## The welcome screen, shown with no archive open.

welcome-drop-here = Drop files here
welcome-drop-to-open = Drop to open
welcome-intro = Drop an archive to browse it, or files and folders to pack them into a new one. BeeZip reads zip, 7z, RAR, tar and compressed files, split archives included.
welcome-open = Open archive…
welcome-open-as-folder = Open as folder…
welcome-open-as-folder-title = Show an archive as a folder any program can use
welcome-new = New archive…
welcome-settings = Settings
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K lists every command.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Open archives with BeeZip?
default-app-choose = Choose BeeZip…
default-app-not-now = Not now
default-app-close = Close
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Windows lets you choose BeeZip for each type you use, on BeeZip's page in Settings.
default-app-windows-settings = Windows lets you choose BeeZip for each type you use, in Settings → Apps → Default apps.
default-app-other = BeeZip becomes the app for zip, 7z, tar and the other archives it reads.
default-app-macos = BeeZip becomes the app for zip, 7z, tar and the other archives it reads. macOS may ask you to confirm.
default-app-choosing = Choosing BeeZip
default-app-another = Another app

opening-title = Opening archives
opening-description = { $platform ->
    [windows] The app Explorer opens each type of archive with.
    [macos] The app Finder opens each type of archive with.
   *[other] The app your file manager opens each type of archive with.
}
opening-now = Now
opening-checking = Checking…
opening-check-failed = Couldn't check: { $error }
opening-unknown = The system doesn't say which app opens each type.
opening-windows-asks = Windows asks
opening-no-app = No app
opening-no-types = No types yet
opening-not-installed = This copy of BeeZip isn't installed, so it leaves file types alone.
opening-default-apps = Default apps
opening-default-apps-title = BeeZip's page in Windows' Settings, where you choose it for each type
opening-with-beezip = Open archives with BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = Settings
settings-description = Changes are saved as you make them.
settings-created-later = (created when you change a setting)
settings-open-config = Open config.toml
settings-opening-config = Opening config.toml
settings-show-in-folder = Show in folder
settings-showing-config = Showing config.toml
settings-done = Done
settings-load-failed = Couldn't read the settings: { $error }
settings-config-broken = config.toml can't be used, so BeeZip uses the defaults until it's fixed. Changing a setting here fixes the file if it's still valid TOML.
settings-paths-none = None

settings-appearance = Appearance
settings-theme = Theme
settings-theme-hint = { $platform ->
    [macos] System follows macOS's light or dark mode.
    [linux] System follows the system's light or dark mode.
   *[windows] System follows Windows' light or dark mode.
}
theme-system = System
theme-light = Light
theme-dark = Dark

settings-language = Language
settings-language-system = { $platform ->
    [macos] Same as macOS ({ $name })
    [linux] Same as the system ({ $name })
   *[windows] Same as Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] The app, its job windows, Explorer's menu and the preview pane. The command line stays in English.
   *[other] The app. The command line stays in English.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Translated by Claude (AI).
settings-language-correct = Suggest a correction
settings-language-pseudo = Pseudo-language, for testing

settings-extracting = Extracting
settings-extract-overwrite = A file is already there
overwrite-ask = Ask
overwrite-always = Replace it
overwrite-newer = Replace it if the archive's copy is newer
overwrite-rename = Keep both, renaming the new one
overwrite-never = Keep the existing file
settings-links = Links
settings-links-hint = Off, an archive's symbolic and hard links are skipped.
settings-links-check = Create the links an archive holds
settings-motw = Downloaded mark
settings-motw-hint = { $platform ->
    [macos] macOS checks an app marked as downloaded from the internet before it first opens.
   *[other] Windows warns before opening files marked as downloaded from the internet.
}
settings-motw-all = { $platform ->
    [macos] Keep it on the extracted files, as Archive Utility does
   *[other] Keep it on the extracted files, as Explorer does
}
settings-motw-none = Leave it off
settings-names = Name encoding
settings-names-hint = For names an archive stores as bytes: zips without the UTF-8 flag, and tars. Each tab can choose its own.
settings-threads = Threads
settings-extract-threads-hint = For zips and xz. 0 is one per core; 1 uses one.

settings-editing = Editing
settings-editing-description = Adding files to an archive, from the add dialog or beezip add.
settings-edit-overwrite = An entry is already there

settings-creating = Creating
settings-create-threads-hint = 0 is one per core.
settings-recovery = Recovery data
settings-recovery-hint = For new .bhive archives, from New archive and the command line: lets Repair rebuild damaged parts byte for byte.
settings-codec = Single-file codec
settings-codec-hint = What beezip compress uses when no codec is given.

settings-levels = Compression levels
settings-levels-description = { $platform ->
    [windows] The level BeeZip compresses at when you don't choose one, as from Explorer's menu or the command line. New archive and Add files start at it too. Lower is faster; higher makes smaller files. Until you move a slider, each format keeps its own default.
   *[other] The level BeeZip compresses at when you don't choose one, as from the command line. New archive and Add files start at it too. Lower is faster; higher makes smaller files. Until you move a slider, each format keeps its own default.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = For { $what }.
settings-levels-and = { $first }, and { $second }
settings-levels-files = { $list } files
settings-levels-streams = { $name } streams
settings-levels-archives = { $list } archives
settings-levels-default-of = { $name }'s default is { $level }.
level-default = { $level } (default)
level-reset = Put { $name } back to its default
level-reset-all-title = Back to the defaults
level-reset-title = Back to the default, { $level }

settings-limits = Limits
settings-limits-description = What stops zip bombs and runaway archives. Empty puts a limit back to its default.
settings-expansion = Expansion
settings-expansion-hint = The most an archive may grow: unpacked size over packed size.
settings-entries = Entries
settings-entries-hint = The most entries an archive may hold.
settings-memory = Decoder memory
settings-memory-hint = In MiB, for each decoder.
settings-total = Total size
settings-total-hint = The most one job may unpack, in bytes.
settings-unlimited = Unlimited

settings-job-windows = Job windows
settings-job-windows-description = Explorer's menu opens one for each click: Extract here, Test archive, Add to…
settings-when-done = When it's done
settings-close-when-done = Close the window after a success where nothing was skipped or renamed

settings-store = Microsoft Store
settings-store-description = The Microsoft Store keeps this copy of BeeZip up to date.
settings-store-local-cache = These settings are in the Store package's own folder, which Windows removes when BeeZip is uninstalled.
settings-updates = Updates
settings-updates-description = BeeZip asks GitHub for its newest release. An update is downloaded and installed only when you click it.
settings-look-for-updates = Look for updates
settings-updates-check = When BeeZip starts, at most once a day

settings-mcp = MCP server
settings-mcp-description = For beezip mcp, which AI assistants use. Its --root and --read-only flags win over these.
settings-mcp-roots = May write under
settings-mcp-roots-hint = One folder per line. With none, assistants can read archives but write nothing.
settings-read-only = Read only
settings-read-only-check = Offer only the commands that don't write

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Explorer menu
explorer-description = BeeZip's entries in Explorer's right-click menu, and its preview pane, for your Windows account.
explorer-menu = Menu
explorer-checking = Checking…
explorer-only-windows = Explorer's menu is only on Windows.
explorer-check-failed = Couldn't check the menu: { $error }
explorer-installed-top = Installed: items at the top level
explorer-installed-submenu = Installed: a "BeeZip" submenu
explorer-installed-modern-dev = Installed: Windows 11's menu, as a development package
explorer-installed-modern = Installed: Windows 11's menu
explorer-from-store = Provided by the Microsoft Store package
explorer-not-installed = Not installed
explorer-other-store = BeeZip from the Microsoft Store is also installed, so Explorer shows two BeeZip menus. Uninstall one of them.
explorer-other-installer = BeeZip from the installer or a portable copy also has a menu, so Explorer shows two BeeZip menus. Uninstall one of them, or remove its menu in its Settings.
explorer-install-question = Add BeeZip to Explorer's right-click menu?
explorer-install = Install
explorer-repair-question = Register BeeZip's Explorer menu again? This fixes a menu that has stopped working.
explorer-repair = Repair
explorer-remove-question = Remove BeeZip from Explorer's right-click menu? These settings stay, for when you install it again.
explorer-remove = Remove
explorer-cancel = Cancel
explorer-layout = Layout
explorer-layout-modern-hint = Windows 11's own menu always shows a submenu.
explorer-layout-hint = Off, each item is at the top of the menu.
explorer-layout-check = Show the items in a "BeeZip" submenu
explorer-items = Items
explorer-items-hint = Archive items show only for archives.
explorer-preview = Preview pane
explorer-preview-store-hint = Explorer's preview pane (Alt+P) lists what's inside an archive you select. The Microsoft Store package always has its preview, so with this off the pane says previews are turned off instead.
explorer-preview-hint = Explorer's preview pane (Alt+P) lists what's inside an archive you select, even where another app opens that type.
explorer-preview-check = Show archive contents in the preview pane
explorer-preview-skipped = { $count ->
    [one] { $types } keeps its preview from another app.
   *[other] { $types } keep their preview from another app.
}
menu-item-open = Open with BeeZip
menu-item-open-folder = Open as folder
menu-item-extract-here = Extract here
menu-item-extract-folder = Extract to "a\"
menu-item-extract-to = Extract to…
menu-item-test = Test archive
menu-item-close-folder = Close (on an open folder)
menu-item-add-zip = Add to "a.zip"
menu-item-add-bhive = Add to "a.bhive"
menu-item-add-7z = Add to "a.7z"
menu-item-add-tar-zst = Add to "a.tar.zst"
menu-item-compress-to = Compress to…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Opening this archive with its password needs { $need } GiB of memory, more than half of this computer's { $total } GiB. Other programs may slow down until it's done.
memory-question-ask = Use that much memory?
memory-use = Use it
memory-dont = Don't open it
update-store = The Microsoft Store keeps this copy of BeeZip up to date.
update-not-built = This build of BeeZip doesn't look for updates.
update-off = Looking for updates is off in Settings.
update-portable = A portable copy of BeeZip doesn't install updates: download the new version from the banner.
update-none = There's no update to install: check for updates first.
# { $error } is the updater's own message, in English.
update-download-failed = The update to { $version } couldn't be downloaded: { $error }
update-install-failed = The update to { $version } couldn't be installed: { $error }
