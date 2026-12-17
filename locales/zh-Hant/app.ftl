# BeeZip's app, in Traditional Chinese (zh-Hant).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (zh-Hant): the words this translation uses throughout.
# archive → 壓縮檔 (a file compressed on its own → 壓縮檔案)
# entry → 項目 (item → 項目 too)
# file → 檔案
# folder → 資料夾
# extract → 解壓縮
# compress → 壓縮
# add → 新增 (add to an archive → 新增至)
# open → 開啟
# test → 測試
# convert → 轉換
# repair → 修復
# mend → 修補
# recovery data → 復原資料 (recovery record → 復原記錄)
# recovery key → 復原金鑰
# password → 密碼
# key → 金鑰
# public key → 公開金鑰 (private key → 私密金鑰; signing key → 簽署金鑰)
# contact → 連絡人
# certificate → 憑證
# signature / sign → 簽章 / 簽署 (signer → 簽署者)
# encrypt / encrypted → 加密 / 已加密
# unlock → 解除鎖定
# way in → 解除鎖定方式
# overwrite → 覆寫 (replace → 取代)
# skip → 略過
# job → 工作
# version → 版本 ("version 3" → 第 3 版)
# damaged → 損毀
# settings → 設定 (Settings → Apps → Default apps → 「設定」→「應用程式」→「預設應用程式」)
# preview → 預覽
# preview pane → 預覽窗格
# right-click menu → 右鍵功能表 (menu → 功能表; submenu → 子功能表)
# Explorer → 檔案總管
# open as a folder → 以資料夾開啟
# mark of the web → 網路標記 (the setting's name: 下載標記)
# compact → 精簡
# cut short (an edit) → 中斷; cut back → 截回
# solid → 固實
# volume, part of a split archive → 分割檔 (a part of the recovery data → 部分)
# codec → 編解碼器 (decoder → 解碼器)
# level → 等級
# benchmark → 效能測試 (a benchmark's cell → 測試項目)
# thread → 執行緒
# tab → 索引標籤
# This PC → 本機
# security key → 安全性金鑰
# fingerprint → 指紋
# post-quantum / classic → 後量子 / 傳統
# Projected File System → 投影檔案系統
# recipient → 收件者
# link → 連結 (symbolic link → 符號連結; hard link → 永久連結)
# Internet → 網際網路
# you → 您
# Quotation marks → 「」; sizes as Explorer shows them: 位元組, KB, MB, GB

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip 找不到它。
error-UnsupportedFormat = BeeZip 無法開啟這種類型的檔案。
error-UnsupportedOperation = BeeZip 無法對此壓縮檔執行該作業。
error-PasswordRequired = 需要密碼。
error-WrongPassword = 密碼錯誤。
error-Corrupt = 壓縮檔已損毀。
error-OutsideSandbox = 該位置不在 BeeZip 於此處可寫入的資料夾範圍內。
error-KeyRequired = 它已加密，而此處沒有任何方式可以開啟它。
error-SignatureRequired = 它不是由必要的簽署者所簽署。
error-Conflict = 該位置已有項目存在。
error-LimitExceeded = 它超出了 BeeZip 的某項限制。
error-Cancelled = 已取消。
error-BackendUnavailable = BeeZip 執行此作業所需的元件無法使用。
error-Io = 讀取或寫入檔案失敗。
error-Unsafe = 已略過部分項目：解壓縮它們並不安全。
error-InvalidArgs = BeeZip 收到了它無法執行的要求。
error-Internal = BeeZip 發生錯誤。

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
   *[other] { $count } 個項目已損毀 ({ $what })
}
error-already-exists = `{ $path }` 已存在
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
   *[other] 已略過 { $count } 個不安全的項目
}；{ $files ->
   *[other] 已將 { $files } 個檔案解壓縮到 { $dest }
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = `{ $entry }` 未解壓縮：{ $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }。此壓縮檔有復原資料，或許可以修補它：{ $command }
error-recovery-mends = { $error }。它有 { $places ->
   *[other] { $places } 處
}損毀 ({ $size })，而復原資料可以修補它：{ $command }
error-recovery-mends-itself = { $error }。復原資料本身有 { $places ->
   *[other] { $places } 處
}損毀，而復原資料可以修補它：{ $command }
error-recovery-too-much = { $error }。它有 { $places ->
   *[other] { $places } 處
}損毀 ({ $size })，超出復原資料可修補的範圍（最多 { $most } 處，或連續 { $run }），因此無法修補
error-recovery-too-much-itself = { $error }。復原資料本身有 { $places ->
   *[other] { $places } 處
}損毀，超出復原資料可修補的範圍（最多 { $most } 處，或連續 { $run }），因此無法修補
error-recovery-no-damage = { $error }。其復原資料在涵蓋的範圍內找不到損毀，因此無法修補此問題

## The welcome screen, shown with no archive open.

welcome-drop-here = 將檔案拖放到這裡
welcome-drop-to-open = 放開即可開啟
welcome-intro = 拖放壓縮檔即可瀏覽其內容，拖放檔案和資料夾則可將它們封裝成新的壓縮檔。BeeZip 可讀取 zip、7z、RAR、tar 及壓縮檔案，包括分割壓縮檔。
welcome-open = 開啟壓縮檔…
welcome-open-as-folder = 以資料夾開啟…
welcome-open-as-folder-title = 將壓縮檔顯示為任何程式都能使用的資料夾
welcome-new = 新增壓縮檔…
welcome-settings = 設定
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = 按 Ctrl+K 可列出所有命令。

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = 要以 BeeZip 開啟壓縮檔嗎？
default-app-choose = 選擇 BeeZip…
default-app-not-now = 現在不要
default-app-close = 關閉
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = 您可以在 Windows「設定」中 BeeZip 的頁面上，為您使用的每種類型選擇 BeeZip。
default-app-windows-settings = 您可以在 Windows 的「設定」→「應用程式」→「預設應用程式」中，為您使用的每種類型選擇 BeeZip。
default-app-other = BeeZip 會成為開啟 zip、7z、tar 及其可讀取之其他壓縮檔的應用程式。
default-app-macos = BeeZip 會成為開啟 zip、7z、tar 及其可讀取之其他壓縮檔的應用程式。macOS 可能會要求您確認。
default-app-choosing = 正在選擇 BeeZip
default-app-another = 其他應用程式

opening-title = 開啟壓縮檔
opening-description = { $platform ->
    [windows] 檔案總管用來開啟各類型壓縮檔的應用程式。
    [macos] Finder 用來開啟各類型壓縮檔的應用程式。
   *[other] 檔案管理員用來開啟各類型壓縮檔的應用程式。
}
opening-now = 目前
opening-checking = 正在檢查…
opening-check-failed = 無法檢查：{ $error }
opening-unknown = 系統未提供每種類型由哪個應用程式開啟的資訊。
opening-windows-asks = 由 Windows 詢問
opening-no-app = 沒有應用程式
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = 來自 Microsoft Store 的 BeeZip
opening-copy-in = 位於 { $folder } 的 BeeZip
opening-another-copy = BeeZip 的另一個複本
opening-no-types = 尚無類型
opening-not-installed = 此 BeeZip 複本並未安裝，因此不會變更檔案類型。
opening-default-apps = 預設應用程式
opening-default-apps-title = Windows「設定」中 BeeZip 的頁面，您可以在此為每種類型選擇它
opening-with-beezip = 以 BeeZip 開啟壓縮檔

## Settings. A `$platform` is windows, macos or linux.

settings-title = 設定
settings-description = 您所做的變更會隨即儲存。
settings-created-later = （在您變更設定時建立）
settings-open-config = 開啟 config.toml
settings-opening-config = 正在開啟 config.toml
settings-show-in-folder = 在資料夾中顯示
settings-showing-config = 正在顯示 config.toml
settings-done = 完成
settings-load-failed = 無法讀取設定：{ $error }
settings-config-broken = 無法使用 config.toml，因此在修正之前，BeeZip 會使用預設值。若該檔案仍是有效的 TOML，在此變更任何設定即可修正它。
settings-paths-none = 無

settings-appearance = 外觀
settings-theme = 佈景主題
settings-theme-hint = { $platform ->
    [macos] 「系統」會依循 macOS 的淺色或深色模式。
    [linux] 「系統」會依循系統的淺色或深色模式。
   *[windows] 「系統」會依循 Windows 的淺色或深色模式。
}
theme-system = 系統
theme-light = 淺色
theme-dark = 深色

settings-language = 語言
settings-language-system = { $platform ->
    [macos] 與 macOS 相同（{ $name }）
    [linux] 與系統相同（{ $name }）
   *[windows] 與 Windows 相同（{ $name }）
}
settings-language-hint = { $platform ->
    [windows] 應用程式、其工作視窗、檔案總管的功能表及預覽窗格。命令列維持英文。
   *[other] 應用程式。命令列維持英文。
}
# Shown under the Language setting in every language but English.
settings-language-ai = 由 Claude (AI) 翻譯。
settings-language-correct = 建議修正
settings-language-pseudo = 虛擬語言，用於測試

settings-extracting = 解壓縮
settings-extract-overwrite = 已有檔案存在時
overwrite-ask = 詢問
overwrite-always = 取代
overwrite-newer = 壓縮檔中的複本較新時取代
overwrite-rename = 保留兩者，並重新命名新的檔案
overwrite-never = 保留現有的檔案
settings-links = 連結
settings-links-hint = 關閉時，會略過壓縮檔中的符號連結和永久連結。
settings-links-check = 建立壓縮檔中包含的連結
settings-motw = 下載標記
settings-motw-hint = { $platform ->
    [macos] 標示為從網際網路下載的應用程式在第一次開啟前，macOS 會先檢查它。
   *[other] Windows 會在開啟標示為從網際網路下載的檔案之前發出警告。
}
settings-motw-all = { $platform ->
    [macos] 保留在解壓縮的檔案上，與「壓縮工具程式」相同
   *[other] 保留在解壓縮的檔案上，與檔案總管相同
}
settings-motw-none = 不保留
settings-names = 名稱編碼
settings-names-hint = 適用於壓縮檔以位元組儲存的名稱：沒有 UTF-8 旗標的 zip，以及 tar。每個索引標籤都可以選擇自己的編碼。
settings-threads = 執行緒
settings-extract-threads-hint = 適用於 zip 和 xz。0 表示每個核心一個；1 表示只使用一個。

settings-editing = 編輯
settings-editing-description = 透過新增對話方塊或 beezip add，將檔案新增至壓縮檔。
settings-edit-overwrite = 已有項目存在時

settings-creating = 建立
settings-create-threads-hint = 0 表示每個核心一個。
settings-recovery = 復原資料
settings-recovery-hint = 適用於透過「新增壓縮檔」和命令列建立的新 .bhive 壓縮檔：讓「修復」可以逐位元組重建損毀的部分。
settings-codec = 單一檔案編解碼器
settings-codec-hint = 未指定編解碼器時，beezip compress 所使用的編解碼器。

settings-levels = 壓縮等級
settings-levels-description = { $platform ->
    [windows] 您未選擇等級時 BeeZip 使用的壓縮等級，例如從檔案總管的功能表或命令列壓縮時。「新增壓縮檔」和「新增檔案」也會從此等級開始。等級越低速度越快；越高則產生的檔案越小。在您移動滑桿之前，每種格式都會保留自己的預設值。
   *[other] 您未選擇等級時 BeeZip 使用的壓縮等級，例如從命令列壓縮時。「新增壓縮檔」和「新增檔案」也會從此等級開始。等級越低速度越快；越高則產生的檔案越小。在您移動滑桿之前，每種格式都會保留自己的預設值。
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = 適用於 { $what }。
settings-levels-and = { $first }，以及 { $second }
settings-levels-files = { $list } 檔案
settings-levels-streams = { $name } 串流
settings-levels-archives = { $list } 壓縮檔
settings-levels-default-of = { $name } 的預設值為 { $level }。
level-default = { $level }（預設）
level-reset = 將 { $name } 還原為預設值
level-reset-all-title = 還原為預設值
level-reset-title = 還原為預設值 { $level }

settings-limits = 限制
settings-limits-description = 用來阻止 ZIP 炸彈和失控壓縮檔的限制。留空即可將限制還原為預設值。
settings-expansion = 膨脹比
settings-expansion-hint = 壓縮檔可膨脹的上限：解壓縮後的大小除以壓縮後的大小。
settings-entries = 項目
settings-entries-hint = 壓縮檔可包含的項目數上限。
settings-memory = 解碼器記憶體
settings-memory-hint = 以 MB 為單位，每個解碼器分別計算。
settings-total = 總大小
settings-total-hint = 單一工作可解壓縮的上限，以位元組為單位。
settings-unlimited = 無限制

settings-job-windows = 工作視窗
settings-job-windows-description = 在檔案總管的功能表中每按一次，就會開啟一個工作視窗：解壓縮到這裡、測試壓縮檔、新增至…
settings-when-done = 完成時
settings-close-when-done = 成功完成且沒有略過或重新命名任何項目時，關閉視窗

settings-store = Microsoft Store
settings-store-description = Microsoft Store 會讓此 BeeZip 複本保持在最新狀態。
settings-store-local-cache = 這些設定位於 Store 套件自己的資料夾中，解除安裝 BeeZip 時，Windows 會將其移除。
settings-updates = 更新
settings-updates-description = BeeZip 會向 GitHub 查詢其最新版本。只有在您按一下更新時，才會下載並安裝更新。
settings-look-for-updates = 檢查更新
settings-updates-check = BeeZip 啟動時，每天最多一次

settings-mcp = MCP 伺服器
settings-mcp-description = 適用於 AI 助理所使用的 beezip mcp。其 --root 和 --read-only 旗標的優先順序高於這些設定。
settings-mcp-roots = 可寫入的位置
settings-mcp-roots-hint = 每行一個資料夾。若未指定任何資料夾，助理可以讀取壓縮檔，但無法寫入任何內容。
settings-read-only = 唯讀
settings-read-only-check = 只提供不會寫入的命令

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = 檔案總管功能表
explorer-description = BeeZip 在檔案總管右鍵功能表中的項目及其預覽窗格，適用於您的 Windows 帳戶。
explorer-menu = 功能表
explorer-checking = 正在檢查…
explorer-only-windows = 檔案總管的功能表僅適用於 Windows。
explorer-check-failed = 無法檢查功能表：{ $error }
explorer-installed-top = 已安裝：項目位於最上層
explorer-installed-submenu = 已安裝：「BeeZip」子功能表
explorer-installed-modern-dev = 已安裝：Windows 11 的功能表（開發套件）
explorer-installed-modern = 已安裝：Windows 11 的功能表
explorer-from-store = 由 Microsoft Store 套件提供
explorer-not-installed = 未安裝
explorer-other-store = 來自 Microsoft Store 的 BeeZip 也已安裝，因此檔案總管會顯示兩個 BeeZip 功能表。請解除安裝其中一個。
explorer-other-installer = 來自安裝程式或可攜式複本的 BeeZip 也有功能表，因此檔案總管會顯示兩個 BeeZip 功能表。請解除安裝其中一個，或在其設定中移除其功能表。
explorer-install-question = 要將 BeeZip 新增至檔案總管的右鍵功能表嗎？
explorer-install = 安裝
explorer-repair-question = 要重新註冊 BeeZip 的檔案總管功能表嗎？這可以修正已停止運作的功能表。
explorer-repair = 修復
explorer-remove-question = 要從檔案總管的右鍵功能表移除 BeeZip 嗎？這些設定會保留下來，供您再次安裝時使用。
explorer-remove = 移除
explorer-cancel = 取消
explorer-layout = 版面配置
explorer-layout-modern-hint = Windows 11 本身的功能表一律會顯示子功能表。
explorer-layout-hint = 關閉時，每個項目都會位於功能表的最上層。
explorer-layout-check = 在「BeeZip」子功能表中顯示項目
explorer-items = 項目
explorer-items-hint = 壓縮檔專用的項目只會在壓縮檔上顯示。
explorer-preview = 預覽窗格
explorer-preview-store-hint = 檔案總管的預覽窗格 (Alt+P) 會列出您所選壓縮檔中的內容。Microsoft Store 套件一律提供預覽，因此關閉此選項時，窗格會改為顯示預覽已關閉。
explorer-preview-hint = 檔案總管的預覽窗格 (Alt+P) 會列出您所選壓縮檔中的內容，即使該類型是由其他應用程式開啟也一樣。
explorer-preview-check = 在預覽窗格中顯示壓縮檔內容
explorer-preview-skipped = { $count ->
   *[other] { $types } 保留來自其他應用程式的預覽。
}
menu-item-open = 以 BeeZip 開啟
menu-item-open-folder = 以資料夾開啟
menu-item-extract-here = 解壓縮到這裡
menu-item-extract-folder = 解壓縮到「a\」
menu-item-extract-to = 解壓縮到…
menu-item-test = 測試壓縮檔
menu-item-close-folder = 關閉（在開啟的資料夾上）
menu-item-add-zip = 新增至「a.zip」
menu-item-add-bhive = 新增至「a.bhive」
menu-item-add-7z = 新增至「a.7z」
menu-item-add-tar-zst = 新增至「a.tar.zst」
menu-item-compress-to = 壓縮至…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = 以密碼開啟此壓縮檔需要 { $need } GB 的記憶體，超過這部電腦 { $total } GB 記憶體的一半。在完成之前，其他程式可能會變慢。
memory-question-ask = 要使用這麼多記憶體嗎？
memory-use = 使用
memory-dont = 不要開啟
update-store = Microsoft Store 會讓此 BeeZip 複本保持在最新狀態。
update-not-built = 此 BeeZip 組建不會檢查更新。
update-off = 「設定」中已關閉檢查更新。
update-portable = 可攜式 BeeZip 複本不會安裝更新：請從橫幅下載新版本。
update-none = 沒有可安裝的更新：請先檢查更新。
# { $error } is the updater's own message, in English.
update-download-failed = 無法下載 { $version } 的更新：{ $error }
update-install-failed = 無法安裝 { $version } 的更新：{ $error }

## Sizes, speeds and times (docs/M19.md §3.4). { $n } is already written your language's way.
## Use the unit symbols your language's Windows uses in Explorer (French: o, Ko, Mo).

size-b = { $n } 位元組
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB
# A speed: "36.4 MiB/s".
rate = { $size }/秒
# How long a job has left, roughly.
duration-seconds = { $s } 秒
duration-minutes = { $m } 分鐘
duration-hours = { $h } 小時 { $m } 分鐘

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = 佈景主題：{ $theme }
# Beside the theme in use now.
palette-current = 目前

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = 自動：UTF-8，否則使用 Windows 的字碼頁
encoding-utf-8 = UTF-8
encoding-cp437 = DOS，美國 (437)
encoding-cp850 = DOS，西歐語系 (850)
encoding-cp852 = DOS，中歐語系 (852)
encoding-cp866 = DOS，斯拉夫語系 (866)
encoding-cp932 = 日文，Shift-JIS (932)
encoding-euc-jp = 日文，EUC-JP
encoding-cp936 = 簡體中文，GBK (936)
encoding-gb18030 = 簡體中文，GB18030
encoding-cp950 = 繁體中文，Big5 (950)
encoding-cp949 = 韓文 (949)
encoding-cp874 = 泰文 (874)
encoding-cp1250 = Windows，中歐語系 (1250)
encoding-cp1251 = Windows，斯拉夫語系 (1251)
encoding-cp1252 = Windows，西歐語系 (1252)
encoding-cp1253 = Windows，希臘文 (1253)
encoding-cp1254 = Windows，土耳其文 (1254)
encoding-cp1255 = Windows，希伯來文 (1255)
encoding-cp1256 = Windows，阿拉伯文 (1256)
encoding-cp1257 = Windows，波羅的海語系 (1257)
encoding-cp1258 = Windows，越南文 (1258)
encoding-koi8-r = 斯拉夫語系，KOI8-R
encoding-koi8-u = 斯拉夫語系，KOI8-U
encoding-iso-8859-1 = Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = 斯拉夫語系 (ISO 8859-5)
encoding-iso-8859-7 = 希臘文 (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = 無法讀取 { $name }：{ $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
   *[other] 有 { $count } 個工作正在執行。要取消並結束嗎？
}
close-guard-close-question = { $count ->
   *[other] 有 { $count } 個工作正在執行。要取消並關閉嗎？
}
close-guard-quit = 取消並結束
close-guard-close = 取消並關閉
close-guard-keep-working = 繼續執行

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = 讀取 { $name }
job-adding = 新增 { $name }
job-deleting = 刪除 { $name }
job-exporting = 匯出 { $name }
job-making = 建立 { $name }

## Buttons many dialogs share.

dialog-done = 完成
dialog-cancel = 取消
dialog-close = 關閉
dialog-browse = 瀏覽…
dialog-dismiss = 關閉

## A tab's name encoding.

encoding-as-settings = 與設定相同
encoding-hint = 適用於壓縮檔以位元組儲存的名稱：沒有 UTF-8 旗標的 zip，以及 tar。如果名稱看起來不正確，請選擇其他編碼。
encoding-title = { $name } 的名稱編碼
encoding-read-as = 將名稱讀取為

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = 關閉
recovery-amount-suggested = { $amount }（建議）
# { $run } is a size: "31.2 MiB".
recovery-mends = { $places ->
   *[other] 最多可修補 { $places } 處損毀
}，或連續 { $run } 的損毀
recovery-mends-each-part = { $places ->
   *[other] 每個部分最多可修補 { $places } 處損毀
}，或連續 { $run } 的損毀（共 { $parts } 個部分）
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = 最後一次編輯未受涵蓋：其中 { $size } 是由不支援復原資料的 BeeZip 所寫入。
recovery-no-damage = 復原資料涵蓋的範圍內沒有損毀。
recovery-damaged-own = 復原資料本身有 { $count ->
   *[other] { $count } 處
}損毀
recovery-damaged = 有 { $count ->
   *[other] { $count } 處
}損毀 ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }；復原資料可以修補。
recovery-damage-too-much = { $where }：超出復原資料可修補的範圍（最多 { $places ->
   *[other] { $places } 處
}，或連續 { $run }）。

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = 復原資料本身的 { $count ->
   *[other] { $count } 個區塊
}
repair-places = { $count ->
   *[other] { $count } 處損毀
} ({ $size })
repair-places-and-own = { $places }，以及{ $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = 已就地修補 { $name }：重建了 { $rebuilt }
repair-mended-into = 已修補 { $name } 並存為 { $out }：重建了 { $rebuilt }
repair-couldnt-mend = 無法修補 { $name }
repair-unmendable-parts = { $count ->
   *[other] { $count } 個部分的損毀超出其復原資料可修補的範圍，已保持原狀
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = 已將 { $name } 截回到第 { $version } 版；{ $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = 接著將 { $name } 截回到第 { $version } 版；{ $before } → { $after }
repair-join = { $first }；{ $second }
repair-not-needed-checked = { $name } 不需要修復：其復原資料找不到損毀
repair-not-needed = { $name } 不需要修復

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = 密碼
slot-recovery-key = 復原金鑰
slot-public-key = 公開金鑰
slot-post-quantum-key = 後量子公開金鑰
slot-rsa-certificate = RSA 憑證
slot-ec-p256 = EC 憑證或本機 (P-256)
slot-ec-p384 = EC 憑證 (P-384)
slot-security-key = 安全性金鑰或 Windows Hello
way-windows-hello = Windows Hello
way-this-pc = 本機
way-security-key = 安全性金鑰
way-ec-p256 = EC 憑證 (P-256)

recipient-empty = 請貼上公開金鑰，或輸入連絡人的名稱。
recipient-private-key = 這是私密金鑰：任何擁有它的人，都能開啟它所能開啟的內容。請改為貼上公開金鑰 (age1…)。
recipient-signing-key = 這是簽署金鑰 (bzsig1…)：它用來檢查簽章，無法將壓縮檔加密給它。
recipient-unknown = 這不是公開金鑰 (age1… 或 age1pq1…)，也不是連絡人的名稱。
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name }（您的）

protection-only-here-this-pc = 「本機」只能在這部電腦上開啟它。請同時新增密碼、復原金鑰、安全性金鑰或其他人的金鑰，以便在其他地方開啟它。
protection-only-here-hello = Windows Hello 只能在這部電腦上開啟它。請同時新增密碼、復原金鑰、安全性金鑰或其他人的金鑰，以便在其他地方開啟它。
protection-only-here-both = 「本機」和 Windows Hello 只能在這部電腦上開啟它。請同時新增密碼、復原金鑰、安全性金鑰或其他人的金鑰，以便在其他地方開啟它。
protection-others-could-forge = 任何能開啟此壓縮檔的人，也能製作出可用您的密碼開啟的壓縮檔。
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }：{ $warning }
protection-quantum-resists = 可抵禦量子電腦：每個解除鎖定方式都是後量子的。
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
   *[other] 無法抵禦量子電腦：{ $names } 使用傳統金鑰。
}

recovery-key-length = 復原金鑰有 48 位數；此金鑰有 { $count } 位數。
# { $digits } is the group as typed: "123456".
recovery-key-typo = 第 { $group } 組 ({ $digits }) 有輸入錯誤。

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = 約 { $bits } 位元：非常弱，很快就會被猜出。
strength-weak = 約 { $bits } 位元：弱。使用四個以上的隨機單字會更安全。
strength-good = 約 { $bits } 位元：良好。
strength-strong = 約 { $bits } 位元：強。

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }。

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = 檢查 Windows 投影檔案系統
folders-turning-on-projfs = 啟用 Windows 投影檔案系統
folders-extracting-into = 將 { $name } 解壓縮到資料夾
folders-opening-as = 以資料夾開啟 { $name }
folders-opening = 開啟 { $name }
folders-closing = 關閉 { $name }
folders-pick-title = 以資料夾開啟
folders-left-out-links = { $count ->
   *[other] { $count } 個連結
}
folders-left-out-names = { $count ->
   *[other] { $count } 個 Windows 不支援的名稱
}
folders-left-out-unsafe = { $count ->
   *[other] { $count } 個不安全的路徑
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
   *[other] 未顯示 { $list }
}
folders-open-already = 它已經開啟，位於 { $path }
folders-opened-copy = 這是解壓縮到 { $path } 的複本；「關閉」會將其移除
folders-opened-in = 位於 { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }。{ $left }。
folders-open-as-copy = { $name } 已以複本形式開啟
folders-open-as-folder = { $name } 已以資料夾形式開啟
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
   *[other] { $whose ->
        [added] 您新增的 { $count } 個檔案
        [changed] 您變更的 { $count } 個檔案
       *[both] 您新增或變更的 { $count } 個檔案
    }
}
# { $subject } is the phrase above.
folders-added-put = { $subject }已放入 { $archive }
folders-added-moved = { $subject }已移至 { $folder }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = { $subject }已移至 { $folder }，而非放入 { $archive }：{ $why }
folders-added-deleted = { $subject }已刪除
folders-closed = 已關閉 { $name }
# { $line } is what became of the files, from the phrases above.
folders-closed-line = 已關閉 { $name }。{ $line }
folders-closed-unchanged = 已關閉 { $name }，但壓縮檔沒有變更
folders-added-question = { $count ->
   *[other] { $whose ->
        [added] 此資料夾有 { $count } 個您新增的檔案。關閉會移除此資料夾。
        [changed] 此資料夾有 { $count } 個您變更的檔案。關閉會移除此資料夾。
       *[both] 此資料夾有 { $count } 個您新增或變更的檔案。關閉會移除此資料夾。
    }
}
folders-item-changed = { $name }（已變更）
folders-item-gone = { $name }（已不存在）
folders-close-title = 關閉資料夾
folders-none-open = 沒有以資料夾開啟的壓縮檔。
# { $where } is a folder, or a list of them.
folders-cleaned-named = 上次 BeeZip 或 Windows 停止時，{ $name } 仍處於開啟狀態，現在已關閉。您新增或變更的檔案位於 { $where }。
folders-cleaned-several = 上次 BeeZip 或 Windows 停止時，有 { $count } 個資料夾仍處於開啟狀態，現在已關閉。您新增或變更的檔案位於 { $where }。
folders-cleaned-one = 上次 BeeZip 或 Windows 停止時，有一個資料夾仍處於開啟狀態，現在已關閉。您新增或變更的檔案位於 { $where }。
folders-kept-title = 已保留您新增或變更的檔案

job-extracting = 解壓縮 { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = 從 { $name } 解壓縮 { $what }
job-extracting-items-from = { $count ->
   *[other] 從 { $name } 解壓縮 { $count } 個項目
}
job-measuring = 計算 { $name } 的大小

## Dragging files out of an archive into Explorer.

drag-failed = 拖出項目
drag-changed-since-signed = 它在簽署後已變更，因此不會拖出其檔案：如果您仍需要這些檔案，請從這裡解壓縮。
drag-too-big = 它的大小為 { $size }，超過拖曳可處理的上限 { $cap }：檔案總管會停止回應，直到全部解壓縮完成為止。請改為從這裡解壓縮。

## Unlocking an encrypted archive.

unlock-kept = BeeZip 會讓此壓縮檔保持解除鎖定，直到您關閉其索引標籤為止，且絕不會儲存您輸入的內容。

job-opening = 開啟 { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = 更新 { $name } 中的 { $what }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = BeeZip 簽署金鑰（ML-DSA-65 和 Ed25519）
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = BeeZip 不認識的演算法
# Whom a signature is from, inside the lines below.
signer-you = { $name }（您）
signer-expired = { $name }，其憑證已過期
signer-revoked = { $name }，其憑證已撤銷
signer-unknown = 不明的簽署者
signer-own-key = { $name }（您的簽署金鑰）
signer-certificate = { $subject }（憑證）
signatures-changed = 簽署後已變更
signatures-unchecked = { $count ->
   *[other] 已簽署，但無法檢查簽章
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = 由 { $signers } 簽署
signatures-signed-by-unchecked = 由 { $signers } 簽署；另有 { $count } 個簽章無法檢查
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
   *[other] 它的 { $count } 個簽章也會一併捨棄。之後 BeeZip 會讓您選擇以您的金鑰 { $keys } 重新簽署。
}
signatures-dropped = { $count ->
   *[other] 它的 { $count } 個簽章也會一併捨棄：只有其簽署者才能重新簽署。
}

keys-reading = 讀取您的金鑰
certificates-reading = 讀取您的憑證
certificate-expired-warning = 其憑證已過期，但這不影響它開啟壓縮檔
certificate-untrusted-warning = 系統不信任其憑證，但這不影響它開啟壓縮檔

## Changing an archive.

edit-earlier-version = 較早的版本為唯讀。
edit-reading = 正在讀取壓縮檔…
delete-question-one = 要從 { $archive } 刪除 { $name } 嗎？
delete-question = { $count ->
   *[other] 要從 { $archive } 刪除 { $count } 個項目嗎？
}
rename-empty = 名稱不可為空白。
rename-separator = 名稱不可包含 / 或 \。
rename-dots = 名稱不可為 { $name }。

## The Open dialog's file types.

filter-archives = 壓縮檔
filter-all-files = 所有檔案

## The main window.

app-not-archive = { $name } 不是壓縮檔
app-not-archive-pack = BeeZip 可以將它封裝成新的壓縮檔：請將它拖放到視窗上。
app-open-title = 開啟壓縮檔
app-opening = 開啟
app-update-title = 從資料夾更新
app-recovery-data-title = 新增復原資料
app-recovery-data-not-now = { $name } 目前無法新增復原資料。
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = 只有 .bhive 才有復原資料；{ $name } 是 { $format } 格式。
app-still-reading = 仍在讀取 { $name }。
app-protection-title = 誰可以開啟此壓縮檔
app-protection-earlier = { $name } 是較早的版本：請從壓縮檔本身的索引標籤，變更誰可以開啟它。
app-protection-not-encrypted = { $name } 不是已加密的 .bhive：沒有可變更的解除鎖定方式。
app-sign-title = 簽署
app-sign-not-now = { $name } 目前無法簽署。
app-sign-only-bhive = 只有 .bhive 才能簽署；{ $name } 是 { $format } 格式。
app-drop-cant-edit = 無法編輯 { $name }：放開即可將檔案封裝成新的壓縮檔
app-drop-add = 放開即可新增至 { $name }
app-drop-open = 拖放壓縮檔即可開啟，拖放檔案則可將它們封裝成壓縮檔

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = 開啟壓縮檔…
palette-open-as-folder = 以資料夾開啟壓縮檔…
palette-new = 新增壓縮檔…
palette-extract = 解壓縮 { $name }…
palette-test = 測試 { $name }
palette-open-folder = 以資料夾開啟 { $name }
palette-add-files = 將檔案新增至 { $name }…
palette-add-folder = 將資料夾新增至 { $name }…
palette-update = 從資料夾更新 { $name }…
palette-rename = 在 { $name } 中重新命名
palette-delete = 從 { $name } 刪除所選項目
palette-convert = 轉換 { $name }…
palette-info = { $name } 的資訊
palette-encoding = { $name } 的名稱編碼…
palette-protection = 誰可以開啟 { $name }…
palette-sign = 簽署 { $name }…
palette-recovery-data = 將復原資料新增至 { $name }…
palette-repair = 修復 { $name }…
palette-close = 關閉 { $name }
palette-bench = 對編解碼器進行效能測試…
palette-settings = 設定…
palette-about = 關於 BeeZip

job-testing = 測試 { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = 將檔案新增至 { $name }
browser-pick-folder-title = 將資料夾新增至 { $name }
browser-test-damaged = { $name } 已損毀
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage }每個項目仍可讀取。
browser-test-ok = { $name } 正常
browser-test-checked = { $count ->
   *[other] 已檢查 { $count } 個項目，共 { $size }。
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = 路徑
browser-up = 上一層資料夾
browser-up-title = 上一層資料夾 (Backspace)
browser-listing-cancelled = 已取消列出。
browser-couldnt-open = 無法開啟 { $name }
browser-list-again = 重新列出
browser-open-left = 開啟剩餘部分
browser-open-left-hint = 此壓縮檔的結尾遺失。BeeZip 仍可列出並解壓縮現有部分中的檔案。
browser-opening = 正在開啟 { $name }…
browser-extract-title = 解壓縮 (Ctrl+E)
browser-extract-selected = { $count ->
   *[other] 解壓縮 { $count } 個項目
}
browser-extract-all = 解壓縮全部
browser-test-title = 測試壓縮檔的完整性
browser-test = 測試
browser-open-folder = 以資料夾開啟
browser-open-folder-title = 以資料夾開啟：檔案總管會顯示壓縮檔中的檔案，任何程式都能開啟它們
browser-info = 壓縮檔資訊
browser-add-files = 新增檔案…
browser-add-folder = 新增資料夾…
browser-update = 從資料夾更新…
browser-rename = 重新命名
browser-rename-title = 重新命名 (F2)
browser-delete = 刪除
browser-delete-title = 刪除 (Del)
browser-convert = 轉換…
browser-convert-title = 轉換為其他格式…
browser-sign = 簽署…
browser-sign-title = 簽署，或移除簽章…
browser-resize-tree = 調整資料夾樹狀結構的大小
browser-resize-preview = 調整預覽的大小
browser-items = { $count ->
   *[other] { $count } 個項目
}
browser-selected = { $count ->
   *[other] 已選取 { $count } 個項目
}
browser-version-of = 第 { $version } 版，共 { $versions } 版，唯讀
browser-version = 第 { $version } 版，唯讀
browser-cut-short = 最後一次編輯已中斷
browser-missing-volumes = 缺少部分分割檔
browser-short-volumes = 部分分割檔不完整
browser-incomplete = 不完整：顯示剩餘部分
# { $reason } is BeeZip's reason, in English.
browser-not-editable = 無法編輯：{ $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }，{ $size }，壓縮後 { $packed }{ $encrypted ->
    [yes] ，已加密
   *[no] { "" }
}{ $solid ->
    [yes] ，固實
   *[no] { "" }
}

job-listing = 列出 { $name }
job-compacting = 精簡 { $name }
job-repairing = 修復 { $name }
job-reading-versions = 讀取 { $name } 的版本

## An archive's info.

info-reading = 正在讀取…
info-format = 格式
info-version = 版本
# After the version: "3 of 5, read-only".
info-read-only = ，唯讀
info-levels = 層級
info-entries = 項目
info-entries-value = { $entries }：{ $files ->
   *[other] { $files } 個檔案
}、{ $dirs ->
   *[other] { $dirs } 個資料夾
}、{ $links ->
   *[other] { $links } 個連結
}
info-size = 大小
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size }，壓縮後為 { $packed } ({ $ratio })
info-methods = 方法
info-encryption = 加密
# { $names } is yes when the names are encrypted too.
info-encryption-none = 無
info-encryption-some = 部分項目{ $names ->
    [yes] ，包括名稱
   *[no] { "" }
}
info-encryption-all = 所有項目{ $names ->
    [yes] ，包括名稱
   *[no] { "" }
}
info-solid = 固實
info-solid-blocks = { $solid ->
    [yes] 是
   *[no] 否
}（{ $count ->
   *[other] { $count } 個區塊
}）
info-yes = 是
info-no = 否
info-sfx = 自解壓縮
info-volumes = 分割檔
info-missing-volumes = 缺少的分割檔
info-missing-volumes-hint = 有任何位元組位於這些分割檔中的檔案無法解壓縮，其餘檔案可以。
info-short-volumes = 遭截斷的分割檔
info-short-volumes-hint = 有任何位元組位於這些分割檔結尾之後的檔案無法解壓縮，其餘檔案可以。
info-locked = 已鎖定
info-locked-value = 是，防止變更
info-recovery-record = 復原記錄
info-comment = 註解
info-note = 附註

## A .bhive's versions, in its info.

versions-of = 第 { $version } 版，共 { $versions } 版
versions-repair-question = 要修復 { $name } 嗎？
versions-repair-body = 它的一次編輯已中斷。BeeZip 會將它截回到第 { $version } 版，也就是最後一個完整的版本，即該次編輯之前的狀態。該次編輯寫入的內容將會遺失。
versions-repair-body-size = 它的一次編輯已中斷。BeeZip 會將它截回到第 { $version } 版，也就是最後一個完整的版本，即該次編輯之前的狀態。該次編輯寫入的內容 ({ $size }) 將會遺失。
versions-repair = 修復
versions-repair-button = 修復…
versions-cut-short = { $name } 的一次編輯已中斷。
versions-cut-short-shown = BeeZip 顯示的是第 { $version } 版，也就是最後一個完整的版本。該次編輯在其後留下的 { $size } 可以截除。
versions-cut-short-shown-earlier = BeeZip 顯示的是第 { $version } 版，也就是最後一個完整的版本。該次編輯在其後留下的 { $size } 可以截除。請開啟壓縮檔本身的索引標籤來修復它。
versions-title = 版本
versions-description = 每次編輯都會附加到檔案中，並保留之前的版本；在壓縮檔精簡之前，都可以唯讀方式開啟這些版本。
versions-written = 寫入時間
versions-signed = 簽署
versions-open = 開啟
versions-current = （目前）
versions-not-recorded = 未記錄
versions-shown-here = 顯示於此
versions-open-current = 開啟目前版本
versions-open-version = 開啟第 { $version } 版
versions-open-version-title = 在索引標籤中以唯讀方式開啟第 { $version } 版
versions-earlier-use = 較早版本佔用
versions-compact = 精簡…
compact-title = 要精簡 { $name } 嗎？
compact-description = BeeZip 會重新寫入它，並去除只有較早版本使用的內容。未保留的版本之後將無法開啟。
compact-description-size = BeeZip 會重新寫入它，並去除只有較早版本使用的內容（若不保留任何版本，則為 { $size }）。未保留的版本之後將無法開啟。
compact = 精簡
compact-keep = 要保留的較早版本
compact-keep-none = 只保留目前版本。
compact-keep-some = { $count ->
   *[other] 保留目前版本，以及其之前的 { $count } 個版本。
}
compact-recovery-own = 保留原有的：{ $amount }
compact-recovery-none = 無，與目前相同
compact-recovery-off = 關閉：不包含
compact-recovery-off-hint = 精簡後的壓縮檔沒有復原資料。
compact-recovery-own-hint = 依其原本的數量，為整個精簡後的壓縮檔建立一個區塊。

## The tab strip.

tabs-label = 開啟的壓縮檔
tabs-open = 開啟
tabs-open-title = 開啟壓縮檔 (Ctrl+O)
tabs-new = 新增壓縮檔
tabs-new-title = 新增壓縮檔 (Ctrl+N)
tabs-commands = 命令
tabs-commands-title = 所有命令 (Ctrl+K)

## The entry list's columns.

column-name = 名稱
column-size = 大小
column-packed = 壓縮後
column-modified = 修改日期
column-method = 方法
column-crc = CRC
column-encrypted = 加密
column-name-sort = 依名稱排序
column-size-sort = 依大小排序
column-packed-sort = 依壓縮後大小排序
column-modified-sort = 依修改日期排序
column-method-sort = 依方法排序
column-crc-sort = 依 CRC 排序
column-encrypted-sort = 依加密排序
# { $share } is a percentage: "36%".
entries-packed-share = 原始大小的 { $share }
entries-loading = 正在載入

## The folder tree.

tree-label = 資料夾
tree-open = 展開 { $name }
tree-close = 摺疊 { $name }
tree-failed = 無法列出此資料夾。

job-planning = 規劃 { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = 與設定相同：{ $value }

## The extract dialog.

extract-title = 解壓縮 { $name }
extract = 解壓縮
extract-to-title = 解壓縮到
extract-show-plan = 顯示計畫
extract-changed-since-signed = { $name } 在簽署後已變更：您解壓縮的內容可能不是簽署者所製作的內容。
extract-anyway = 仍要解壓縮
extract-destination = 目的地
extract-smart = 若壓縮檔包含多個項目，則解壓縮到以壓縮檔命名的資料夾
extract-all-entries = 所有項目
extract-selected-none = 所選項目（未選取任何項目）
extract-selected = 所選項目 ({ $count })
extract-existing = 現有的檔案
extract-overwrite-ask = 每次詢問
extract-overwrite-always = 取代
extract-overwrite-newer = 壓縮檔中的複本較新時取代
extract-overwrite-rename = 保留兩者（重新命名新的檔案）
extract-overwrite-never = 略過
extract-password-hint = 僅適用於已加密的項目。
extract-strip = 去除前置資料夾
extract-strip-hint = 從每個路徑的開頭去除這個數目的資料夾。
extract-links = 建立指向目的地內部的符號連結
extract-plan-empty = 不會解壓縮任何項目。
extract-plan = { $count ->
   *[other] 將寫入 { $count } 個項目：
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path }（已略過：{ $why }）

job-converting = 將 { $name } 轉換為 { $output }
job-creating = 建立 { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = 無
level-name-fast = 快速
level-name-balanced = 平衡
level-name-high = 高
level-name-max = 最大
level-note-none = 不壓縮
level-note-fast = zstd 3：最快
level-note-balanced = zstd 6：快速且檔案小
level-note-high = LZMA2：檔案更小，但慢得多
level-note-max = LZMA2：檔案最小，速度最慢
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } 最快，{ $max } 檔案最小
# { $value } is a level, or a level's name.
create-default = 預設值為 { $value }。
create-default-configured = 預設值為 { $value }，來自設定。
create-recovery-hint = 讓「修復」可以逐位元組重建壓縮檔中損毀的部分。
create-recovery-hint-off = 讓「修復」可以逐位元組重建壓縮檔中損毀的部分。預設為關閉。
create-recovery-hint-configured = 讓「修復」可以逐位元組重建壓縮檔中損毀的部分。預設值為 { $amount }，來自設定。
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (第 { $version } 版)
convert-keep-ways = 保留誰可以開啟它
convert-keep-ways-count = { $count ->
   *[other] 保留誰可以開啟它：其 { $count } 個解除鎖定方式
}
create-no-inputs = 請新增要封裝的檔案或資料夾。
create-no-output = 請選擇儲存位置。
convert-drops-encryption-password = { $name } 已加密：請為新的壓縮檔設定密碼，或寫入不含密碼的項目。
convert-drops-encryption-way = { $name } 已加密：請為新的壓縮檔設定解除鎖定方式，或以不加密的方式寫入其項目。
convert-drops-encryption-format = { $name } 已加密，而 { $format } 無法加密：請寫入不含密碼的項目，或選擇其他格式。
create-weaker-zip = Zip 的加密會讓名稱、大小和日期保持可讀，而且猜測其密碼的速度很快。.bhive 會隱藏所有內容，並讓每次猜測都很緩慢。
create-weaker-7z = 7z 的加密不會察覺遭到變更的位元組，而且猜測其密碼的速度較快。.bhive 會隱藏所有內容，並讓每次猜測都很緩慢。
create-use-bhive = 使用 .bhive
inputs-add-files-title = 新增檔案
inputs-add-folders-title = 新增資料夾
inputs-label = 檔案和資料夾
inputs-list = 輸入項目
inputs-empty = 新增檔案或資料夾，或將它們拖放到這裡。
inputs-remove = 移除 { $name }
convert-title = 轉換 { $name }
convert = 轉換
create = 建立
create-instead = 檔案會改為放入新的壓縮檔。
convert-source = 來源
create-save-as = 儲存為
create-level = 等級
create-solid = 將檔案一起壓縮：檔案較小，但讀取單一檔案較慢
create-threads-hint = 留空會使用設定檔中的設定；0 表示每個核心一個。
create-password-hint = 留空表示不加密。
create-zipcrypto = ZipCrypto（強度弱，用於舊工具）
create-encrypt-names = 同時加密檔案名稱
convert-who-can-open = 誰可以開啟它
convert-keeps-ways-hint = 新的壓縮檔可用與 { $name } 相同的方式開啟。之後可在「誰可以開啟此壓縮檔」中變更。
convert-new-ways = 新的解除鎖定方式，於下方選擇
convert-decrypt = 寫入 { $name } 的已加密項目時不使用密碼
convert-or-password = 或在上方為新的壓縮檔設定密碼。
convert-or-way = 或在上方為新的壓縮檔設定解除鎖定方式。
convert-cant-encrypt = { $format } 無法加密。
create-volumes = 分割為多個檔案
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = 大小，例如 100m、4g 或 700MB。留空表示單一檔案。
create-volumes-none = 無
create-exclude = 排除
create-exclude-hint = 每行一個模式，例如 *.tmp 或 node_modules。

job-adding-to = 新增至 { $name }
job-checking = 檢查 { $name }
job-updating = 更新 { $name }

## Adding files to an archive.

edit-overwrite-ask = 每次詢問
edit-overwrite-always = 取代壓縮檔中的項目
edit-overwrite-newer = 檔案較新時取代
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = 保留兩者，將新的檔案新增為「名稱 (1)」
edit-overwrite-never = 略過該檔案
add-no-inputs = 請新增要放入的檔案或資料夾。
add-password-names = 請輸入壓縮檔的密碼：其名稱已加密。
add-password-new = 請為新檔案輸入密碼，或不加密它們。
add-names-encrypted-hint = 壓縮檔的名稱已加密，因此新檔案會使用其密碼。
add-unencrypted-hint = 新檔案會以未加密的方式放入，與已加密的檔案並存。
add-encrypt = 加密新檔案
add-title = 新增至 { $name }
add = 新增
add-into = 放入資料夾
add-into-hint = 壓縮檔內的資料夾；留空表示最上層。若該資料夾不存在，則會建立。
add-into-top = 壓縮檔的最上層
add-already-there = 已存在時
add-already-there-hint = 當壓縮檔中已有與檔案路徑相同的項目時。
add-method-hint = 適用於新檔案。
add-level-whole = 整個壓縮檔會以此等級重新壓縮。
add-level-own = 壓縮檔本身的等級：{ $level }。
add-protection = 保護
add-protection-hint = 新檔案會與其餘檔案一樣加密，並可用相同的解除鎖定方式開啟。若要變更誰可以開啟它，請使用「誰可以開啟此壓縮檔」。
add-drops-signatures = { $count ->
   *[other] 新增會變更其內容，因此它的 { $count } 個簽章會被捨棄。請在這裡重新簽署。
}
add-sign-hint = 檔案放入後簽署壓縮檔。

## Updating an archive from a folder.

update-title = 從資料夾更新 { $name }
update-no-folder = 請選擇用來更新它的資料夾。
update-nothing = 沒有需要更新的內容：壓縮檔與資料夾一致。
update-new = 新檔案
update-changed = 已變更
update-unchanged = 未變更
update-gone = 已不存在
update-description = 新檔案會放入，已變更的檔案會被取代。壓縮檔的其餘部分不受影響。
update = 更新
update-folder = 資料夾
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = 其檔案位於壓縮檔中的 { $path }/ 之下，與「新增資料夾」儲存的方式相同。
update-folder-placeholder = 磁碟上的資料夾
update-into-hint = 先前新增此資料夾時，它在壓縮檔內所放入的資料夾；留空表示最上層。
update-changes = 變更
update-remove = 移除已不存在的檔案
update-content = 比較內容（較慢）
update-content-hint = 位元組不同的檔案視為已變更。
update-time-hint = 大小或修改時間不同的檔案視為已變更。
update-protection-hint = 新檔案會與其餘檔案一樣加密，並可用相同的解除鎖定方式開啟。
update-drops-signatures = { $count ->
   *[other] 更新會變更其內容，因此它的 { $count } 個簽章會被捨棄。請在這裡重新簽署。
}
update-sign-hint = 更新後簽署壓縮檔。
update-plan = 將變更的內容
update-checking = 正在檢查 { $name }…
update-more = { $count ->
   *[other] 另有 { $count } 項變更
}

job-deleting-from = 從 { $name } 刪除
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = 在 { $name } 中重新命名 { $what }

sign-again-deleting = 刪除項目後，其簽章已被捨棄。要重新簽署嗎？
sign-again-renaming = 重新命名項目後，其簽章已被捨棄。要重新簽署嗎？
delete-cant-undo = 此動作無法復原。
rename-question = 要將 { $from } 重新命名為 { $to } 嗎？
rename-new-name = { $name } 的新名稱

## A file opened from an archive and changed in its app.

changed-title = { $name } 已變更
changed-question = 要在 { $name } 中更新它嗎？

## A program opened from an archive.

run-title = 要從 { $archive } 執行 { $name } 嗎？
run-description = 來自壓縮檔的程式可能會損害您的電腦。Windows 會先檢查它，就像檢查下載的檔案一樣。
run = 執行

folders-list = 開啟的資料夾
folders-heading = 以資料夾開啟的壓縮檔
folders-copy-of = { $archive } 的複本
folders-open-name = 開啟 { $name }
folders-open-in-explorer = 在檔案總管中開啟 { $path }
folders-open = 開啟
folders-close-name = 關閉 { $name }
folders-close-hint = 關閉：資料夾會隨之移除
folders-closing-busy = 正在關閉…
folders-offer-title = 以資料夾開啟 { $name }
folders-offer-description = Windows 可以透過其投影檔案系統（一項選用功能）將壓縮檔顯示為資料夾。要啟用它嗎？（Windows 會要求您授與權限。）
folders-extract-instead = 改為解壓縮
folders-turn-on = 啟用
folders-offer-note = 「改為解壓縮」會將壓縮檔的複本放入資料夾：它會佔用磁碟空間，而「關閉」會將其移除。
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Windows 需要先重新啟動
folders-no-projfs-restart = 其投影檔案系統已啟用，在 Windows 重新啟動後，即可將壓縮檔顯示為資料夾。BeeZip 可以改為將 { $name } 的複本解壓縮到資料夾中。
folders-no-projfs-declined-title = 未啟用投影檔案系統
folders-no-projfs-declined = Windows 未取得啟用它的權限。BeeZip 可以改為將 { $name } 的複本解壓縮到資料夾中。
folders-no-projfs-unsupported-title = 此 Windows 無法將壓縮檔顯示為資料夾
folders-no-projfs-unsupported = 此處無法使用其投影檔案系統。BeeZip 可以改為將 { $name } 的複本解壓縮到資料夾中。
folders-no-projfs-failed-title = 無法使用投影檔案系統
folders-no-projfs-failed = BeeZip 可以改為將 { $name } 的複本解壓縮到資料夾中。
folders-copy-note = 複本會佔用磁碟空間，而「關閉」會將其移除。
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = 壓縮檔
folders-move-title = 將 { $name } 中的檔案移至
folders-close-question = 要關閉 { $name } 嗎？
folders-keep = 保留
folders-put = 放入壓縮檔
folders-move = 移動…
folders-your-files = 您的檔案
folders-more = { $count ->
   *[other] 還有 { $count } 個
}
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
   *[other] 「保留」會將檔案放入資料夾旁的「{ $folder }」。「移動…」會將檔案放入您選擇的資料夾。
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
       *[other] 「放入壓縮檔」會將檔案放入 { $archive }，並從中移除已從資料夾刪除的項目。
    }
   *[no] { $count ->
       *[other] 「放入壓縮檔」會將檔案放入 { $archive }。
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = 留空表示不設定密碼。
password-hide = 隱藏密碼
password-show = 顯示密碼
password-suggest = 建議密碼
password-suggest-hint = 六個隨機單字：約 77 位元
password-cost = 猜測成本
password-cost-standard = 標準：開啟約需 0.3 秒，需要 1 GB 記憶體
password-cost-strong = 強：開啟約需 1 秒，需要 2 GB 記憶體
filter-certificates = 憑證
filter-certificates-with-keys = 含金鑰的憑證
recipients-pick-title = 加密給憑證
recipients-label = 人員和金鑰
recipients-hint = 加密給某人的公開金鑰或憑證：對方會以其私密金鑰開啟它。
recipients-chips = 已加密給
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… 或 age1pq1…，或連絡人的名稱
recipients-input = 公開金鑰或連絡人
recipients-add-contact = 新增連絡人
recipients-add-contact-option = 新增連絡人…
recipients-add-certificate = 新增憑證
recipients-add-certificate-option = 新增憑證…
certificate-file = 憑證檔案…
protection-recovery-key = 建立復原金鑰：在其他方式都失效時可開啟它的 48 位數，只顯示一次
protection-this-pc = 允許本機開啟它，使用儲存在其 TPM 中、永遠不會離開的金鑰
protection-pin = 本機的 PIN
protection-pin-placeholder = PIN（選用）
protection-pin-hint = TPM 會防止 PIN 遭到猜測。若沒有 PIN，任何以您的身分登入這部電腦的人都能開啟它。
protection-security-key = 允許安全性金鑰開啟它：Windows 會要求您觸碰金鑰
protection-windows-hello = 允許 Windows Hello 開啟它：使用您的臉部、指紋或其 PIN，僅限這部電腦
sign-with-pick-title = 使用憑證檔案簽署
sign-with = 簽署身分
sign-with-hint = 簽章可顯示是誰製作了它，以及其中的內容自此之後沒有任何變更。
sign-with-chips = 已選取的簽署身分
sign-with-none = 沒有簽署金鑰：請在「設定」中建立
sign-with-dont = 不簽署
sign-with-add = 新增簽署者…

job-reading-who-can-open = 讀取誰可以開啟 { $name }
job-removing-way = 從 { $name } 移除解除鎖定方式
job-adding-ways = 將解除鎖定方式新增至 { $name }
job-new-key = 為 { $name } 建立新金鑰

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }：{ $label }
new-key-title = 建立新金鑰
new-key-description = 每個檔案都會以新金鑰重新密封，且每個解除鎖定方式都會重建，因此保留舊金鑰的人將無法開啟之後的版本。
new-key-recipients = 要重建這些人員的解除鎖定方式嗎？壓縮檔記載了他們是誰，但任何持有其金鑰的人都可能已變更該資訊：請檢查每個金鑰或憑證。
new-key-recipients-list = 收件者
new-key-recipient-own = { $way }，您的金鑰 { $name }
new-key-recipient-contact = { $way }，您的連絡人 { $name }
new-key-certificate = 此處只知道憑證的主體，如壓縮檔所記載：重建之前，請先與其擁有者確認。
new-key-password-hint = { $count ->
    [1] 請再次輸入其密碼，或輸入新密碼：舊密碼無法讀回。留空即可移除密碼。
   *[other] 請再次輸入其密碼，或輸入新密碼：舊密碼無法讀回。新金鑰只會有一個密碼（目前有 { $count } 個）。留空即可移除密碼。
}
new-key-recovery-key = 復原金鑰會換成新的金鑰，只顯示一次：舊的復原金鑰將停止運作。
new-key-security-key = 每個安全性金鑰都需要觸碰一次。
new-key-windows-hello = Windows Hello 會要求使用您的臉部、指紋或其 PIN。
new-key-this-pc = 本機可能會要求輸入其 PIN。
new-key-keep-portable = 請至少保留一個可在其他電腦上使用的解除鎖定方式。
who-remove-question = 要從 { $name } 移除 { $way } 嗎？
who-remove-body = 它將無法再開啟此壓縮檔。先前開啟過它的人可能已保留其金鑰：建立新金鑰可將他們排除在之後的版本之外。
remove = 移除
who-title = 誰可以開啟 { $name }
who-new-key-hint = 以新金鑰密封所有內容
who-new-key = 新金鑰…
who-add-to-archive = 新增至壓縮檔
who-add-way = 新增解除鎖定方式…
who-reading = 正在讀取…
who-ways = 解除鎖定方式
who-your-key = （您的金鑰 { $name }）
who-contact = （連絡人 { $name }）
who-this-pc-only = 僅限這部電腦。
who-post-quantum = 後量子。
who-classic = 傳統：量子電腦可能可以開啟它。
who-last-stays = 最後一個可在其他電腦上使用的解除鎖定方式會保留
who-resists-quantum = 可抵禦量子電腦：每個解除鎖定方式都是後量子的。
who-doesnt-resist-quantum = 無法抵禦量子電腦：部分解除鎖定方式使用傳統金鑰。
who-removing-note = 移除解除鎖定方式並不等於收回它：先前開啟過此壓縮檔的人可能已保留其金鑰。建立新金鑰可將他們排除在之後的版本之外。
who-add-password = 新增密碼
who-add-password-hint = 留空表示不新增密碼。

## Unlocking an encrypted .bhive.

unlock-use-security-key = 使用安全性金鑰或 Windows Hello
unlock-use-this-pc = 使用本機或您的憑證
unlock-use-certificate = 使用您的憑證
unlock-use-key = 使用您的金鑰
unlock-use-password = 使用密碼
unlock-use-recovery-key = 使用復原金鑰
unlock-note-security-key = Windows 會要求觸碰、PIN 或您的臉部。
unlock-note-pin = Windows 可能會要求輸入 PIN。
unlock-with-this-pc = 以本機解除鎖定
unlock-pin-warning = 輸入錯誤的 PIN 數次後，Windows 會封鎖 TPM 數小時。如果您不確定，請改用其他方式開啟。
unlock = 解除鎖定
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }：此壓縮檔已加密。
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = 無法開啟：{ $reason }
unlock-failed = 無法開啟。請再試一次，或使用其他解除鎖定方式。
unlock-recovery-key-hint = 48 位數，分成 8 組，每組 6 位數。
unlock-here = 在這部電腦上
unlock-elsewhere = 其他解除鎖定方式
unlock-not-here = { $way }：不在這部電腦上
unlock-this-job = BeeZip 只會在此工作中使用您輸入的內容，且絕不會儲存。

job-signing = 簽署 { $name }
job-removing-signatures = 從 { $name } 移除簽章

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = { $name } 的 BeeZip 復原金鑰
recovery-key-sheet-opens = 在其他所有解除鎖定方式都失效時，它可以開啟 { $path }。
recovery-key-sheet-keep-away = 任何擁有它的人都能開啟此壓縮檔：請將它存放在安全的地方，並與壓縮檔分開存放。
recovery-key-sheet-keep = 任何擁有它的人都能開啟此壓縮檔：請將它存放在安全的地方。
recovery-key-copied = 已複製。在複製其他內容之前，請先將它貼到安全的地方。
recovery-key-no-clipboard = 無法存取剪貼簿。請選取金鑰並複製。
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } 復原金鑰.txt
recovery-key-saved = 已儲存至 { $path }。請將檔案存放在壓縮檔所在位置以外的地方。
recovery-key-saving = 儲存復原金鑰
recovery-key-printed = 已傳送至印表機。請將該頁存放在安全的地方。
recovery-key-title = 您的復原金鑰
recovery-key-description = 在其他所有解除鎖定方式都失效時，它可以開啟 { $name }。BeeZip 只會顯示這一次，且不會保留它。
recovery-key-copy = 複製
recovery-key-save = 儲存…
recovery-key-print = 列印…
recovery-key-keep-hint = 任何擁有它的人都能開啟此壓縮檔。請將它與壓縮檔分開存放：寫在紙上，或存放在密碼管理員中。
recovery-key-noted = 我已經記下來了

## Signing a .bhive.

sign-title = 簽署 { $name }
sign-description = 簽章可顯示是誰製作了其中的內容，以及內容自此之後沒有任何變更。變更誰可以開啟它會保留簽章；變更其檔案則會捨棄簽章。
sign = 簽署
sign-its-signatures = 其簽章
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = 移除 { $signer } 的簽章 ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = 您已用下列金鑰簽署過它：{ $names }。

job-adding-contact = 將 { $name } 新增至您的連絡人

## A .bhive's signatures.

signature-status-valid = 有效
signature-status-changed = 不相符：壓縮檔在簽署後已變更
signature-status-unknown-algorithm = 無法檢查：BeeZip 不認識的演算法
signature-status-not-checked = 無法檢查
contact-added = { $name } 已成為連絡人
contact-added-body = 從現在起，其簽章會顯示其名稱。
contact-adding = 新增連絡人
contact-name = 連絡人的名稱
contact-name-placeholder = 對方的名稱
contact-add = 新增至連絡人
signature-check-certificate = 系統不信任此憑證。在新增對方之前，請透過電話或當面與簽署者核對其指紋 { $fingerprint }。
signature-check-fingerprint = 在新增對方之前，請透過電話或當面與簽署者核對指紋。
signatures-title = { $name } 上的簽章
signature-signed-by = 簽署者
signature-certificate-for = 憑證對象
signature-as-certificate-says = { $subject }，如憑證所記載
signature-status = 狀態
signature-known = 已知
signature-not-known = 否：不是您的金鑰、連絡人的金鑰，也不是系統信任的憑證
signature-fingerprint = 指紋
signature-certificate-fingerprint = 憑證的指紋
signature-issued-by = 簽發者
signature-algorithm = 演算法
signature-algorithm-post-quantum = { $name }，後量子
signature-signed-at = 簽署時間
signature-claimed = { $time }，由簽署者聲明：未經證明
signature-note = 附註
# { $note } comes from the engine, in English.
signature-cant-add = 無法將它新增至您的連絡人：{ $note }。
signature-untrusted = 系統不信任此憑證。在信任對方簽署的內容之前，請先與簽署者核對指紋。
signature = 簽章
signature-line-certificate-for = { $subject } 的憑證
signature-details = 詳細資料…

job-adding-recovery-data = 將復原資料新增至 { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = { $name } 似乎已損毀。其復原資料或許可以修補它。
damage-looks-because = { $name } 似乎已損毀：{ $message }。其復原資料或許可以修補它。
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }：{ $line }
damage-line-more = { $name }：{ $line }{ $more }
damage-lost = 無法修補的部分已遺失：{ $message }。
damage-reads-in-full = 每個項目仍可完整讀取。
damage-uncovered = { $name } 在其復原資料未涵蓋的位置有損毀。
damage-uncovered-because = { $name } 在其復原資料未涵蓋的位置有損毀：{ $message }。
damage = 損毀
repair-button = 修復…
damage-has-recovery-data = 它有復原資料，或許可以修補它。
recovery-remove-question = 要從 { $name } 移除復原資料嗎？
recovery-remove-body = BeeZip 會重新寫入此壓縮檔並去除復原資料，與精簡時相同。之後「修復」將無法修補其損毀。
recovery-none = 無
recovery-add-button = 新增復原資料…
recovery-remove-hint = 重新寫入壓縮檔，並去除其復原資料
recovery-remove-button = 移除…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = 它{ $mends }；{ $before } → { $after }。
recovery-added = 已將復原資料新增至 { $name }
recovery-add-title = 將復原資料新增至 { $name }
recovery-add-description = 復原資料讓「修復」可以逐位元組重建壓縮檔中損毀的部分。它會新增在檔案結尾，因此不需要密碼、會保留簽章，也不會新增版本。
recovery-adding = 正在新增…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = 它目前已有復原資料：{ $line }。您新增的復原資料會涵蓋整個壓縮檔；現有的復原資料會保留，直到壓縮檔精簡為止。
recovery-amount = 數量
recovery-amount-hint = 佔壓縮檔大小的比例。越多就能修補越多損毀，也會讓檔案增加同樣多的大小。

## Repairing a damaged .bhive.

repair-no-file = 請選擇要寫入的檔案。
repair-same-file = 請選擇其他檔案，或就地修補。
repair-lost = { $count ->
   *[other] { $count } 個部分的損毀超出復原資料可修補的範圍，已保持原狀：在這些位置有位元組的檔案將無法讀取。
}
repair-cut-short = 它的一次編輯曾經中斷：修補後的壓縮檔會截回到第 { $version } 版，也就是最後一個完整的版本 ({ $before } → { $after })。
repair-nothing-mended = { $name } 中沒有任何內容可以修補。
repair-nothing-needed = { $name } 中沒有任何內容需要修補。
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = 已逐位元組重建 { $rebuilt }。
repair-mended-where-it-is = 已就地修補 { $name }。
repair-title = 修復 { $name }
repair-showing = 正在顯示修補後的壓縮檔
repair-open-it = 開啟它
repair-mended-archive-label = 修補後的壓縮檔：
repair-description = BeeZip 會根據壓縮檔的復原資料檢查它，並逐位元組重建損毀的部分。
repair-repairing = 正在修復…
repair = 修復
repair-mended-archive = 修補後的壓縮檔
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = 放在其旁邊，名稱為 { $name }
repair-to-file = 寫入另一個檔案
repair-the-mended-archive = 修補後的壓縮檔
repair-in-place = 就地覆寫 { $name }
repair-failing-disk = 在故障中的磁碟上，於其他位置建立新檔案比較安全。

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = 已取消。已移除它開始寫入的檔案。
job-cancelled = 已取消。
# A line in a job's copied log.
job-log-warning = 警告：{ $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text }（{ $notes }）
# A line and the archive's size before and after.
summary-sizes = { $text }；{ $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }。{ $more }
edit-would-change = { $count ->
   *[other] 將變更 { $name } 中的 { $count } 個項目
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {"，"}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"；"}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
   *[other] 已新增 { $count } 個檔案
}
edit-replaced = { $count ->
   *[other] 已取代 { $count } 個項目
}
edit-removed = { $count ->
   *[other] 已移除 { $count } 個項目
}
edit-renamed = { $count ->
   *[other] 已重新命名 { $count } 個項目
}
# The last part was added files.
edit-done-to = { $name }：{ $parts }
# The last part was replaced or renamed entries.
edit-done-in = { $name }：{ $parts }
# The last part was removed entries.
edit-done-from = { $name }：{ $parts }
edit-nothing = { $name } 中沒有任何變更
edit-unchanged = { $count ->
   *[other] { $count } 個檔案未變更
}
edit-in-place = 已就地儲存
edit-copied = { $count ->
   *[other] { $count } 個項目已原樣複製
}
edit-recompressed = { $count ->
   *[other] { $count } 個項目已重新壓縮
}
edit-skipped = { $count ->
   *[other] 已略過 { $count } 個檔案
}
edit-unencrypted = { $count ->
   *[other] { $count } 個新檔案未加密
}
summary-volumes = { $count ->
   *[other] { $count } 個分割檔
}
summary-extract-would = { $count ->
   *[other] 將解壓縮 { $count } 個項目到 { $dest }
}
summary-skipped = 已略過 { $count } 個
summary-renamed = 已重新命名 { $count } 個
summary-extracted = { $count ->
   *[other] 已將 { $count } 個檔案 ({ $size }) 解壓縮到 { $dest }
}
summary-create-would = { $count ->
   *[other] 將新增 { $count } 個項目
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
   *[other] 已寫入 { $what }：{ $count } 個檔案，{ $before } 壓縮為 { $after } ({ $ratio })
}
summary-tested = { $count ->
   *[other] 項目皆正常：共 { $count } 個（已讀取 { $size }）
}
summary-versions = { $count ->
   *[other] { $count } 個版本
}
summary-versions-cut-short = { $count ->
   *[other] { $count } 個版本；最後一次編輯已中斷
}
summary-compacted = { $count ->
   *[other] 已精簡 { $name }，保留 { $count } 個版本
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = 已將復原資料新增至 { $name }：它{ $mends }
summary-convert-would = { $count ->
   *[other] 將寫入 { $count } 個項目
}
summary-converted = { $count ->
   *[other] 已寫入 { $what }：{ $count } 個檔案，{ $before } → { $after }
}
summary-converted-left-out = { $count ->
   *[other] { $text }；已排除 { $count } 個該格式無法容納的項目
}
summary-opened = 已開啟 { $path }
summary-wrote = 已寫入 { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
       *[other] { $count } 個解除鎖定方式，全部都是後量子的
    }
    [some] { $count ->
       *[other] { $count } 個解除鎖定方式，其中部分是傳統方式
    }
   *[none] { $count ->
       *[other] { $count } 個解除鎖定方式
    }
}
summary-signatures = { $count ->
    [0] 目前沒有簽章
   *[other] 目前有 { $count } 個簽章
}
summary-folders = { $count ->
   *[other] 已開啟 { $count } 個資料夾
}
summary-projfs-on = Windows 投影檔案系統：已啟用
summary-projfs-off = Windows 投影檔案系統：已關閉
summary-projfs-restart_needed = Windows 投影檔案系統：Windows 重新啟動後啟用
summary-projfs-unsupported = Windows 投影檔案系統：此處無法使用
summary-enabled-on = 已啟用 Windows 投影檔案系統
summary-enabled-restart_needed = 已啟用 Windows 投影檔案系統：Windows 重新啟動後即可運作
summary-enabled-declined = 未啟用 Windows 投影檔案系統：Windows 未取得權限
summary-key-made = 已建立 { $name } ({ $fingerprint })
summary-key-added = 已新增 { $name } ({ $fingerprint })
summary-key-deleted = 已刪除 { $name }
summary-key-exported = 已匯出金鑰
summary-keys = { $count ->
   *[other] { $count } 個金鑰
}
summary-certificates = { $count ->
   *[other] { $count } 個憑證
}
job-no-clipboard = 無法存取剪貼簿
job-no-clipboard-body = 請改為選取工作的文字並複製。
job-copy-hint = 複製工作的標題、結果和記錄
job-copied = 已複製
job-progress-bytes = { $done } / { $total }
job-progress-entries = { $count ->
   *[other] { $done } / { $count } 個項目
}
job-progress-entries-done = { $count ->
   *[other] { $count } 個項目
}
job-not-done = 未完成
job-hide-log = 隱藏記錄
job-log = 記錄 ({ $count })
job-show-report = 顯示報告
job-log-label = { $title }：記錄
job-log-more = { $count ->
   *[other] 還有 { $count } 行：「複製」會複製完整的記錄。
}
jobs-none = 沒有工作
jobs-finished = { $count ->
   *[other] { $count } 個已完成的工作
}
jobs-running = { $count ->
   *[other] { $count } 個工作正在執行
}
jobs = 工作
jobs-resize = 調整工作區的大小
jobs-clear = 清除已完成的工作
jobs-hide = 隱藏
jobs-show = 顯示
jobs-list = 工作清單

## The report of an extraction that met unsafe entries.

report-title = 未依原樣解壓縮的項目
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }：{ $error }
report-skipped = 已略過 ({ $count })
report-renamed = 已重新命名 ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = 已改名為
report-empty = 報告是空的。

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line }未寫入任何內容。無法修補的部分已遺失；解壓縮仍可取出損毀未影響到的每個檔案。
job-window-not-extracted = 未解壓縮：它在簽署後已變更。
job-window-changed-title = { $name } 在簽署後已變更
job-window-dont-extract = 不要解壓縮
job-window-extract-anyway = 仍要解壓縮
job-window-changed-warning = 您解壓縮的內容可能不是簽署者所製作的內容。
job-window-already-there = { $name } 已存在
job-window-skip = 略過
job-window-keep-both = 保留兩者
job-window-replace = 取代
job-window-add-to-it = 新增至此壓縮檔
job-window-add-to-it-hint = 「新增至此壓縮檔」會將檔案新增至現有的壓縮檔，遇到其中已有的檔案時會詢問您。
job-window-keep-both-hint = 「保留兩者」會在其旁邊寫入 { $name }。
# How long a job has left: "2 min left".
job-time-left = 剩餘 { $time }
job-window-open-folder = 開啟資料夾
job-window-skipped = 已略過：壓縮檔維持原狀。
job-window-done = 完成
job-window-cancelled = 已取消
job-window-failed = { $title }：失敗
job-window-some-failed = 已完成，但 { $count } 個中有 { $failed } 個失敗
# Which step runs: "2 of 3".
job-window-position = 第 { $position } 項，共 { $count } 項
job-window-results = 結果

## Password and overwrite prompts.

password-needed = 需要密碼
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }：「{ $name }」已加密。
password-this-job = BeeZip 只會在此工作中使用它，且絕不會儲存。
overwrite-Replace = 取代
overwrite-ReplaceAll = 全部取代
overwrite-Skip = 略過
overwrite-SkipAll = 全部略過
overwrite-Rename = 保留兩者
overwrite-already-in = { $name } 已在 { $archive } 中
overwrite-exists = 已有同名的檔案
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = 「取代」會將新檔案放在其位置；「保留兩者」會以新名稱新增它，例如「名稱 (1).txt」。
overwrite-extracting-hint = 「保留兩者」會以新名稱解壓縮它，例如「名稱 (1).txt」。

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = 全部
bench-cell-all-threads = { $cell }，所有執行緒
bench-cell-threads = { $count ->
   *[other] { $cell }，{ $count } 個執行緒
}
bench-mbps = { $speed } MB/秒
bench-seconds = { $seconds } 秒
bench-speed-across = 顯示的速度
bench-compression-speed = 壓縮速度
bench-decompression-speed = 解壓縮速度
bench-codecs = 編解碼器
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 個執行緒 · ■ 部分執行緒 · ◆ 所有執行緒
bench-empty = 每個測試項目完成後都會顯示在這裡。
bench-axis-compression = 壓縮速度，MB/秒（對數刻度）
bench-axis-decompression = 解壓縮速度，MB/秒（對數刻度）
bench-axis-size = 壓縮後的大小（越小越高）
bench-tip-size = 原始大小的 { $percent } ({ $size })
bench-tip-compressing = 壓縮：{ $speed }，使用 { $memory } 記憶體
bench-tip-decompressing = 解壓縮：{ $speed }，使用 { $memory } 記憶體
bench-results = 效能測試結果
bench-codec = 編解碼器
bench-compressing = 壓縮
bench-decompressing = 解壓縮
bench-memory-compressing = 壓縮時的記憶體
bench-memory-decompressing = 解壓縮時的記憶體
bench-time = 時間
# { $error } comes from the engine, in English.
bench-cell-failed = 失敗：{ $error }
bench-grid-default = 常用的編解碼器和等級（約 10 秒）
bench-grid-full = 所有編解碼器的所有等級（數分鐘）
bench-grid-threads = zstd 和 xz 使用 1、4 個及所有執行緒（64 MB，約一分鐘）
bench = 效能測試
bench-pick-title = 以檔案進行效能測試
bench-description = 每個編解碼器都會在記憶體中壓縮和解壓縮一份樣本。不會寫入任何內容。
bench-sample = 樣本
bench-sample-own = BeeZip 內建：8 MB 的文字、JSON、程式碼、二進位表格和隨機位元組
bench-sample-file = 一個檔案，從中平均讀取 16 個片段
bench-file = 檔案
bench-cells-label = 測試項目
bench-cancelled = { $cells ->
   *[other] 已在完成 { $cells } 個測試項目、{ $secs } 秒後取消。
}
bench-done = { $cells ->
   *[other] 在 { $cpus } 個邏輯處理器上，於 { $secs } 秒內完成 { $cells } 個測試項目。
}
bench-failed = { $count ->
   *[other] { $count } 個失敗。
}
bench-cell-of = 第 { $cell } 項，共 { $count } 項：{ $current }
bench-preparing = 正在準備樣本…

## About BeeZip, and the update banner.

about-notices-failed = 無法載入聲明。THIRD_PARTY_NOTICES.md 位於 BeeZip.exe 旁邊。
about-loading = 正在載入…
about-checking = 正在檢查…
about-up-to-date = BeeZip { $version } 是最新版本。
about-available-download = 已有 BeeZip { $version } 可用：索引標籤下方的橫幅可下載它。
about-available-install = 已有 BeeZip { $version } 可用：索引標籤下方的橫幅可安裝它。
about-store = Microsoft Store 會讓此 BeeZip 複本保持在最新狀態。
about-check = 檢查更新
about-update-check = 更新檢查
about-title = 關於 BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }，{ $platform }，{ $profile } 組建。
about-version-commit = BeeZip { $version }，{ $platform }，{ $profile } 組建，認可 { $commit }。
about-license = 依據 MIT 或 Apache-2.0 授權，由您選擇。
about-formats = 格式
about-read = 讀取
about-encrypt = 加密
about-codecs = 編解碼器：{ $codecs }。每種格式都可分割成多個檔案（「a.zip.001」…），而分割壓縮檔可從其任一部分開啟。
about-notices = 協力廠商聲明
update-downloading-share = 正在下載… { $share }
update-downloading = 正在下載…
update-waiting = { $count ->
   *[other] 正在等待 { $count } 個工作完成…
}
update-installing = 正在安裝；BeeZip 將會重新啟動…
update-available = 已有 BeeZip { $version } 可用。
update-whats-new = 新功能
update-download = 下載
update-when-jobs-finish = 工作完成時更新
update-and-restart = 更新並重新啟動

## Copy as CLI.

cli-no-clipboard = 無法存取剪貼簿。請選取上方的命令列並複製。
cli-copy-hint = 複製執行相同動作的 beezip 命令
cli-copy = 複製為 CLI 命令
cli-password-left-out = 已省略密碼；命令會要求您輸入。

## The preview pane.

preview-too-big = 此影像超過 16 MB，太大而無法預覽。請將它解壓縮後再開啟。
preview-cancelled = 已取消預覽。
preview-first-64k = 顯示前 64 KB。
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = 部分位元組不是 UTF-8，會顯示為 �。
preview-load-more = 載入更多
preview-sha256-no-clipboard = 請改為選取 SHA-256 並複製。
preview-copy-sha256 = 複製 SHA-256
preview-copy-sha256-hint = 複製檔案的 SHA-256
preview-select = 選取檔案即可預覽。
preview-solid = 此壓縮檔為固實壓縮：預覽檔案時，需要解碼其區塊中儲存在它之前的所有內容，這可能需要一些時間。
preview-files = 預覽檔案

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = 命令
palette-placeholder = 輸入命令或動作…
palette-no-match = 沒有相符的命令。
# The list of what matches what was typed, for screen readers.
palette-matches = 建議
form-no-arguments = 此命令不需要引數。
form-choose = 選擇…
form-default = 預設
form-one-per-line = 每行一個

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label }（按兩下可還原預設寬度）
splitter-hint-height = { $label }（按兩下可還原預設高度）

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = 開啟壓縮檔，後量子 (age1pq1…)
key-kind-classic = 開啟壓縮檔，傳統 (age1…)，用於較舊的 age 工具
key-kind-signing = 簽署壓縮檔 (bzsig1…)
key-kind-short-post-quantum = 開啟壓縮檔，後量子
key-kind-short-classic = 開啟壓縮檔，傳統
key-kind-short-signing = 簽署壓縮檔
key-kind-short-certificate = 憑證
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }，由 { $issuer } 簽發
contact-certificate-self = { $who }，自我簽署
contact-certificate-until = { $text }，有效期限至 { $day }
contact-certificate-expired = { $text }，已於 { $day } 過期
keys-sealed-windows = 私密金鑰由 Windows 為您的帳戶密封保存，除非您備份它們，否則永遠不會離開這部電腦。
keys-sealed-macos = 私密金鑰保存在您的登入鑰匙圈中，除非您備份它們，否則永遠不會離開這部 Mac。
keys-sealed-other = 私密金鑰保存在只有您可以讀取的檔案中，與 age 和 ssh 保存其金鑰的方式相同。
keys-no-clipboard-body = 請按一下視窗，然後再試一次。
keys-backup-title = 備份 { $name }
keys-backup-description = 任何擁有它的人，都能開啟該金鑰所能開啟的內容，或以您的身分簽署。請將它離線存放在安全的地方。
keys-private-copied = 已複製私密金鑰
keys-certificate-copied = 已複製 { $name } 的憑證
keys-public-copied = 已複製 { $name } 的公開金鑰
keys-show-private-question = 要顯示 { $name } 的私密金鑰嗎？
keys-show-private-body = { $signing ->
    [yes] 任何擁有它的人，都能開啟它所能開啟的內容，或以您的身分簽署。
   *[no] 任何擁有它的人，都能開啟它所能開啟的內容。
}
keys-show-it = 顯示
keys-delete-own-signing = 您將無法再以此金鑰簽署。
keys-delete-own = 只有此金鑰能開啟的壓縮檔，將無法再開啟。
keys-delete-contact = 您建立壓縮檔時，將不再提供它作為選項。
keys-delete-question = 要刪除 { $name } 嗎？
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }，新增於 { $date }
# { $reason } comes from the system, in English.
keys-refused = 可辨識其簽章；無法將壓縮檔加密給它：{ $reason }
keys-copy-certificate = 複製 { $name } 的憑證
keys-copy-public = 複製 { $name } 的公開金鑰
keys-copy-certificate-hint = 複製憑證 (PEM)
keys-copy-public-hint = 複製公開金鑰以便分享
keys-backup-hint = 顯示私密金鑰以便備份
keys-backup = 備份…
keys-delete-name = 刪除 { $name }
keys-ready = { $name } 已就緒
keys-ready-signing = 請在「簽署身分」下選取它。
keys-ready-share = 分享其公開金鑰，讓其他人可以加密給您。
keys-make = 建立金鑰
keys-name-placeholder = 名稱，例如「工作」
keys-what-for = 用途
keys-make-button = 建立
keys-add = 新增金鑰或憑證
filter-keys-certificates = 金鑰和憑證
keys-one-of-yours = { $name } 是您的金鑰之一
keys-add-hint = 公開金鑰 (age1…、age1pq1…、bzsig1…) 或其他人的憑證 (.cer、.crt、.der、.pem) 會成為連絡人；私密金鑰則會成為您的金鑰。
keys-whose = 擁有者
keys-paste-instead = 改為貼上
keys-key = 金鑰
keys-paste-placeholder = 在此貼上金鑰或憑證
keys-from-file = 從檔案…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = 可以加密給它，也可以用它簽署
certificate-can-encrypt = 可以加密給它
certificate-can-sign = 可以用它簽署
certificate-cant = 無法使用
certificate-key-software = 其私密金鑰位於此處
certificate-key-smart-card = 其私密金鑰位於智慧卡上
certificate-key-tpm = 其私密金鑰位於 TPM 中
certificate-key-file = 其私密金鑰位於檔案中
certificate-no-key = 此處沒有私密金鑰
certificate-untrusted = 系統不信任
certificate-expired = 已過期
certificates-list-failed = 無法列出憑證：{ $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = 「個人」或「其他人」中沒有可加密或簽署的憑證。
certificates-none-macos = 您的鑰匙圈中沒有可加密或簽署的憑證。
certificates-none-other = 在 Linux 上，憑證來自檔案：請在「人員和金鑰」下選取一個。
certificates-title = 憑證
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = 簽發者：{ $issuer }，{ $algorithm }，有效期限至 { $date }
certificate-line-store = 簽發者：{ $issuer }，{ $algorithm }，有效期限至 { $date }，位於「{ $store }」
certificate-store-other-people = 其他人
certificate-store-personal = 個人
certificate-cant-encrypt = 無法加密：{ $reason }
keys-yours = 您的金鑰
# { $sealed } says where the private keys are kept.
keys-yours-description = 可將壓縮檔加密給它們的金鑰，以及用來簽署壓縮檔的金鑰。{ $sealed }
keys-list-failed = 無法列出您的金鑰：{ $error }
keys-none = 尚無金鑰。
keys-contacts = 連絡人
keys-contacts-description = 其他人的公開金鑰和憑證，依名稱列出，用於加密給他們，以及辨識他們的簽章。
keys-no-contacts = 尚無連絡人。
certificates-description = 系統中可以加密或簽署壓縮檔的憑證。

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = 路徑以 .. 跳出目的地
skip-reason-outside-dest = 指向目的地之外
skip-reason-links-disabled = 已停用連結
skip-reason-link-outside = 連結指向目的地之外
skip-reason-link-target-missing = 連結目標不存在
skip-reason-invalid-path = 路徑無效
skip-reason-unsupported = 不支援
skip-reason-unreadable = 無法讀取
skip-reason-exists = 已存在
skip-reason-not-newer = 現有檔案不比它舊
skip-reason-blocked = 已封鎖
skip-reason-link-failed = 無法建立連結
