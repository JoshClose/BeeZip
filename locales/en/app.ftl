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

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } damaged entry ({ $what })
   *[other] { $count } damaged entries ({ $what })
}
error-already-exists = `{ $path }` already exists
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } unsafe entry was skipped
   *[other] { $count } unsafe entries were skipped
}; { $files ->
    [one] { $files } file extracted to { $dest }
   *[other] { $files } files extracted to { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = `{ $entry }` wasn't extracted: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. The archive has recovery data, which may mend it: { $command }
error-recovery-mends = { $error }. It is damaged in { $places ->
    [one] { $places } place
   *[other] { $places } places
} ({ $size }), and the recovery data can mend it: { $command }
error-recovery-mends-itself = { $error }. It is damaged in { $places ->
    [one] { $places } place
   *[other] { $places } places
} of the recovery data itself, and the recovery data can mend it: { $command }
error-recovery-too-much = { $error }. It is damaged in { $places ->
    [one] { $places } place
   *[other] { $places } places
} ({ $size }), and that's more than the recovery data mends (up to { $most } places, or { $run } in a row), so it can't mend it
error-recovery-too-much-itself = { $error }. It is damaged in { $places ->
    [one] { $places } place
   *[other] { $places } places
} of the recovery data itself, and that's more than the recovery data mends (up to { $most } places, or { $run } in a row), so it can't mend it
error-recovery-no-damage = { $error }. Its recovery data finds no damage in what it covers, so it can't mend this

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
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip from the Microsoft Store
opening-copy-in = BeeZip in { $folder }
opening-another-copy = Another copy of BeeZip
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

## Sizes, speeds and times (docs/M19.md §3.4). { $n } is already written your language's way.
## Use the unit symbols your language's Windows uses in Explorer (French: o, Ko, Mo).

size-b = { $n } B
size-kib = { $n } KiB
size-mib = { $n } MiB
size-gib = { $n } GiB
size-tib = { $n } TiB
size-pib = { $n } PiB
# A speed: "36.4 MiB/s".
rate = { $size }/s
# How long a job has left, roughly.
duration-seconds = { $s } s
duration-minutes = { $m } min
duration-hours = { $h } h { $m } min

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = Theme: { $theme }
# Beside the theme in use now.
palette-current = current

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Auto: UTF-8, else Windows' code page
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, US (437)
encoding-cp850 = DOS, Western Europe (850)
encoding-cp852 = DOS, Central Europe (852)
encoding-cp866 = DOS, Cyrillic (866)
encoding-cp932 = Japanese, Shift-JIS (932)
encoding-euc-jp = Japanese, EUC-JP
encoding-cp936 = Chinese Simplified, GBK (936)
encoding-gb18030 = Chinese Simplified, GB18030
encoding-cp950 = Chinese Traditional, Big5 (950)
encoding-cp949 = Korean (949)
encoding-cp874 = Thai (874)
encoding-cp1250 = Windows, Central Europe (1250)
encoding-cp1251 = Windows, Cyrillic (1251)
encoding-cp1252 = Windows, Western Europe (1252)
encoding-cp1253 = Windows, Greek (1253)
encoding-cp1254 = Windows, Turkish (1254)
encoding-cp1255 = Windows, Hebrew (1255)
encoding-cp1256 = Windows, Arabic (1256)
encoding-cp1257 = Windows, Baltic (1257)
encoding-cp1258 = Windows, Vietnamese (1258)
encoding-koi8-r = Cyrillic, KOI8-R
encoding-koi8-u = Cyrillic, KOI8-U
encoding-iso-8859-1 = Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = Cyrillic (ISO 8859-5)
encoding-iso-8859-7 = Greek (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = { $name } can't be read: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] { $count } job is running. Cancel it and quit?
   *[other] { $count } jobs are running. Cancel them and quit?
}
close-guard-close-question = { $count ->
    [one] { $count } job is running. Cancel it and close?
   *[other] { $count } jobs are running. Cancel them and close?
}
close-guard-quit = Cancel and quit
close-guard-close = Cancel and close
close-guard-keep-working = Keep working

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = Reading { $name }
job-adding = Adding { $name }
job-deleting = Deleting { $name }
job-exporting = Exporting { $name }
job-making = Making { $name }

## Buttons many dialogs share.

dialog-done = Done
dialog-cancel = Cancel
dialog-close = Close
dialog-browse = Browse…
dialog-dismiss = Dismiss

## A tab's name encoding.

encoding-as-settings = As in the settings
encoding-hint = For names an archive stores as bytes: zips without the UTF-8 flag, and tars. Choose another if the names look wrong.
encoding-title = Name encoding for { $name }
encoding-read-as = Read the names as

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Off
recovery-amount-suggested = { $amount } (suggested)
# { $run } is a size: "31.2 MiB".
recovery-mends = mends up to { $places ->
    [one] { $places } damaged place
   *[other] { $places } damaged places
}, or { $run } in a row
recovery-mends-each-part = mends up to { $places ->
    [one] { $places } damaged place
   *[other] { $places } damaged places
}, or { $run } in a row, in each of its { $parts } parts
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = The last edit isn't covered: { $size } written by a BeeZip without recovery data.
recovery-no-damage = No damage in what the recovery data covers.
recovery-damaged-own = Damaged in { $count ->
    [one] { $count } place
   *[other] { $count } places
} of the recovery data itself
recovery-damaged = Damaged in { $count ->
    [one] { $count } place
   *[other] { $count } places
} ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; the recovery data can mend it.
recovery-damage-too-much = { $where }: more than the recovery data mends (up to { $places ->
    [one] { $places } place
   *[other] { $places } places
}, or { $run } in a row).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
    [one] { $count } block
   *[other] { $count } blocks
} of the recovery data itself
repair-places = { $count ->
    [one] { $count } damaged place
   *[other] { $count } damaged places
} ({ $size })
repair-places-and-own = { $places } and { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = Mended { $name } in place: rebuilt { $rebuilt }
repair-mended-into = Mended { $name } into { $out }: rebuilt { $rebuilt }
repair-couldnt-mend = Couldn't mend { $name }
repair-unmendable-parts = { $count ->
    [one] { $count } part with more damage than its recovery data mends left as it was
   *[other] { $count } parts with more damage than its recovery data mends left as they were
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = Cut { $name } back to version { $version }; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = cut { $name } back to version { $version }; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = { $name } needed no repair: its recovery data finds no damage
repair-not-needed = { $name } needed no repair

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Password
slot-recovery-key = Recovery key
slot-public-key = Public key
slot-post-quantum-key = Post-quantum public key
slot-rsa-certificate = RSA certificate
slot-ec-p256 = EC certificate or This PC (P-256)
slot-ec-p384 = EC certificate (P-384)
slot-security-key = Security key or Windows Hello
way-windows-hello = Windows Hello
way-this-pc = This PC
way-security-key = Security key
way-ec-p256 = EC certificate (P-256)

recipient-empty = Paste a public key, or type a contact's name.
recipient-private-key = That's a private key: anyone who has it can open what it opens. Paste the public key (age1…) instead.
recipient-signing-key = That's a signing key (bzsig1…): it checks signatures, and archives can't be encrypted to it.
recipient-unknown = Not a public key (age1… or age1pq1…) or a contact's name.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (yours)

protection-only-here-this-pc = This PC opens it only on this computer. Add a password, a recovery key, a security key or someone's key too, so it can be opened elsewhere.
protection-only-here-hello = Windows Hello opens it only on this computer. Add a password, a recovery key, a security key or someone's key too, so it can be opened elsewhere.
protection-only-here-both = This PC and Windows Hello open it only on this computer. Add a password, a recovery key, a security key or someone's key too, so it can be opened elsewhere.
protection-others-could-forge = Anyone who can open this could also make an archive your password opens.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Resists quantum computers: every way in is post-quantum.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Doesn't resist quantum computers: { $names } uses classic keys.
   *[other] Doesn't resist quantum computers: { $names } use classic keys.
}

recovery-key-length = A recovery key has 48 digits; this has { $count }.
# { $digits } is the group as typed: "123456".
recovery-key-typo = Group { $group } ({ $digits }) has a typo.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = About { $bits } bits: very weak, guessed in moments.
strength-weak = About { $bits } bits: weak. Four random words or more are safer.
strength-good = About { $bits } bits: good.
strength-strong = About { $bits } bits: strong.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Checking Windows' Projected File System
folders-turning-on-projfs = Turning on Windows' Projected File System
folders-extracting-into = Extracting { $name } into a folder
folders-opening-as = Opening { $name } as a folder
folders-opening = Opening { $name }
folders-closing = Closing { $name }
folders-pick-title = Open as folder
folders-left-out-links = { $count ->
    [one] { $count } link
   *[other] { $count } links
}
folders-left-out-names = { $count ->
    [one] { $count } name Windows can't hold
   *[other] { $count } names Windows can't hold
}
folders-left-out-unsafe = { $count ->
    [one] { $count } unsafe path
   *[other] { $count } unsafe paths
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] { $list } isn't shown
   *[other] { $list } aren't shown
}
folders-open-already = It was open already, in { $path }
folders-opened-copy = A copy, extracted into { $path }; Close removes it
folders-opened-in = In { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = { $name } is open as a copy
folders-open-as-folder = { $name } is open as a folder
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] The file you added was
        [changed] The file you changed was
       *[both] The file you added or changed was
    }
   *[other] { $whose ->
        [added] { $count } files you added were
        [changed] { $count } files you changed were
       *[both] { $count } files you added or changed were
    }
}
# { $subject } is the phrase above.
folders-added-put = { $subject } put into { $archive }
folders-added-moved = { $subject } moved to { $folder }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = { $subject } moved to { $folder } instead of into { $archive }: { $why }
folders-added-deleted = { $subject } deleted
folders-closed = Closed { $name }
# { $line } is what became of the files, from the phrases above.
folders-closed-line = Closed { $name }. { $line }
folders-closed-unchanged = Closed { $name }, but the archive didn't change
folders-added-question = { $count ->
    [one] { $whose ->
        [added] This folder has { $count } file you added. Closing removes the folder.
        [changed] This folder has { $count } file you changed. Closing removes the folder.
       *[both] This folder has { $count } file you added or changed. Closing removes the folder.
    }
   *[other] { $whose ->
        [added] This folder has { $count } files you added. Closing removes the folder.
        [changed] This folder has { $count } files you changed. Closing removes the folder.
       *[both] This folder has { $count } files you added or changed. Closing removes the folder.
    }
}
folders-item-changed = { $name } (changed)
folders-item-gone = { $name } (gone)
folders-close-title = Close a folder
folders-none-open = No archive is open as a folder.
# { $where } is a folder, or a list of them.
folders-cleaned-named = { $name } was left open when BeeZip or Windows last stopped, and is closed now. The files you added or changed are in { $where }.
folders-cleaned-several = { $count } folders were left open when BeeZip or Windows last stopped, and are closed now. The files you added or changed are in { $where }.
folders-cleaned-one = A folder was left open when BeeZip or Windows last stopped, and is closed now. The files you added or changed are in { $where }.
folders-kept-title = Kept the files you added or changed

job-extracting = Extracting { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = Extracting { $what } from { $name }
job-extracting-items-from = { $count ->
    [one] Extracting { $count } item from { $name }
   *[other] Extracting { $count } items from { $name }
}
job-measuring = Measuring { $name }

## Dragging files out of an archive into Explorer.

drag-failed = Dragging out
drag-changed-since-signed = It changed after it was signed, so its files aren't dragged out: extract them from here if you still want them.
drag-too-big = That's { $size }, more than the { $cap } a drag takes: Explorer would stop responding until it was all extracted. Extract it from here instead.

## Unlocking an encrypted archive.

unlock-kept = BeeZip keeps this archive unlocked until you close its tab, and never saves what you type.

job-opening = Opening { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = Updating { $what } in { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = BeeZip signing key (ML-DSA-65 and Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = an algorithm BeeZip doesn't know
# Whom a signature is from, inside the lines below.
signer-you = { $name } (you)
signer-expired = { $name }, whose certificate has expired
signer-revoked = { $name }, whose certificate was revoked
signer-unknown = an unknown signer
signer-own-key = { $name } (your signing key)
signer-certificate = { $subject } (certificate)
signatures-changed = Changed after it was signed
signatures-unchecked = { $count ->
    [one] Signed, but the signature couldn't be checked
   *[other] Signed, but the signatures couldn't be checked
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = Signed by { $signers }
signatures-signed-by-unchecked = Signed by { $signers }; { $count } more couldn't be checked
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] Its signature is dropped too. BeeZip then offers to sign it again with your key { $keys }.
   *[other] Its { $count } signatures are dropped too. BeeZip then offers to sign it again with your key { $keys }.
}
signatures-dropped = { $count ->
    [one] Its signature is dropped too: only its signer can sign it again.
   *[other] Its { $count } signatures are dropped too: only its signers can sign it again.
}

keys-reading = Reading your keys
certificates-reading = Reading your certificates
certificate-expired-warning = its certificate has expired, which doesn't stop it opening the archive
certificate-untrusted-warning = the system doesn't trust its certificate, which doesn't stop it opening the archive

## Changing an archive.

edit-earlier-version = An earlier version is read-only.
edit-reading = Reading the archive…
delete-question-one = Delete { $name } from { $archive }?
delete-question = { $count ->
    [one] Delete { $count } item from { $archive }?
   *[other] Delete { $count } items from { $archive }?
}
rename-empty = A name can't be empty.
rename-separator = A name can't contain / or \.
rename-dots = A name can't be { $name }.

## The Open dialog's file types.

filter-archives = Archives
filter-all-files = All files

## The main window.

app-not-archive = { $name } isn't an archive
app-not-archive-pack = BeeZip can pack it into a new one: drop it on the window.
app-open-title = Open archive
app-opening = Opening
app-update-title = Update from a folder
app-recovery-data-title = Add recovery data
app-recovery-data-not-now = { $name } can't take recovery data now.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Only a .bhive has recovery data; { $name } is a { $format }.
app-still-reading = { $name } is still being read.
app-protection-title = Who can open this
app-protection-earlier = { $name } is an earlier version: change who can open the archive from its own tab.
app-protection-not-encrypted = { $name } isn't an encrypted .bhive: it has no ways in to change.
app-sign-title = Sign
app-sign-not-now = { $name } can't be signed now.
app-sign-only-bhive = Only a .bhive can be signed; { $name } is a { $format }.
app-drop-cant-edit = { $name } can't be edited: drop to pack the files into a new archive
app-drop-add = Drop to add to { $name }
app-drop-open = Drop an archive to open it, or files to pack them

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Open archive…
palette-open-as-folder = Open an archive as a folder…
palette-new = New archive…
palette-extract = Extract { $name }…
palette-test = Test { $name }
palette-open-folder = Open { $name } as a folder
palette-add-files = Add files to { $name }…
palette-add-folder = Add a folder to { $name }…
palette-update = Update { $name } from a folder…
palette-rename = Rename in { $name }
palette-delete = Delete selected from { $name }
palette-convert = Convert { $name }…
palette-info = Info on { $name }
palette-encoding = Name encoding for { $name }…
palette-protection = Who can open { $name }…
palette-sign = Sign { $name }…
palette-recovery-data = Add recovery data to { $name }…
palette-repair = Repair { $name }…
palette-close = Close { $name }
palette-bench = Benchmark the codecs…
palette-settings = Settings…
palette-about = About BeeZip

job-testing = Testing { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = Add files to { $name }
browser-pick-folder-title = Add a folder to { $name }
browser-test-damaged = { $name } is damaged
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Every entry still reads.
browser-test-ok = { $name } is OK
browser-test-checked = { $count ->
    [one] { $count } entry, { $size } checked.
   *[other] { $count } entries, { $size } checked.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Path
browser-up = Up one folder
browser-up-title = Up one folder (Backspace)
browser-listing-cancelled = Listing was cancelled.
browser-couldnt-open = Couldn't open { $name }
browser-list-again = List again
browser-open-left = Open what's left
browser-open-left-hint = The end of this archive is missing. BeeZip can still list and extract the files in what is there.
browser-opening = Opening { $name }…
browser-extract-title = Extract (Ctrl+E)
browser-extract-selected = { $count ->
    [one] Extract { $count } item
   *[other] Extract { $count } items
}
browser-extract-all = Extract all
browser-test-title = Test the archive's integrity
browser-test = Test
browser-open-folder = Open as folder
browser-open-folder-title = Open as folder: Explorer shows the archive's files, and any program can open them
browser-info = Archive info
browser-add-files = Add files…
browser-add-folder = Add folder…
browser-update = Update from folder…
browser-rename = Rename
browser-rename-title = Rename (F2)
browser-delete = Delete
browser-delete-title = Delete (Del)
browser-convert = Convert…
browser-convert-title = Convert to another format…
browser-sign = Sign…
browser-sign-title = Sign, or remove signatures…
browser-resize-tree = Resize the folder tree
browser-resize-preview = Resize the preview
browser-items = { $count ->
    [one] { $count } item
   *[other] { $count } items
}
browser-selected = { $count } selected
browser-version-of = Version { $version } of { $versions }, read-only
browser-version = Version { $version }, read-only
browser-cut-short = The last edit was cut short
browser-missing-volumes = Not every volume is here
browser-short-volumes = Not every volume is whole
browser-incomplete = Incomplete: showing what's left
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Can't be edited: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size } in { $packed }{ $encrypted ->
    [yes] , encrypted
   *[no] { "" }
}{ $solid ->
    [yes] , solid
   *[no] { "" }
}

job-listing = Listing { $name }
job-compacting = Compacting { $name }
job-repairing = Repairing { $name }
job-reading-versions = Reading { $name }'s versions

## An archive's info.

info-reading = Reading…
info-format = Format
info-version = Version
# After the version: "3 of 5, read-only".
info-read-only = , read-only
info-levels = Levels
info-entries = Entries
info-entries-value = { $entries }: { $files ->
    [one] { $files } file
   *[other] { $files } files
}, { $dirs ->
    [one] { $dirs } folder
   *[other] { $dirs } folders
}, { $links ->
    [one] { $links } link
   *[other] { $links } links
}
info-size = Size
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size } in { $packed } ({ $ratio })
info-methods = Methods
info-encryption = Encryption
# { $names } is yes when the names are encrypted too.
info-encryption-none = None
info-encryption-some = Some entries{ $names ->
    [yes] , names included
   *[no] { "" }
}
info-encryption-all = Every entry{ $names ->
    [yes] , names included
   *[no] { "" }
}
info-solid = Solid
info-solid-blocks = { $solid ->
    [yes] Yes
   *[no] No
} ({ $count ->
    [one] { $count } block
   *[other] { $count } blocks
})
info-yes = Yes
info-no = No
info-sfx = Self-extracting
info-volumes = Volumes
info-missing-volumes = Missing volumes
info-missing-volumes-hint = Files with any of their bytes in these can't be extracted. The rest can.
info-short-volumes = Volumes cut short
info-short-volumes-hint = Files with any of their bytes past the end of these can't be extracted. The rest can.
info-locked = Locked
info-locked-value = Yes, against changes
info-recovery-record = Recovery record
info-comment = Comment
info-note = Note

## A .bhive's versions, in its info.

versions-of = { $version } of { $versions }
versions-repair-question = Repair { $name }?
versions-repair-body = An edit of it was cut short. BeeZip cuts it back to version { $version }, the last complete one, as it was before that edit. What the edit wrote is lost.
versions-repair-body-size = An edit of it was cut short. BeeZip cuts it back to version { $version }, the last complete one, as it was before that edit. What the edit wrote ({ $size }) is lost.
versions-repair = Repair
versions-repair-button = Repair…
versions-cut-short = An edit of { $name } was cut short.
versions-cut-short-shown = BeeZip shows version { $version }, the last complete one. The { $size } the edit left after it can be cut off.
versions-cut-short-shown-earlier = BeeZip shows version { $version }, the last complete one. The { $size } the edit left after it can be cut off. Open the archive's own tab to repair it.
versions-title = Versions
versions-description = Each edit adds to the file and keeps the version before it, which can be opened read-only until the archive is compacted.
versions-written = Written
versions-signed = Signed
versions-open = Open
versions-current = (current)
versions-not-recorded = Not recorded
versions-shown-here = Shown here
versions-open-current = Open the current version
versions-open-version = Open version { $version }
versions-open-version-title = Open version { $version }, read-only, in a tab
versions-earlier-use = Earlier versions use
versions-compact = Compact…
compact-title = Compact { $name }?
compact-description = BeeZip writes it again without what only its earlier versions use. The versions it doesn't keep can't be opened afterwards.
compact-description-size = BeeZip writes it again without what only its earlier versions use ({ $size } if it keeps none). The versions it doesn't keep can't be opened afterwards.
compact = Compact
compact-keep = Earlier versions to keep
compact-keep-none = Only the current version stays.
compact-keep-some = { $count ->
    [one] The current version stays, with the one before it.
   *[other] The current version stays, with the { $count } before it.
}
compact-recovery-own = Keep its own: { $amount }
compact-recovery-none = None, as now
compact-recovery-off = Off: leave it out
compact-recovery-off-hint = The compacted archive has none.
compact-recovery-own-hint = One block for the whole compacted archive, at its amount.

## The tab strip.

tabs-label = Open archives
tabs-open = Open
tabs-open-title = Open an archive (Ctrl+O)
tabs-new = New archive
tabs-new-title = New archive (Ctrl+N)
tabs-commands = Commands
tabs-commands-title = All commands (Ctrl+K)

## The entry list's columns.

column-name = Name
column-size = Size
column-packed = Packed
column-modified = Modified
column-method = Method
column-crc = CRC
column-encrypted = Encrypted
column-name-sort = Sort by name
column-size-sort = Sort by size
column-packed-sort = Sort by packed
column-modified-sort = Sort by modified
column-method-sort = Sort by method
column-crc-sort = Sort by crc
column-encrypted-sort = Sort by encrypted
# { $share } is a percentage: "36%".
entries-packed-share = { $share } of its size
entries-loading = Loading

## The folder tree.

tree-label = Folders
tree-open = Open { $name }
tree-close = Close { $name }
tree-failed = Couldn't list this folder.

job-planning = Planning { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = As in the settings: { $value }

## The extract dialog.

extract-title = Extract { $name }
extract = Extract
extract-to-title = Extract to
extract-show-plan = Show plan
extract-changed-since-signed = { $name } changed after it was signed: what you extract may not be what the signer made.
extract-anyway = Extract it anyway
extract-destination = Destination
extract-smart = Into a folder named after the archive, if it holds more than one item
extract-all-entries = All entries
extract-selected-none = Selected entries (none selected)
extract-selected = Selected entries ({ $count })
extract-existing = Existing files
extract-overwrite-ask = Ask each time
extract-overwrite-always = Replace
extract-overwrite-newer = Replace if the archive's copy is newer
extract-overwrite-rename = Keep both (rename the new one)
extract-overwrite-never = Skip
extract-password-hint = Only for encrypted entries.
extract-strip = Strip folders
extract-strip-hint = Drop this many leading folders from every path.
extract-links = Create symbolic links that stay inside the destination
extract-plan-empty = Nothing would be extracted.
extract-plan = { $count ->
    [one] { $count } entry would be written:
   *[other] { $count } entries would be written:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (skipped: { $why })

job-converting = Converting { $name } to { $output }
job-creating = Creating { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = None
level-name-fast = Fast
level-name-balanced = Balanced
level-name-high = High
level-name-max = Max
level-note-none = No compression
level-note-fast = zstd 3: the quickest
level-note-balanced = zstd 6: quick and small
level-note-high = LZMA2: smaller, much slower
level-note-max = LZMA2: the smallest, the slowest
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } is fastest, { $max } smallest
# { $value } is a level, or a level's name.
create-default = Default { $value }.
create-default-configured = Default { $value }, from the settings.
create-recovery-hint = Lets Repair rebuild damaged parts of the archive byte for byte.
create-recovery-hint-off = Lets Repair rebuild damaged parts of the archive byte for byte. Default off.
create-recovery-hint-configured = Lets Repair rebuild damaged parts of the archive byte for byte. Default { $amount }, from the settings.
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (version { $version })
convert-keep-ways = Keep who can open it
convert-keep-ways-count = { $count ->
    [one] Keep who can open it: its { $count } way in
   *[other] Keep who can open it: its { $count } ways in
}
create-no-inputs = Add files or folders to pack.
create-no-output = Choose where to save it.
convert-drops-encryption-password = { $name } is encrypted: give the new archive a password, or write its entries without one.
convert-drops-encryption-way = { $name } is encrypted: give the new archive a way in, or write its entries without one.
convert-drops-encryption-format = { $name } is encrypted and { $format } can't be: write its entries without a password, or choose another format.
create-weaker-zip = Zip's encryption leaves names, sizes and dates readable, and its passwords are quick to guess at. A .bhive hides everything and makes each guess slow.
create-weaker-7z = 7z's encryption doesn't notice changed bytes, and its passwords are quicker to guess at. A .bhive hides everything and makes each guess slow.
create-use-bhive = Use .bhive
inputs-add-files-title = Add files
inputs-add-folders-title = Add folders
inputs-label = Files and folders
inputs-list = Inputs
inputs-empty = Add files or folders, or drop them here.
inputs-remove = Remove { $name }
convert-title = Convert { $name }
convert = Convert
create = Create
create-instead = The files go into a new archive instead.
convert-source = Source
create-save-as = Save as
create-level = Level
create-solid = Compress files together: smaller, but slower to read one file
create-threads-hint = Empty uses the config's setting; 0 is one per core.
create-password-hint = Leave empty for no encryption.
create-zipcrypto = ZipCrypto (weak, for old tools)
create-encrypt-names = Encrypt file names too
convert-who-can-open = Who can open it
convert-keeps-ways-hint = The new archive opens as { $name } does. Who can open this changes that afterwards.
convert-new-ways = New ways in, chosen below
convert-decrypt = Write { $name }'s encrypted entries without a password
convert-or-password = Or give the new archive a password above.
convert-or-way = Or give the new archive a way in above.
convert-cant-encrypt = { $format } can't be encrypted.
create-volumes = Split into volumes
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = A size such as 100m, 4g or 700MB. Empty for one file.
create-volumes-none = None
create-exclude = Leave out
create-exclude-hint = One pattern per line, such as *.tmp or node_modules.

job-adding-to = Adding to { $name }
job-checking = Checking { $name }
job-updating = Updating { $name }

## Adding files to an archive.

edit-overwrite-ask = Ask each time
edit-overwrite-always = Replace the archive's entry
edit-overwrite-newer = Replace it if the file is newer
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = Keep both, adding the new one as “name (1)”
edit-overwrite-never = Skip the file
add-no-inputs = Add files or folders to put in it.
add-password-names = Type the archive's password: its names are encrypted.
add-password-new = Type a password for the new files, or don't encrypt them.
add-names-encrypted-hint = The archive's names are encrypted, so new files take its password.
add-unencrypted-hint = The new files go in unencrypted, beside encrypted ones.
add-encrypt = Encrypt the new files
add-title = Add to { $name }
add = Add
add-into = Into the folder
add-into-hint = A folder inside the archive; empty for the top. It's made if it isn't there.
add-into-top = The top of the archive
add-already-there = Already there
add-already-there-hint = When the archive has an entry with a file's path.
add-method-hint = For the new files.
add-level-whole = The whole archive is compressed again at this level.
add-level-own = The archive's own level, { $level }.
add-protection = Protection
add-protection-hint = The new files are encrypted like the rest, and the same ways in open them. To change who can open it, use Who can open this.
add-drops-signatures = { $count ->
    [one] Adding changes what's in it, so its signature is dropped. Sign it again here.
   *[other] Adding changes what's in it, so its { $count } signatures are dropped. Sign it again here.
}
add-sign-hint = Sign the archive once the files are in.

## Updating an archive from a folder.

update-title = Update { $name } from a folder
update-no-folder = Choose the folder to update it from.
update-nothing = Nothing to update: the archive matches the folder.
update-new = New
update-changed = Changed
update-unchanged = Unchanged
update-gone = Gone
update-description = New files go in and changed ones are replaced. The rest of the archive isn't touched.
update = Update
update-folder = Folder
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Its files are in the archive under { $path }/, as Add folder stores them.
update-folder-placeholder = The folder on disk
update-into-hint = The folder inside the archive it was added to; empty for the top.
update-changes = Changes
update-remove = Take out files that are gone
update-content = Compare contents (slower)
update-content-hint = A file whose bytes differ is changed.
update-time-hint = A file whose size or modified time differs is changed.
update-protection-hint = The new files are encrypted like the rest, and the same ways in open them.
update-drops-signatures = { $count ->
    [one] Updating changes what's in it, so its signature is dropped. Sign it again here.
   *[other] Updating changes what's in it, so its { $count } signatures are dropped. Sign it again here.
}
update-sign-hint = Sign the archive once it's updated.
update-plan = What would change
update-checking = Checking { $name }…
update-more = { $count ->
    [one] { $count } more change
   *[other] { $count } more changes
}

job-deleting-from = Deleting from { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = Renaming { $what } in { $name }

sign-again-deleting = Deleting dropped its signatures. Sign it again?
sign-again-renaming = Renaming dropped its signatures. Sign it again?
delete-cant-undo = This can't be undone.
rename-question = Rename { $from } to { $to }?
rename-new-name = New name for { $name }

## A file opened from an archive and changed in its app.

changed-title = { $name } was changed
changed-question = Update it in { $name }?

## A program opened from an archive.

run-title = Run { $name } from { $archive }?
run-description = Programs from archives can harm your computer. Windows checks it first, as it does a download.
run = Run

folders-list = Open folders
folders-heading = Open as folders
folders-copy-of = A copy of { $archive }
folders-open-name = Open { $name }
folders-open-in-explorer = Open { $path } in Explorer
folders-open = Open
folders-close-name = Close { $name }
folders-close-hint = Close: the folder goes
folders-closing-busy = Closing…
folders-offer-title = Open { $name } as a folder
folders-offer-description = Windows can show archives as folders with its Projected File System, an optional feature. Turn it on? (Windows asks for permission.)
folders-extract-instead = Extract instead
folders-turn-on = Turn on
folders-offer-note = Extract instead puts a copy of the archive in the folder: it takes the disk space, and Close removes it.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Windows needs to restart first
folders-no-projfs-restart = Its Projected File System is turned on, and shows archives as folders once Windows restarts. BeeZip can extract a copy of { $name } into the folder instead.
folders-no-projfs-declined-title = The Projected File System wasn't turned on
folders-no-projfs-declined = Windows didn't get permission to turn it on. BeeZip can extract a copy of { $name } into the folder instead.
folders-no-projfs-unsupported-title = This Windows can't show archives as folders
folders-no-projfs-unsupported = Its Projected File System isn't available here. BeeZip can extract a copy of { $name } into the folder instead.
folders-no-projfs-failed-title = Couldn't use the Projected File System
folders-no-projfs-failed = BeeZip can extract a copy of { $name } into the folder instead.
folders-copy-note = The copy takes the disk space, and Close removes it.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = the archive
folders-move-title = Move the files from { $name } to
folders-close-question = Close { $name }?
folders-keep = Keep
folders-put = Put in archive
folders-move = Move…
folders-your-files = Your files
folders-more = and { $count } more
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] Keep puts it in “{ $folder }”, beside the folder. Move… puts it in a folder you choose.
   *[other] Keep puts them in “{ $folder }”, beside the folder. Move… puts them in a folder you choose.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] Put in archive puts it into { $archive }, and takes what's gone from the folder out of it.
       *[other] Put in archive puts them into { $archive }, and takes what's gone from the folder out of it.
    }
   *[no] { $count ->
        [one] Put in archive puts it into { $archive }.
       *[other] Put in archive puts them into { $archive }.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Leave empty for no password.
password-hide = Hide password
password-show = Show password
password-suggest = Suggest one
password-suggest-hint = Six random words: about 77 bits
password-cost = Guessing cost
password-cost-standard = Standard: about 0.3 s to open, needs 1 GiB of memory
password-cost-strong = Strong: about 1 s to open, needs 2 GiB of memory
filter-certificates = Certificates
filter-certificates-with-keys = Certificates with keys
recipients-pick-title = Encrypt to certificates
recipients-label = People and keys
recipients-hint = Encrypt to someone's public key or certificate: they open it with their private key.
recipients-chips = Encrypted to
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… or age1pq1…, or a contact's name
recipients-input = Public key or contact
recipients-add-contact = Add a contact
recipients-add-contact-option = Add a contact…
recipients-add-certificate = Add a certificate
recipients-add-certificate-option = Add a certificate…
certificate-file = Certificate file…
protection-recovery-key = Make a recovery key: 48 digits that open it when everything else fails, shown once
protection-this-pc = Let this PC open it, with a key in its TPM that never leaves it
protection-pin = PIN for This PC
protection-pin-placeholder = A PIN (optional)
protection-pin-hint = The TPM guards a PIN against guessing. Without one, anyone signed in to this PC as you can open it.
protection-security-key = Let a security key open it: Windows asks for a touch
protection-windows-hello = Let Windows Hello open it: your face, a fingerprint or its PIN, on this PC only
sign-with-pick-title = Sign with a certificate file
sign-with = Sign with
sign-with-hint = A signature shows who made it, and that nothing in it has changed since.
sign-with-chips = Signed with
sign-with-none = No signing keys: make one in Settings
sign-with-dont = Don't sign
sign-with-add = Add a signer…

job-reading-who-can-open = Reading who can open { $name }
job-removing-way = Removing a way into { $name }
job-adding-ways = Adding ways into { $name }
job-new-key = Making a new key for { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Make a new key
new-key-description = Every file is sealed again under a new key and every way in is rebuilt, so anyone who kept the old key can't open later versions.
new-key-recipients = Rebuild these people's ways in? The archive says who they are, but anyone who held its key could have changed that: check each key or certificate.
new-key-recipients-list = Recipients
new-key-recipient-own = { $way }, your key { $name }
new-key-recipient-contact = { $way }, your contact { $name }
new-key-certificate = Only the certificate's subject is known here, as the archive says it: check with its owner before you rebuild it.
new-key-password-hint = { $count ->
    [one] Type its password again, or a new one: the old one can't be read back. Leave it empty to remove the password.
   *[other] Type its password again, or a new one: the old one can't be read back. It has { $count } passwords; the new key has one. Leave it empty to remove the password.
}
new-key-recovery-key = The recovery key is replaced by a new one, shown once: the old one stops working.
new-key-security-key = Each security key needs a touch.
new-key-windows-hello = Windows Hello asks for your face, a fingerprint or its PIN.
new-key-this-pc = This PC may ask for its PIN.
new-key-keep-portable = Keep at least one way in that works on another machine.
who-remove-question = Remove { $way } from { $name }?
who-remove-body = It won't open the archive any more. Someone who opened it before could have kept its key: a new key shuts them out of later versions.
remove = Remove
who-title = Who can open { $name }
who-new-key-hint = Seal everything under a new key
who-new-key = New key…
who-add-to-archive = Add to the archive
who-add-way = Add a way in…
who-reading = Reading…
who-ways = Ways in
who-your-key = (your key { $name })
who-contact = (contact { $name })
who-this-pc-only = Only on this PC.
who-post-quantum = Post-quantum.
who-classic = Classic: a quantum computer could open it.
who-last-stays = The last way in that works on another machine stays
who-resists-quantum = Resists quantum computers: every way in is post-quantum.
who-doesnt-resist-quantum = Doesn't resist quantum computers: some ways in use classic keys.
who-removing-note = Removing a way in isn't taking it back: someone who opened the archive before could have kept its key. A new key shuts them out of later versions.
who-add-password = Add a password
who-add-password-hint = Leave empty to add no password.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Use a security key or Windows Hello
unlock-use-this-pc = Use This PC or your certificate
unlock-use-certificate = Use your certificate
unlock-use-key = Use your key
unlock-use-password = Use the password
unlock-use-recovery-key = Use the recovery key
unlock-note-security-key = Windows asks for a touch, a PIN or your face.
unlock-note-pin = Windows may ask for a PIN.
unlock-with-this-pc = Unlock with This PC
unlock-pin-warning = Windows blocks the TPM for a few hours after several wrong PINs. If you're not sure, open it another way.
unlock = Unlock
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: the archive is encrypted.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = That didn't open it: { $reason }
unlock-failed = That didn't open it. Try again, or another way in.
unlock-recovery-key-hint = 48 digits, in 8 groups of 6.
unlock-here = On this machine
unlock-elsewhere = Other ways in
unlock-not-here = { $way }: not on this machine
unlock-this-job = BeeZip uses what you type for this job only, and never saves it.

job-signing = Signing { $name }
job-removing-signatures = Removing signatures from { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = BeeZip recovery key for { $name }
recovery-key-sheet-opens = It opens { $path } when every other way in fails.
recovery-key-sheet-keep-away = Anyone who has it can open the archive: keep it somewhere safe, away from the archive.
recovery-key-sheet-keep = Anyone who has it can open the archive: keep it somewhere safe.
recovery-key-copied = Copied. Paste it somewhere safe before you copy anything else.
recovery-key-no-clipboard = Couldn't reach the clipboard. Select the key and copy it.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } recovery key.txt
recovery-key-saved = Saved to { $path }. Keep the file somewhere other than beside the archive.
recovery-key-saving = Saving the recovery key
recovery-key-printed = Sent to the printer. Keep the page somewhere safe.
recovery-key-title = Your recovery key
recovery-key-description = It opens { $name } when every other way in fails. BeeZip shows it this once and doesn't keep it.
recovery-key-copy = Copy
recovery-key-save = Save…
recovery-key-print = Print…
recovery-key-keep-hint = Anyone who has it can open the archive. Keep it away from the archive: on paper, or in a password manager.
recovery-key-noted = I've written it down

## Signing a .bhive.

sign-title = Sign { $name }
sign-description = A signature shows who made what's in it, and that nothing has changed since. Changing who can open it keeps signatures; changing its files drops them.
sign = Sign
sign-its-signatures = Its signatures
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = Remove { $signer }'s signature ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Your keys that already signed it: { $names }.

job-adding-contact = Adding { $name } to your contacts

## A .bhive's signatures.

signature-status-valid = Valid
signature-status-changed = Doesn't match: the archive changed after it was signed
signature-status-unknown-algorithm = Couldn't be checked: an algorithm BeeZip doesn't know
signature-status-not-checked = Couldn't be checked
contact-added = { $name } is a contact
contact-added-body = Their signatures show their name from now on.
contact-adding = Adding the contact
contact-name = Contact's name
contact-name-placeholder = Their name
contact-add = Add to contacts
signature-check-certificate = The system doesn't trust this certificate. Check its fingerprint, { $fingerprint }, with the signer, by phone or in person, before you add them.
signature-check-fingerprint = Check the fingerprint with the signer, by phone or in person, before you add them.
signatures-title = Signatures on { $name }
signature-signed-by = Signed by
signature-certificate-for = Certificate for
signature-as-certificate-says = { $subject }, as the certificate says
signature-status = Status
signature-known = Known
signature-not-known = No: not your key, a contact's, or a certificate the system trusts
signature-fingerprint = Fingerprint
signature-certificate-fingerprint = Certificate's fingerprint
signature-issued-by = Issued by
signature-algorithm = Algorithm
signature-algorithm-post-quantum = { $name }, post-quantum
signature-signed-at = Signed at
signature-claimed = { $time }, as the signer claims: not proved
signature-note = Note
# { $note } comes from the engine, in English.
signature-cant-add = It can't be added to your contacts: { $note }.
signature-untrusted = The system doesn't trust this certificate. Check the fingerprint with the signer before you trust what they signed.
signature = Signature
signature-line-certificate-for = certificate for { $subject }
signature-details = Details…

job-adding-recovery-data = Adding recovery data to { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = { $name } looks damaged. Its recovery data may mend it.
damage-looks-because = { $name } looks damaged: { $message }. Its recovery data may mend it.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = What it can't mend is lost: { $message }.
damage-reads-in-full = Every entry still reads in full.
damage-uncovered = { $name } is damaged where its recovery data doesn't cover it.
damage-uncovered-because = { $name } is damaged where its recovery data doesn't cover it: { $message }.
damage = Damage
repair-button = Repair…
damage-has-recovery-data = It has recovery data, which may mend it.
recovery-remove-question = Remove the recovery data from { $name }?
recovery-remove-body = BeeZip writes the archive again without it, as compacting does. Repair can't mend damage to it afterwards.
recovery-none = None
recovery-add-button = Add recovery data…
recovery-remove-hint = Write the archive again without its recovery data
recovery-remove-button = Remove…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = It { $mends }; { $before } → { $after }.
recovery-added = Added recovery data to { $name }
recovery-add-title = Add recovery data to { $name }
recovery-add-description = Recovery data lets Repair rebuild damaged parts of the archive byte for byte. It's added at the end of the file, so it needs no password, keeps the signatures and adds no version.
recovery-adding = Adding…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = It has recovery data now: { $line }. What you add covers the whole archive; what it has stays until the archive is compacted.
recovery-amount = Amount
recovery-amount-hint = A share of the archive's size. More mends more damage, and adds as much to the file.

## Repairing a damaged .bhive.

repair-no-file = Choose the file to write.
repair-same-file = Choose another file, or mend it in place.
repair-lost = { $count ->
    [one] { $count } part had more damage than the recovery data mends, and was left as it was: the files with bytes there can't be read.
   *[other] { $count } parts had more damage than the recovery data mends, and were left as they were: the files with bytes there can't be read.
}
repair-cut-short = An edit of it had been cut short: the mended archive is cut back to version { $version }, the last complete one ({ $before } → { $after }).
repair-nothing-mended = Nothing in { $name } could be mended.
repair-nothing-needed = Nothing in { $name } needed mending.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Rebuilt { $rebuilt }, byte for byte.
repair-mended-where-it-is = { $name } is mended where it is.
repair-title = Repair { $name }
repair-showing = Showing the mended archive
repair-open-it = Open it
repair-mended-archive-label = The mended archive:
repair-description = BeeZip checks the archive against its recovery data and rebuilds what's damaged, byte for byte.
repair-repairing = Repairing…
repair = Repair
repair-mended-archive = Mended archive
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Beside it, as { $name }
repair-to-file = To another file
repair-the-mended-archive = The mended archive
repair-in-place = Over { $name }, in place
repair-failing-disk = On a failing disk, a new file elsewhere is safer.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = Cancelled. Files it had started writing were removed.
job-cancelled = Cancelled.
# A line in a job's copied log.
job-log-warning = Warning: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] Would change { $count } entry in { $name }
   *[other] Would change { $count } entries in { $name }
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] added { $count } file
   *[other] added { $count } files
}
edit-replaced = { $count ->
    [one] replaced { $count } entry
   *[other] replaced { $count } entries
}
edit-removed = { $count ->
    [one] removed { $count } entry
   *[other] removed { $count } entries
}
edit-renamed = { $count ->
    [one] renamed { $count } entry
   *[other] renamed { $count } entries
}
# The last part was added files.
edit-done-to = { $parts } to { $name }
# The last part was replaced or renamed entries.
edit-done-in = { $parts } in { $name }
# The last part was removed entries.
edit-done-from = { $parts } from { $name }
edit-nothing = Nothing changed in { $name }
edit-unchanged = { $count ->
    [one] { $count } file unchanged
   *[other] { $count } files unchanged
}
edit-in-place = saved in place
edit-copied = { $count ->
    [one] { $count } entry copied as it was
   *[other] { $count } entries copied as they were
}
edit-recompressed = { $count ->
    [one] { $count } entry recompressed
   *[other] { $count } entries recompressed
}
edit-skipped = { $count ->
    [one] { $count } file skipped
   *[other] { $count } files skipped
}
edit-unencrypted = { $count ->
    [one] { $count } new file not encrypted
   *[other] { $count } new files not encrypted
}
summary-volumes = { $count ->
    [one] { $count } volume
   *[other] { $count } volumes
}
summary-extract-would = { $count ->
    [one] Would extract { $count } entry to { $dest }
   *[other] Would extract { $count } entries to { $dest }
}
summary-skipped = { $count } skipped
summary-renamed = { $count } renamed
summary-extracted = { $count ->
    [one] Extracted { $count } file, { $size }, to { $dest }
   *[other] Extracted { $count } files, { $size }, to { $dest }
}
summary-create-would = { $count ->
    [one] Would add { $count } entry
   *[other] Would add { $count } entries
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] Wrote { $what }: { $count } file, { $before } packed to { $after } ({ $ratio })
   *[other] Wrote { $what }: { $count } files, { $before } packed to { $after } ({ $ratio })
}
summary-tested = { $count ->
    [one] The { $count } entry is OK ({ $size } read)
   *[other] All { $count } entries are OK ({ $size } read)
}
summary-versions = { $count ->
    [one] { $count } version
   *[other] { $count } versions
}
summary-versions-cut-short = { $count ->
    [one] { $count } version; the last edit was cut short
   *[other] { $count } versions; the last edit was cut short
}
summary-compacted = { $count ->
    [one] Compacted { $name }, keeping { $count } version
   *[other] Compacted { $name }, keeping { $count } versions
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Added recovery data to { $name }: it { $mends }
summary-convert-would = { $count ->
    [one] Would write { $count } entry
   *[other] Would write { $count } entries
}
summary-converted = { $count ->
    [one] Wrote { $what }: { $count } file, { $before } to { $after }
   *[other] Wrote { $what }: { $count } files, { $before } to { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; { $count } entry it can't hold left out
   *[other] { $text }; { $count } entries it can't hold left out
}
summary-opened = Opened { $path }
summary-wrote = Wrote { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } way in, every one post-quantum
       *[other] { $count } ways in, every one post-quantum
    }
    [some] { $count ->
        [one] { $count } way in, some of them classic
       *[other] { $count } ways in, some of them classic
    }
   *[none] { $count ->
        [one] { $count } way in
       *[other] { $count } ways in
    }
}
summary-signatures = { $count ->
    [0] No signatures now
    [one] { $count } signature now
   *[other] { $count } signatures now
}
summary-folders = { $count ->
    [one] { $count } folder open
   *[other] { $count } folders open
}
summary-projfs-on = Windows' Projected File System: on
summary-projfs-off = Windows' Projected File System: off
summary-projfs-restart_needed = Windows' Projected File System: on once Windows restarts
summary-projfs-unsupported = Windows' Projected File System: not available here
summary-enabled-on = Turned on Windows' Projected File System
summary-enabled-restart_needed = Turned on Windows' Projected File System: it works once Windows restarts
summary-enabled-declined = Windows' Projected File System wasn't turned on: Windows didn't get permission
summary-key-made = Made { $name } ({ $fingerprint })
summary-key-added = Added { $name } ({ $fingerprint })
summary-key-deleted = Deleted { $name }
summary-key-exported = Exported the key
summary-keys = { $count ->
    [one] { $count } key
   *[other] { $count } keys
}
summary-certificates = { $count ->
    [one] { $count } certificate
   *[other] { $count } certificates
}
job-no-clipboard = Couldn't reach the clipboard
job-no-clipboard-body = Select the job's text and copy it instead.
job-copy-hint = Copy the job's title, result and log
job-copied = Copied
job-progress-bytes = { $done } of { $total }
job-progress-entries = { $count ->
    [one] { $done } of { $count } entry
   *[other] { $done } of { $count } entries
}
job-progress-entries-done = { $count ->
    [one] { $count } entry
   *[other] { $count } entries
}
job-not-done = Not done
job-hide-log = Hide log
job-log = Log ({ $count })
job-show-report = Show report
job-log-label = { $title }: log
job-log-more = { $count ->
    [one] { $count } more line: Copy takes the whole log.
   *[other] { $count } more lines: Copy takes the whole log.
}
jobs-none = No jobs
jobs-finished = { $count ->
    [one] { $count } finished job
   *[other] { $count } finished jobs
}
jobs-running = { $count ->
    [one] { $count } job running
   *[other] { $count } jobs running
}
jobs = Jobs
jobs-resize = Resize the jobs
jobs-clear = Clear finished
jobs-hide = Hide
jobs-show = Show
jobs-list = Jobs list

## The report of an extraction that met unsafe entries.

report-title = Entries that weren't extracted as stored
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Skipped ({ $count })
report-renamed = Renamed ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = became
report-empty = The report is empty.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Nothing was written. What it can't mend is lost; extracting still takes out every file the damage doesn't reach.
job-window-not-extracted = Not extracted: it changed after it was signed.
job-window-changed-title = { $name } changed after it was signed
job-window-dont-extract = Don't extract
job-window-extract-anyway = Extract it anyway
job-window-changed-warning = What you extract may not be what the signer made.
job-window-already-there = { $name } is already there
job-window-skip = Skip
job-window-keep-both = Keep both
job-window-replace = Replace
job-window-add-to-it = Add to it
job-window-add-to-it-hint = “Add to it” adds the files to it, asking about any it already has.
job-window-keep-both-hint = “Keep both” writes { $name } beside it.
# How long a job has left: "2 min left".
job-time-left = { $time } left
job-window-open-folder = Open folder
job-window-skipped = Skipped: the archive was left as it was.
job-window-done = Done
job-window-cancelled = Cancelled
job-window-failed = { $title } failed
job-window-some-failed = Done, with { $failed } of { $count } failed
# Which step runs: "2 of 3".
job-window-position = { $position } of { $count }
job-window-results = Results

## Password and overwrite prompts.

password-needed = Password needed
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: “{ $name }” is encrypted.
password-this-job = BeeZip uses it for this job only, and never saves it.
overwrite-Replace = Replace
overwrite-ReplaceAll = Replace all
overwrite-Skip = Skip
overwrite-SkipAll = Skip all
overwrite-Rename = Keep both
overwrite-already-in = { $name } is already in { $archive }
overwrite-exists = A file with this name exists
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = “Replace” puts the new file in its place; “Keep both” adds it under a new name, such as “name (1).txt”.
overwrite-extracting-hint = “Keep both” extracts it under a new name, such as “name (1).txt”.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = all
bench-cell-all-threads = { $cell }, all threads
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } thread
   *[other] { $cell }, { $count } threads
}
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } s
bench-speed-across = Speed shown
bench-compression-speed = Compression speed
bench-decompression-speed = Decompression speed
bench-codecs = Codecs
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 thread · ■ some threads · ◆ all threads
bench-empty = Each cell shows here as it finishes.
bench-axis-compression = Compression speed, MB/s (log scale)
bench-axis-decompression = Decompression speed, MB/s (log scale)
bench-axis-size = Size after compression (smaller is higher)
bench-tip-size = { $percent } of the size ({ $size })
bench-tip-compressing = Compressing: { $speed }, { $memory } of memory
bench-tip-decompressing = Decompressing: { $speed }, { $memory } of memory
bench-results = Benchmark results
bench-codec = Codec
bench-compressing = Compressing
bench-decompressing = Decompressing
bench-memory-compressing = Memory compressing
bench-memory-decompressing = Memory decompressing
bench-time = Time
# { $error } comes from the engine, in English.
bench-cell-failed = Failed: { $error }
bench-grid-default = The common codecs and levels (about 10 seconds)
bench-grid-full = Every codec at every level (a few minutes)
bench-grid-threads = zstd and xz on 1, 4 and all threads (64 MiB, about a minute)
bench = Benchmark
bench-pick-title = Benchmark on a file
bench-description = Each codec compresses and decompresses a sample in memory. Nothing is written.
bench-sample = Sample
bench-sample-own = BeeZip's own: 8 MiB of text, JSON, code, binary tables and random bytes
bench-sample-file = A file, read as 16 slices across it
bench-file = File
bench-cells-label = Cells
bench-cancelled = { $cells ->
    [one] Cancelled after { $cells } cell, { $secs } s.
   *[other] Cancelled after { $cells } cells, { $secs } s.
}
bench-done = { $cells ->
    [one] { $cells } cell in { $secs } s, on { $cpus } logical CPUs.
   *[other] { $cells } cells in { $secs } s, on { $cpus } logical CPUs.
}
bench-failed = { $count } failed.
bench-cell-of = Cell { $cell } of { $count }: { $current }
bench-preparing = Preparing the sample…

## About BeeZip, and the update banner.

about-notices-failed = The notices couldn't be loaded. THIRD_PARTY_NOTICES.md is next to BeeZip.exe.
about-loading = Loading…
about-checking = Checking…
about-up-to-date = BeeZip { $version } is the newest version.
about-available-download = BeeZip { $version } is available: the banner below the tabs downloads it.
about-available-install = BeeZip { $version } is available: the banner below the tabs installs it.
about-store = The Microsoft Store keeps this copy of BeeZip up to date.
about-check = Check for updates
about-update-check = Update check
about-title = About BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, { $profile } build.
about-version-commit = BeeZip { $version }, { $platform }, { $profile } build, commit { $commit }.
about-license = Licensed under MIT or Apache-2.0, at your choice.
about-formats = Formats
about-read = Read
about-encrypt = Encrypt
about-codecs = Codecs: { $codecs }. Every format can be split into volumes (“a.zip.001”…), and a split archive opens from any of its parts.
about-notices = Third-party notices
update-downloading-share = Downloading… { $share }
update-downloading = Downloading…
update-waiting = { $count ->
    [one] Waiting for a job to finish…
   *[other] Waiting for { $count } jobs to finish…
}
update-installing = Installing; BeeZip restarts…
update-available = BeeZip { $version } is available.
update-whats-new = What's new
update-download = Download
update-when-jobs-finish = Update when the jobs finish
update-and-restart = Update and restart

## Copy as CLI.

cli-no-clipboard = Couldn't reach the clipboard. Select the line above and copy it.
cli-copy-hint = Copy the beezip command that does the same
cli-copy = Copy as CLI
cli-password-left-out = The password is left out; the command asks for it.

## The preview pane.

preview-too-big = This image is over 16 MiB, too large to preview. Extract it to open it.
preview-cancelled = The preview was cancelled.
preview-first-64k = Showing the first 64 KiB.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Some bytes weren't UTF-8 and show as �.
preview-load-more = Load more
preview-sha256-no-clipboard = Select the SHA-256 and copy it instead.
preview-copy-sha256 = Copy the SHA-256
preview-copy-sha256-hint = Copy the file's SHA-256
preview-select = Select a file to preview it.
preview-solid = This archive is solid: previewing a file decodes everything stored before it in its block, which can take a while.
preview-files = Preview files

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Commands
palette-placeholder = Type a command or action…
palette-no-match = No command matches.
# The list of what matches what was typed, for screen readers.
palette-matches = Suggestions
form-no-arguments = This command takes no arguments.
form-choose = Choose…
form-default = Default
form-one-per-line = One per line

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (double-click for the default width)
splitter-hint-height = { $label } (double-click for the default height)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Opens archives, post-quantum (age1pq1…)
key-kind-classic = Opens archives, classic (age1…), for older age tools
key-kind-signing = Signs archives (bzsig1…)
key-kind-short-post-quantum = Opens archives, post-quantum
key-kind-short-classic = Opens archives, classic
key-kind-short-signing = Signs archives
key-kind-short-certificate = Certificate
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, issued by { $issuer }
contact-certificate-self = { $who }, self-signed
contact-certificate-until = { $text }, until { $day }
contact-certificate-expired = { $text }, expired { $day }
keys-sealed-windows = Private keys are kept sealed by Windows for your account, and never leave this PC unless you back them up.
keys-sealed-macos = Private keys are kept in your login Keychain, and never leave this Mac unless you back them up.
keys-sealed-other = Private keys are kept in files only you can read, as age and ssh keep theirs.
keys-no-clipboard-body = Click the window and try again.
keys-backup-title = Back up { $name }
keys-backup-description = Anyone who has this can open what the key opens, or sign as you. Keep it offline, somewhere safe.
keys-private-copied = The private key copied
keys-certificate-copied = { $name }'s certificate copied
keys-public-copied = { $name }'s public key copied
keys-show-private-question = Show { $name }'s private key?
keys-show-private-body = { $signing ->
    [yes] Anyone who has it can open what it opens, or sign as you.
   *[no] Anyone who has it can open what it opens.
}
keys-show-it = Show it
keys-delete-own-signing = You won't be able to sign as this key again.
keys-delete-own = Archives only this key opens can't be opened any more.
keys-delete-contact = Archives you make won't offer it.
keys-delete-question = Delete { $name }?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, added { $date }
# { $reason } comes from the system, in English.
keys-refused = Knows their signatures; archives can't be encrypted to it: { $reason }
keys-copy-certificate = Copy { $name }'s certificate
keys-copy-public = Copy { $name }'s public key
keys-copy-certificate-hint = Copy the certificate (PEM)
keys-copy-public-hint = Copy the public key, to share
keys-backup-hint = Show the private key, for a backup
keys-backup = Back up…
keys-delete-name = Delete { $name }
keys-ready = { $name } is ready
keys-ready-signing = Pick it under Sign with.
keys-ready-share = Share its public key so others can encrypt to you.
keys-make = Make a key
keys-name-placeholder = A name, such as Work
keys-what-for = What it's for
keys-make-button = Make
keys-add = Add a key or certificate
filter-keys-certificates = Keys and certificates
keys-one-of-yours = { $name } is one of your keys
keys-add-hint = A public key (age1…, age1pq1…, bzsig1…) or someone's certificate (.cer, .crt, .der, .pem) becomes a contact; a private key becomes yours.
keys-whose = Whose it is
keys-paste-instead = Paste instead
keys-key = Key
keys-paste-placeholder = Paste the key or certificate here
keys-from-file = From a file…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Can encrypt to and sign with
certificate-can-encrypt = Can encrypt to
certificate-can-sign = Can sign with
certificate-cant = Can't be used
certificate-key-software = its private key is here
certificate-key-smart-card = its private key is on a smart card
certificate-key-tpm = its private key is in the TPM
certificate-key-file = its private key is in a file
certificate-no-key = no private key here
certificate-untrusted = not trusted by the system
certificate-expired = expired
certificates-list-failed = Couldn't list the certificates: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = No certificates in Personal or Other People can encrypt or sign.
certificates-none-macos = No certificates in your Keychain can encrypt or sign.
certificates-none-other = Certificates come from files on Linux: pick one under People and keys.
certificates-title = Certificates
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Issued by { $issuer }, { $algorithm }, until { $date }
certificate-line-store = Issued by { $issuer }, { $algorithm }, until { $date }, in { $store }
certificate-store-other-people = Other People
certificate-store-personal = Personal
certificate-cant-encrypt = Can't encrypt: { $reason }
keys-yours = Your keys
# { $sealed } says where the private keys are kept.
keys-yours-description = Keys archives can be encrypted to, and keys that sign them. { $sealed }
keys-list-failed = Couldn't list your keys: { $error }
keys-none = No keys yet.
keys-contacts = Contacts
keys-contacts-description = Other people's public keys and certificates, by name, to encrypt to and to know their signatures.
keys-no-contacts = No contacts yet.
certificates-description = The certificates the system has that can encrypt archives or sign them.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = traversal
skip-reason-outside-dest = outside-dest
skip-reason-links-disabled = links-disabled
skip-reason-link-outside = link-outside
skip-reason-link-target-missing = link-target-missing
skip-reason-invalid-path = invalid-path
skip-reason-unsupported = unsupported
skip-reason-unreadable = unreadable
skip-reason-exists = exists
skip-reason-not-newer = not-newer
skip-reason-blocked = blocked
skip-reason-link-failed = link-failed
