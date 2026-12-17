# BeeZip's app, in Simplified Chinese (zh-Hans).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (zh-Hans): the words this translation uses throughout.
# archive → 压缩包 (as 7-Zip and Bandizip say; a file compressed on its own → 压缩文件)
# entry → 条目 (item → 项)
# file → 文件
# folder → 文件夹
# extract → 解压缩
# compress → 压缩
# add → 添加
# open → 打开
# test → 测试
# convert → 转换
# repair → 修复
# mend → 修补
# recovery data → 恢复数据
# recovery key → 恢复密钥
# password → 密码
# key → 密钥
# public key → 公钥 (private key → 私钥)
# contact → 联系人
# certificate → 证书
# signature / sign → 签名 / 签名 (signer → 签名者)
# encrypt / encrypted → 加密 / 已加密
# unlock → 解锁
# way in → 解锁方式
# overwrite → 覆盖
# skip → 跳过
# job → 任务
# version → 版本
# damaged → 已损坏
# settings → 设置
# preview → 预览
# preview pane → 预览窗格
# right-click menu → 右键菜单
# Explorer → 文件资源管理器
# open as a folder → 作为文件夹打开
# mark of the web → Web 标记 (the setting's name: 下载标记)
# compact → 精简
# cut short (an edit) → 中断; cut back → 回退
# solid → 固实
# volume, part of a split archive → 分卷 (a part of the recovery data → 部分)
# codec → 编解码器
# This PC → 此电脑
# security key → 安全密钥
# fingerprint → 指纹
# post-quantum / classic → 后量子 / 经典
# Projected File System → 投影文件系统
# recipient → 接收者
# you → 你

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip 找不到它。
error-UnsupportedFormat = BeeZip 无法打开此类型的文件。
error-UnsupportedOperation = BeeZip 无法对此压缩包执行该操作。
error-PasswordRequired = 需要密码。
error-WrongPassword = 密码错误。
error-Corrupt = 压缩包已损坏。
error-OutsideSandbox = 该位置不在 BeeZip 此处允许写入的文件夹范围内。
error-KeyRequired = 它已加密，此处没有能打开它的解锁方式。
error-SignatureRequired = 它没有由所要求的签名者签名。
error-Conflict = 目标位置已有同名项。
error-LimitExceeded = 它超出了 BeeZip 的某项限制。
error-Cancelled = 已取消。
error-BackendUnavailable = BeeZip 执行此操作所需的某个组件不可用。
error-Io = 读取或写入文件失败。
error-Unsafe = 部分条目已被排除：解压缩它们不安全。
error-InvalidArgs = BeeZip 收到了它无法执行的请求。
error-Internal = BeeZip 内部出现问题。

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
   *[other] { $count } 个条目已损坏 ({ $what })
}
error-already-exists = `{ $path }` 已存在
# { $dest } is the folder the files went to.
error-unsafe-skipped = 已跳过 { $count } 个不安全的条目；已将 { $files } 个文件解压缩到 { $dest }
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = `{ $entry }` 未解压缩：{ $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }。该压缩包有恢复数据，或许可以修补它：{ $command }
error-recovery-mends = { $error }。它有 { $places } 处损坏 ({ $size })，恢复数据可以修补：{ $command }
error-recovery-mends-itself = { $error }。恢复数据本身有 { $places } 处损坏，恢复数据可以修补：{ $command }
error-recovery-too-much = { $error }。它有 { $places } 处损坏 ({ $size })，超出了恢复数据的修补范围（最多 { $most } 处，或连续 { $run }），因此无法修补
error-recovery-too-much-itself = { $error }。恢复数据本身有 { $places } 处损坏，超出了恢复数据的修补范围（最多 { $most } 处，或连续 { $run }），因此无法修补
error-recovery-no-damage = { $error }。它的恢复数据在其覆盖范围内未发现损坏，因此无法修补此问题

## The welcome screen, shown with no archive open.

welcome-drop-here = 将文件拖放到此处
welcome-drop-to-open = 松开以打开
welcome-intro = 拖放压缩包以浏览其内容，或拖放文件和文件夹以将其打包到新压缩包中。BeeZip 可以读取 zip、7z、RAR、tar 和压缩文件，包括分卷压缩包。
welcome-open = 打开压缩包…
welcome-open-as-folder = 作为文件夹打开…
welcome-open-as-folder-title = 将压缩包显示为任何程序都能使用的文件夹
welcome-new = 新建压缩包…
welcome-settings = 设置
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = 按 Ctrl+K 列出所有命令。

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = 使用 BeeZip 打开压缩包？
default-app-choose = 选择 BeeZip…
default-app-not-now = 暂不
default-app-close = 关闭
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = 在“设置”中 BeeZip 的页面上，Windows 允许你为使用的每种类型分别选择 BeeZip。
default-app-windows-settings = 在“设置”→“应用”→“默认应用”中，Windows 允许你为使用的每种类型分别选择 BeeZip。
default-app-other = BeeZip 将成为打开 zip、7z、tar 及其可读取的其他压缩包的应用。
default-app-macos = BeeZip 将成为打开 zip、7z、tar 及其可读取的其他压缩包的应用。macOS 可能会要求你确认。
default-app-choosing = 正在选择 BeeZip
default-app-another = 其他应用

opening-title = 压缩包的打开方式
opening-description = { $platform ->
    [windows] 文件资源管理器打开每种压缩包所用的应用。
    [macos] 访达打开每种压缩包所用的应用。
   *[other] 你的文件管理器打开每种压缩包所用的应用。
}
opening-now = 当前
opening-checking = 正在检查…
opening-check-failed = 无法检查：{ $error }
opening-unknown = 系统未说明每种类型由哪个应用打开。
opening-windows-asks = 由 Windows 询问
opening-no-app = 无应用
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = 来自 Microsoft Store 的 BeeZip
opening-copy-in = 位于 { $folder } 的 BeeZip
opening-another-copy = BeeZip 的另一个副本
opening-no-types = 尚无类型
opening-not-installed = 此 BeeZip 副本未安装，因此不会更改文件类型。
opening-default-apps = 默认应用
opening-default-apps-title = Windows“设置”中 BeeZip 的页面，可在其中为每种类型选择它
opening-with-beezip = 使用 BeeZip 打开压缩包

## Settings. A `$platform` is windows, macos or linux.

settings-title = 设置
settings-description = 所做的更改会立即保存。
settings-created-later = （在你更改设置时创建）
settings-open-config = 打开 config.toml
settings-opening-config = 正在打开 config.toml
settings-show-in-folder = 在文件夹中显示
settings-showing-config = 正在显示 config.toml
settings-done = 完成
settings-load-failed = 无法读取设置：{ $error }
settings-config-broken = config.toml 无法使用，因此在修复之前，BeeZip 将使用默认设置。如果该文件仍是有效的 TOML，在此处更改任一设置即可修复它。
settings-paths-none = 无

settings-appearance = 外观
settings-theme = 主题
settings-theme-hint = { $platform ->
    [macos] “系统”跟随 macOS 的浅色或深色模式。
    [linux] “系统”跟随系统的浅色或深色模式。
   *[windows] “系统”跟随 Windows 的浅色或深色模式。
}
theme-system = 系统
theme-light = 浅色
theme-dark = 深色

settings-language = 语言
settings-language-system = { $platform ->
    [macos] 与 macOS 相同（{ $name }）
    [linux] 与系统相同（{ $name }）
   *[windows] 与 Windows 相同（{ $name }）
}
settings-language-hint = { $platform ->
    [windows] 应用、其任务窗口、文件资源管理器的菜单和预览窗格。命令行仍使用英语。
   *[other] 应用。命令行仍使用英语。
}
# Shown under the Language setting in every language but English.
settings-language-ai = 由 Claude (AI) 翻译。
settings-language-correct = 建议更正
settings-language-pseudo = 伪语言，用于测试

settings-extracting = 解压缩
settings-extract-overwrite = 文件已存在时
overwrite-ask = 询问
overwrite-always = 替换
overwrite-newer = 压缩包中的副本较新时替换
overwrite-rename = 保留两者，重命名新文件
overwrite-never = 保留现有文件
settings-links = 链接
settings-links-hint = 关闭时，将跳过压缩包中的符号链接和硬链接。
settings-links-check = 创建压缩包中包含的链接
settings-motw = 下载标记
settings-motw-hint = { $platform ->
    [macos] macOS 会在首次打开标记为从 Internet 下载的应用之前对其进行检查。
   *[other] Windows 会在打开标记为从 Internet 下载的文件之前发出警告。
}
settings-motw-all = { $platform ->
    [macos] 像“归档实用工具”一样，在解压缩的文件上保留该标记
   *[other] 像文件资源管理器一样，在解压缩的文件上保留该标记
}
settings-motw-none = 不保留
settings-names = 名称编码
settings-names-hint = 用于压缩包以字节形式存储的名称：不带 UTF-8 标志的 zip，以及 tar。每个选项卡可以单独选择。
settings-threads = 线程
settings-extract-threads-hint = 用于 zip 和 xz。0 表示每个核心一个；1 表示只用一个。

settings-editing = 编辑
settings-editing-description = 通过添加对话框或 beezip add 向压缩包添加文件。
settings-edit-overwrite = 条目已存在时

settings-creating = 创建
settings-create-threads-hint = 0 表示每个核心一个。
settings-recovery = 恢复数据
settings-recovery-hint = 用于通过“新建压缩包”和命令行创建的新 .bhive 压缩包：让“修复”可以逐字节重建损坏的部分。
settings-codec = 单文件编解码器
settings-codec-hint = 未指定编解码器时 beezip compress 使用的编解码器。

settings-levels = 压缩级别
settings-levels-description = { $platform ->
    [windows] 未选择级别时 BeeZip 使用的压缩级别，例如从文件资源管理器的菜单或命令行压缩时。“新建压缩包”和“添加文件”也从此级别开始。级别越低越快；越高则文件越小。在你移动滑块之前，每种格式都保留其自己的默认值。
   *[other] 未选择级别时 BeeZip 使用的压缩级别，例如从命令行压缩时。“新建压缩包”和“添加文件”也从此级别开始。级别越低越快；越高则文件越小。在你移动滑块之前，每种格式都保留其自己的默认值。
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = 适用于 { $what }。
settings-levels-and = { $first }，以及 { $second }
settings-levels-files = { $list } 文件
settings-levels-streams = { $name } 流
settings-levels-archives = { $list } 压缩包
settings-levels-default-of = { $name } 的默认值为 { $level }。
level-default = { $level }（默认）
level-reset = 将 { $name } 恢复为默认值
level-reset-all-title = 恢复默认值
level-reset-title = 恢复为默认值 { $level }

settings-limits = 限制
settings-limits-description = 用于阻止 zip 炸弹和失控的压缩包。留空即可将限制恢复为默认值。
settings-expansion = 膨胀比
settings-expansion-hint = 压缩包允许的最大增长倍数：解压后大小与压缩后大小之比。
settings-entries = 条目数
settings-entries-hint = 压缩包可以包含的最大条目数。
settings-memory = 解码器内存
settings-memory-hint = 以 MiB 为单位，针对每个解码器。
settings-total = 总大小
settings-total-hint = 单个任务最多可解压的数据量，以字节为单位。
settings-unlimited = 无限制

settings-job-windows = 任务窗口
settings-job-windows-description = 文件资源管理器的菜单每单击一次就会打开一个：解压缩到此处、测试压缩包、添加到…
settings-when-done = 完成后
settings-close-when-done = 成功完成且没有跳过或重命名任何内容时关闭窗口

settings-store = Microsoft Store
settings-store-description = Microsoft Store 会使此 BeeZip 副本保持最新。
settings-store-local-cache = 这些设置位于 Microsoft Store 包自己的文件夹中，卸载 BeeZip 时 Windows 会将其删除。
settings-updates = 更新
settings-updates-description = BeeZip 会向 GitHub 查询其最新版本。只有在你单击更新时，才会下载并安装更新。
settings-look-for-updates = 检查更新
settings-updates-check = BeeZip 启动时，每天最多一次

settings-mcp = MCP 服务器
settings-mcp-description = 用于 AI 助手所使用的 beezip mcp。其 --root 和 --read-only 标志优先于这些设置。
settings-mcp-roots = 可写入以下位置
settings-mcp-roots-hint = 每行一个文件夹。如果没有，助手可以读取压缩包，但无法写入任何内容。
settings-read-only = 只读
settings-read-only-check = 仅提供不写入内容的命令

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = 文件资源管理器菜单
explorer-description = BeeZip 在文件资源管理器右键菜单中的项及其预览窗格，适用于你的 Windows 帐户。
explorer-menu = 菜单
explorer-checking = 正在检查…
explorer-only-windows = 文件资源管理器的菜单仅在 Windows 上提供。
explorer-check-failed = 无法检查菜单：{ $error }
explorer-installed-top = 已安装：项位于顶层
explorer-installed-submenu = 已安装：“BeeZip”子菜单
explorer-installed-modern-dev = 已安装：Windows 11 的菜单，作为开发包
explorer-installed-modern = 已安装：Windows 11 的菜单
explorer-from-store = 由 Microsoft Store 包提供
explorer-not-installed = 未安装
explorer-other-store = 还安装了来自 Microsoft Store 的 BeeZip，因此文件资源管理器会显示两个 BeeZip 菜单。请卸载其中一个。
explorer-other-installer = 通过安装程序安装的 BeeZip 或便携版副本也有菜单，因此文件资源管理器会显示两个 BeeZip 菜单。请卸载其中一个，或在其设置中删除它的菜单。
explorer-install-question = 将 BeeZip 添加到文件资源管理器的右键菜单？
explorer-install = 安装
explorer-repair-question = 重新注册 BeeZip 的文件资源管理器菜单？这可以修复已停止工作的菜单。
explorer-repair = 修复
explorer-remove-question = 从文件资源管理器的右键菜单中删除 BeeZip？这些设置会保留，供你再次安装时使用。
explorer-remove = 删除
explorer-cancel = 取消
explorer-layout = 布局
explorer-layout-modern-hint = Windows 11 自己的菜单始终显示子菜单。
explorer-layout-hint = 关闭时，每个项都位于菜单顶层。
explorer-layout-check = 在“BeeZip”子菜单中显示这些项
explorer-items = 项
explorer-items-hint = 压缩包相关的项仅对压缩包显示。
explorer-preview = 预览窗格
explorer-preview-store-hint = 文件资源管理器的预览窗格 (Alt+P) 会列出所选压缩包中的内容。Microsoft Store 包始终提供其预览，因此关闭此项后，预览窗格会显示预览已关闭。
explorer-preview-hint = 文件资源管理器的预览窗格 (Alt+P) 会列出所选压缩包中的内容，即使该类型由其他应用打开。
explorer-preview-check = 在预览窗格中显示压缩包内容
explorer-preview-skipped = { $count ->
   *[other] { $types } 保留其他应用提供的预览。
}
menu-item-open = 使用 BeeZip 打开
menu-item-open-folder = 作为文件夹打开
menu-item-extract-here = 解压缩到此处
menu-item-extract-folder = 解压缩到“a\”
menu-item-extract-to = 解压缩到…
menu-item-test = 测试压缩包
menu-item-close-folder = 关闭（在打开的文件夹上）
menu-item-add-zip = 添加到“a.zip”
menu-item-add-bhive = 添加到“a.bhive”
menu-item-add-7z = 添加到“a.7z”
menu-item-add-tar-zst = 添加到“a.tar.zst”
menu-item-compress-to = 压缩为…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = 使用密码打开此压缩包需要 { $need } GiB 内存，超过此计算机 { $total } GiB 内存的一半。在完成之前，其他程序可能会变慢。
memory-question-ask = 要使用这么多内存吗？
memory-use = 使用
memory-dont = 不打开
update-store = Microsoft Store 会使此 BeeZip 副本保持最新。
update-not-built = 此 BeeZip 内部版本不检查更新。
update-off = 已在“设置”中关闭检查更新。
update-portable = 便携版 BeeZip 不会安装更新：请从横幅中下载新版本。
update-none = 没有可安装的更新：请先检查更新。
# { $error } is the updater's own message, in English.
update-download-failed = 无法下载 { $version } 版更新：{ $error }
update-install-failed = 无法安装 { $version } 版更新：{ $error }

## Sizes, speeds and times (docs/M19.md §3.4). { $n } is already written your language's way.
## Use the unit symbols your language's Windows uses in Explorer (French: o, Ko, Mo).

size-b = { $n } 字节
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB
# A speed: "36.4 MiB/s".
rate = { $size }/s
# How long a job has left, roughly.
duration-seconds = { $s } 秒
duration-minutes = { $m } 分钟
duration-hours = { $h } 小时 { $m } 分钟

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = 主题：{ $theme }
# Beside the theme in use now.
palette-current = 当前

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = 自动：UTF-8，否则使用 Windows 代码页
encoding-utf-8 = UTF-8
encoding-cp437 = DOS，美国 (437)
encoding-cp850 = DOS，西欧 (850)
encoding-cp852 = DOS，中欧 (852)
encoding-cp866 = DOS，西里尔文 (866)
encoding-cp932 = 日语，Shift-JIS (932)
encoding-euc-jp = 日语，EUC-JP
encoding-cp936 = 简体中文，GBK (936)
encoding-gb18030 = 简体中文，GB18030
encoding-cp950 = 繁体中文，Big5 (950)
encoding-cp949 = 韩语 (949)
encoding-cp874 = 泰语 (874)
encoding-cp1250 = Windows，中欧 (1250)
encoding-cp1251 = Windows，西里尔文 (1251)
encoding-cp1252 = Windows，西欧 (1252)
encoding-cp1253 = Windows，希腊语 (1253)
encoding-cp1254 = Windows，土耳其语 (1254)
encoding-cp1255 = Windows，希伯来语 (1255)
encoding-cp1256 = Windows，阿拉伯语 (1256)
encoding-cp1257 = Windows，波罗的海语 (1257)
encoding-cp1258 = Windows，越南语 (1258)
encoding-koi8-r = 西里尔文，KOI8-R
encoding-koi8-u = 西里尔文，KOI8-U
encoding-iso-8859-1 = 西欧 Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = 中欧 Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = 西里尔文 (ISO 8859-5)
encoding-iso-8859-7 = 希腊语 (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = 无法读取 { $name }：{ $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
   *[other] 有 { $count } 个任务正在运行。要取消并退出吗？
}
close-guard-close-question = { $count ->
   *[other] 有 { $count } 个任务正在运行。要取消并关闭吗？
}
close-guard-quit = 取消并退出
close-guard-close = 取消并关闭
close-guard-keep-working = 继续工作

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = 正在读取 { $name }
job-adding = 正在添加 { $name }
job-deleting = 正在删除 { $name }
job-exporting = 正在导出 { $name }
job-making = 正在生成 { $name }

## Buttons many dialogs share.

dialog-done = 完成
dialog-cancel = 取消
dialog-close = 关闭
dialog-browse = 浏览…
dialog-dismiss = 关闭

## A tab's name encoding.

encoding-as-settings = 与设置相同
encoding-hint = 用于压缩包以字节形式存储的名称：不带 UTF-8 标志的 zip，以及 tar。如果名称显示不正确，请选择其他编码。
encoding-title = { $name } 的名称编码
encoding-read-as = 将名称读取为

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = 关
recovery-amount-suggested = { $amount }（建议）
# { $run } is a size: "31.2 MiB".
recovery-mends = { $places ->
   *[other] 最多可修补 { $places } 处损坏，或连续 { $run } 的损坏
}
recovery-mends-each-part = { $places ->
   *[other] 在其 { $parts } 个部分中，每个部分最多可修补 { $places } 处损坏，或连续 { $run } 的损坏
}
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = 最后一次编辑未被覆盖：其中的 { $size } 是由不带恢复数据的 BeeZip 写入的。
recovery-no-damage = 恢复数据覆盖的范围内没有损坏。
recovery-damaged-own = { $count ->
   *[other] 恢复数据本身有 { $count } 处损坏
}
recovery-damaged = { $count ->
   *[other] { $count } 处损坏 ({ $size })
}
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }；恢复数据可以修补。
recovery-damage-too-much = { $where }：超出了恢复数据的修补范围（最多 { $places } 处，或连续 { $run }）。

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = { $count ->
   *[other] 恢复数据本身的 { $count } 个块
}
repair-places = { $count ->
   *[other] { $count } 处损坏 ({ $size })
}
repair-places-and-own = { $places } 和{ $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = 已就地修补 { $name }：重建了 { $rebuilt }
repair-mended-into = 已修补 { $name } 并保存为 { $out }：重建了 { $rebuilt }
repair-couldnt-mend = 无法修补 { $name }
repair-unmendable-parts = { $count ->
   *[other] { $count } 个部分的损坏超出了其恢复数据的修补范围，已保持原样
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = 已将 { $name } 回退到版本 { $version }；{ $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = 将 { $name } 回退到版本 { $version }；{ $before } → { $after }
repair-join = { $first }；{ $second }
repair-not-needed-checked = { $name } 无需修复：其恢复数据未发现损坏
repair-not-needed = { $name } 无需修复

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = 密码
slot-recovery-key = 恢复密钥
slot-public-key = 公钥
slot-post-quantum-key = 后量子公钥
slot-rsa-certificate = RSA 证书
slot-ec-p256 = EC 证书或此电脑 (P-256)
slot-ec-p384 = EC 证书 (P-384)
slot-security-key = 安全密钥或 Windows Hello
way-windows-hello = Windows Hello
way-this-pc = 此电脑
way-security-key = 安全密钥
way-ec-p256 = EC 证书 (P-256)

recipient-empty = 粘贴公钥，或键入联系人的姓名。
recipient-private-key = 这是私钥：任何拥有它的人都能打开它所能打开的内容。请改为粘贴公钥 (age1…)。
recipient-signing-key = 这是签名密钥 (bzsig1…)：它用于验证签名，无法使用它加密压缩包。
recipient-unknown = 不是公钥 (age1… 或 age1pq1…)，也不是联系人的姓名。
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name }（你的）

protection-only-here-this-pc = “此电脑”只能在这台计算机上打开它。请另外添加密码、恢复密钥、安全密钥或他人的密钥，以便在其他地方也能打开它。
protection-only-here-hello = Windows Hello 只能在这台计算机上打开它。请另外添加密码、恢复密钥、安全密钥或他人的密钥，以便在其他地方也能打开它。
protection-only-here-both = “此电脑”和 Windows Hello 只能在这台计算机上打开它。请另外添加密码、恢复密钥、安全密钥或他人的密钥，以便在其他地方也能打开它。
protection-others-could-forge = 任何能打开此压缩包的人也可以制作一个能用你的密码打开的压缩包。
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }：{ $warning }
protection-quantum-resists = 可抵御量子计算机：所有解锁方式都是后量子的。
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
   *[other] 无法抵御量子计算机：{ $names } 使用经典密钥。
}

recovery-key-length = 恢复密钥有 48 位数字；此处有 { $count } 位。
# { $digits } is the group as typed: "123456".
recovery-key-typo = 第 { $group } 组 ({ $digits }) 有输入错误。

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = 约 { $bits } 比特：非常弱，瞬间就能被猜出。
strength-weak = 约 { $bits } 比特：弱。使用四个或更多随机单词更安全。
strength-good = 约 { $bits } 比特：良好。
strength-strong = 约 { $bits } 比特：强。

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }。

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = 正在检查 Windows 投影文件系统
folders-turning-on-projfs = 正在启用 Windows 投影文件系统
folders-extracting-into = 正在将 { $name } 解压缩到文件夹中
folders-opening-as = 正在将 { $name } 作为文件夹打开
folders-opening = 正在打开 { $name }
folders-closing = 正在关闭 { $name }
folders-pick-title = 作为文件夹打开
folders-left-out-links = { $count ->
   *[other] { $count } 个链接
}
folders-left-out-names = { $count ->
   *[other] { $count } 个 Windows 无法使用的名称
}
folders-left-out-unsafe = { $count ->
   *[other] { $count } 个不安全的路径
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
   *[other] { $list } 未显示
}
folders-open-already = 它已在 { $path } 中打开
folders-opened-copy = 一个副本，已解压缩到 { $path }；“关闭”会将其删除
folders-opened-in = 位于 { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }。{ $left }。
folders-open-as-copy = { $name } 已作为副本打开
folders-open-as-folder = { $name } 已作为文件夹打开
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
   *[other] { $whose ->
        [added] 你添加的 { $count } 个文件
        [changed] 你更改的 { $count } 个文件
       *[both] 你添加或更改的 { $count } 个文件
    }
}
# { $subject } is the phrase above.
folders-added-put = { $subject }已放入 { $archive }
folders-added-moved = { $subject }已移动到 { $folder }
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = { $subject }已移动到 { $folder }，而未放入 { $archive }：{ $why }
folders-added-deleted = { $subject }已删除
folders-closed = 已关闭 { $name }
# { $line } is what became of the files, from the phrases above.
folders-closed-line = 已关闭 { $name }。{ $line }
folders-closed-unchanged = 已关闭 { $name }，但压缩包未更改
folders-added-question = { $count ->
   *[other] { $whose ->
        [added] 此文件夹中有 { $count } 个你添加的文件。关闭会删除此文件夹。
        [changed] 此文件夹中有 { $count } 个你更改的文件。关闭会删除此文件夹。
       *[both] 此文件夹中有 { $count } 个你添加或更改的文件。关闭会删除此文件夹。
    }
}
folders-item-changed = { $name }（已更改）
folders-item-gone = { $name }（已删除）
folders-close-title = 关闭文件夹
folders-none-open = 没有作为文件夹打开的压缩包。
# { $where } is a folder, or a list of them.
folders-cleaned-named = { $name } 在 BeeZip 或 Windows 上次停止时仍处于打开状态，现已关闭。你添加或更改的文件位于 { $where }。
folders-cleaned-several = { $count } 个文件夹在 BeeZip 或 Windows 上次停止时仍处于打开状态，现已关闭。你添加或更改的文件位于 { $where }。
folders-cleaned-one = 有一个文件夹在 BeeZip 或 Windows 上次停止时仍处于打开状态，现已关闭。你添加或更改的文件位于 { $where }。
folders-kept-title = 已保留你添加或更改的文件

job-extracting = 正在解压缩 { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = 正在从 { $name } 中解压缩 { $what }
job-extracting-items-from = { $count ->
   *[other] 正在从 { $name } 中解压缩 { $count } 项
}
job-measuring = 正在计算 { $name } 的大小

## Dragging files out of an archive into Explorer.

drag-failed = 拖出文件
drag-changed-since-signed = 它在签名后被更改过，因此不会拖出其中的文件：如果仍需要这些文件，请从此处解压缩。
drag-too-big = 大小为 { $size }，超过了拖动可处理的上限 { $cap }：在全部解压缩完成之前，文件资源管理器会停止响应。请改为从此处解压缩。

## Unlocking an encrypted archive.

unlock-kept = 在你关闭其选项卡之前，BeeZip 会使此压缩包保持解锁状态，并且绝不会保存你键入的内容。

job-opening = 正在打开 { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = 正在更新 { $name } 中的 { $what }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = BeeZip 签名密钥（ML-DSA-65 和 Ed25519）
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = BeeZip 无法识别的算法
# Whom a signature is from, inside the lines below.
signer-you = { $name }（你）
signer-expired = { $name }，其证书已过期
signer-revoked = { $name }，其证书已被吊销
signer-unknown = 未知签名者
signer-own-key = { $name }（你的签名密钥）
signer-certificate = { $subject }（证书）
signatures-changed = 签名后已被更改
signatures-unchecked = { $count ->
   *[other] 已签名，但无法验证签名
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = 由 { $signers } 签名
signatures-signed-by-unchecked = 由 { $signers } 签名；另有 { $count } 个签名无法验证
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
   *[other] 它的 { $count } 个签名也会被移除。之后 BeeZip 会提议使用你的密钥 { $keys } 重新签名。
}
signatures-dropped = { $count ->
   *[other] 它的 { $count } 个签名也会被移除：只有其签名者才能重新签名。
}

keys-reading = 正在读取你的密钥
certificates-reading = 正在读取你的证书
certificate-expired-warning = 其证书已过期，但这并不妨碍它打开压缩包
certificate-untrusted-warning = 系统不信任其证书，但这并不妨碍它打开压缩包

## Changing an archive.

edit-earlier-version = 早期版本为只读。
edit-reading = 正在读取压缩包…
delete-question-one = 要从 { $archive } 中删除 { $name } 吗？
delete-question = { $count ->
   *[other] 要从 { $archive } 中删除 { $count } 项吗？
}
rename-empty = 名称不能为空。
rename-separator = 名称不能包含 / 或 \。
rename-dots = 名称不能是 { $name }。

## The Open dialog's file types.

filter-archives = 压缩包
filter-all-files = 所有文件

## The main window.

app-not-archive = { $name } 不是压缩包
app-not-archive-pack = BeeZip 可以将其打包到新压缩包中：将其拖放到窗口上即可。
app-open-title = 打开压缩包
app-opening = 正在打开
app-update-title = 从文件夹更新
app-recovery-data-title = 添加恢复数据
app-recovery-data-not-now = 现在无法向 { $name } 添加恢复数据。
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = 只有 .bhive 才有恢复数据；{ $name } 的格式是 { $format }。
app-still-reading = 仍在读取 { $name }。
app-protection-title = 谁可以打开此压缩包
app-protection-earlier = { $name } 是早期版本：请在压缩包自己的选项卡中更改谁可以打开它。
app-protection-not-encrypted = { $name } 不是已加密的 .bhive：它没有可更改的解锁方式。
app-sign-title = 签名
app-sign-not-now = 现在无法为 { $name } 签名。
app-sign-only-bhive = 只有 .bhive 才能签名；{ $name } 的格式是 { $format }。
app-drop-cant-edit = 无法编辑 { $name }：拖放可将这些文件打包到新压缩包中
app-drop-add = 拖放以添加到 { $name }
app-drop-open = 拖放压缩包以打开它，或拖放文件以打包它们

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = 打开压缩包…
palette-open-as-folder = 将压缩包作为文件夹打开…
palette-new = 新建压缩包…
palette-extract = 解压缩 { $name }…
palette-test = 测试 { $name }
palette-open-folder = 将 { $name } 作为文件夹打开
palette-add-files = 向 { $name } 添加文件…
palette-add-folder = 向 { $name } 添加文件夹…
palette-update = 从文件夹更新 { $name }…
palette-rename = 在 { $name } 中重命名
palette-delete = 从 { $name } 中删除所选项
palette-convert = 转换 { $name }…
palette-info = { $name } 的信息
palette-encoding = { $name } 的名称编码…
palette-protection = 谁可以打开 { $name }…
palette-sign = 为 { $name } 签名…
palette-recovery-data = 向 { $name } 添加恢复数据…
palette-repair = 修复 { $name }…
palette-close = 关闭 { $name }
palette-bench = 对编解码器进行基准测试…
palette-settings = 设置…
palette-about = 关于 BeeZip

job-testing = 正在测试 { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = 向 { $name } 添加文件
browser-pick-folder-title = 向 { $name } 添加文件夹
browser-test-damaged = { $name } 已损坏
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage }每个条目仍可读取。
browser-test-ok = { $name } 正常
browser-test-checked = { $count ->
   *[other] 已检查 { $count } 个条目，共 { $size }。
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = 路径
browser-up = 向上一级
browser-up-title = 向上一级 (Backspace)
browser-listing-cancelled = 已取消列出。
browser-couldnt-open = 无法打开 { $name }
browser-list-again = 重新列出
browser-open-left = 打开剩余部分
browser-open-left-hint = 此压缩包的末尾缺失。BeeZip 仍可列出并解压缩现有部分中的文件。
browser-opening = 正在打开 { $name }…
browser-extract-title = 解压缩 (Ctrl+E)
browser-extract-selected = { $count ->
   *[other] 解压缩 { $count } 项
}
browser-extract-all = 全部解压缩
browser-test-title = 测试压缩包的完整性
browser-test = 测试
browser-open-folder = 作为文件夹打开
browser-open-folder-title = 作为文件夹打开：文件资源管理器会显示压缩包中的文件，任何程序都可以打开它们
browser-info = 压缩包信息
browser-add-files = 添加文件…
browser-add-folder = 添加文件夹…
browser-update = 从文件夹更新…
browser-rename = 重命名
browser-rename-title = 重命名 (F2)
browser-delete = 删除
browser-delete-title = 删除 (Del)
browser-convert = 转换…
browser-convert-title = 转换为其他格式…
browser-sign = 签名…
browser-sign-title = 签名或移除签名…
browser-resize-tree = 调整文件夹树的大小
browser-resize-preview = 调整预览的大小
browser-items = { $count ->
   *[other] { $count } 项
}
browser-selected = 已选择 { $count } 项
browser-version-of = 版本 { $version }/{ $versions }，只读
browser-version = 版本 { $version }，只读
browser-cut-short = 最后一次编辑被中断
browser-missing-volumes = 缺少部分分卷
browser-short-volumes = 部分分卷不完整
browser-incomplete = 不完整：显示剩余部分
# { $reason } is BeeZip's reason, in English.
browser-not-editable = 无法编辑：{ $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }，{ $size }，压缩后 { $packed }{ $encrypted ->
    [yes] ，已加密
   *[no] { "" }
}{ $solid ->
    [yes] ，固实
   *[no] { "" }
}

job-listing = 正在列出 { $name }
job-compacting = 正在精简 { $name }
job-repairing = 正在修复 { $name }
job-reading-versions = 正在读取 { $name } 的版本

## An archive's info.

info-reading = 正在读取…
info-format = 格式
info-version = 版本
# After the version: "3 of 5, read-only".
info-read-only = ，只读
info-levels = 级别
info-entries = 条目
info-entries-value = { $entries }：{ $files } 个文件，{ $dirs } 个文件夹，{ $links } 个链接
info-size = 大小
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size }，压缩后为 { $packed } ({ $ratio })
info-methods = 方法
info-encryption = 加密
# { $names } is yes when the names are encrypted too.
info-encryption-none = 无
info-encryption-some = 部分条目{ $names ->
    [yes] ，包括名称
   *[no] { "" }
}
info-encryption-all = 所有条目{ $names ->
    [yes] ，包括名称
   *[no] { "" }
}
info-solid = 固实
info-solid-blocks = { $solid ->
    [yes] 是
   *[no] 否
}（{ $count } 个块）
info-yes = 是
info-no = 否
info-sfx = 自解压
info-volumes = 分卷
info-missing-volumes = 缺少的分卷
info-missing-volumes-hint = 有任何字节位于这些分卷中的文件无法解压缩，其余文件可以。
info-short-volumes = 被截断的分卷
info-short-volumes-hint = 有任何字节位于这些分卷末尾之后的文件无法解压缩，其余文件可以。
info-locked = 已锁定
info-locked-value = 是，禁止更改
info-recovery-record = 恢复记录
info-comment = 注释
info-note = 备注

## A .bhive's versions, in its info.

versions-of = { $version }/{ $versions }
versions-repair-question = 要修复 { $name } 吗？
versions-repair-body = 对它的一次编辑被中断了。BeeZip 会将其回退到最后一个完整的版本，即版本 { $version }，恢复为该编辑之前的状态。该编辑写入的内容将丢失。
versions-repair-body-size = 对它的一次编辑被中断了。BeeZip 会将其回退到最后一个完整的版本，即版本 { $version }，恢复为该编辑之前的状态。该编辑写入的内容 ({ $size }) 将丢失。
versions-repair = 修复
versions-repair-button = 修复…
versions-cut-short = 对 { $name } 的一次编辑被中断了。
versions-cut-short-shown = BeeZip 显示的是最后一个完整的版本，即版本 { $version }。该编辑在其后留下的 { $size } 可以截掉。
versions-cut-short-shown-earlier = BeeZip 显示的是最后一个完整的版本，即版本 { $version }。该编辑在其后留下的 { $size } 可以截掉。请打开压缩包自己的选项卡来修复它。
versions-title = 版本
versions-description = 每次编辑都会追加到文件中，并保留之前的版本；在精简压缩包之前，可以以只读方式打开这些版本。
versions-written = 写入时间
versions-signed = 签名
versions-open = 打开
versions-current = （当前）
versions-not-recorded = 未记录
versions-shown-here = 当前显示
versions-open-current = 打开当前版本
versions-open-version = 打开版本 { $version }
versions-open-version-title = 在选项卡中以只读方式打开版本 { $version }
versions-earlier-use = 早期版本占用
versions-compact = 精简…
compact-title = 要精简 { $name } 吗？
compact-description = BeeZip 会重新写入它，去掉仅由早期版本使用的内容。之后将无法打开未保留的版本。
compact-description-size = BeeZip 会重新写入它，去掉仅由早期版本使用的内容（如果不保留任何早期版本，则为 { $size }）。之后将无法打开未保留的版本。
compact = 精简
compact-keep = 要保留的早期版本
compact-keep-none = 仅保留当前版本。
compact-keep-some = { $count ->
   *[other] 保留当前版本及其之前的 { $count } 个版本。
}
compact-recovery-own = 保留原有恢复数据：{ $amount }
compact-recovery-none = 无，与现在相同
compact-recovery-off = 关闭：不包含
compact-recovery-off-hint = 精简后的压缩包没有恢复数据。
compact-recovery-own-hint = 为整个精简后的压缩包生成一个块，恢复数据量与原来相同。

## The tab strip.

tabs-label = 已打开的压缩包
tabs-open = 打开
tabs-open-title = 打开压缩包 (Ctrl+O)
tabs-new = 新建压缩包
tabs-new-title = 新建压缩包 (Ctrl+N)
tabs-commands = 命令
tabs-commands-title = 所有命令 (Ctrl+K)

## The entry list's columns.

column-name = 名称
column-size = 大小
column-packed = 压缩后
column-modified = 修改时间
column-method = 方法
column-crc = CRC
column-encrypted = 加密
column-name-sort = 按名称排序
column-size-sort = 按大小排序
column-packed-sort = 按压缩后大小排序
column-modified-sort = 按修改时间排序
column-method-sort = 按方法排序
column-crc-sort = 按 CRC 排序
column-encrypted-sort = 按加密排序
# { $share } is a percentage: "36%".
entries-packed-share = 为原大小的 { $share }
entries-loading = 正在加载

## The folder tree.

tree-label = 文件夹
tree-open = 展开 { $name }
tree-close = 折叠 { $name }
tree-failed = 无法列出此文件夹。

job-planning = 正在规划 { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = 与设置相同：{ $value }

## The extract dialog.

extract-title = 解压缩 { $name }
extract = 解压缩
extract-to-title = 解压缩到
extract-show-plan = 显示计划
extract-changed-since-signed = { $name } 在签名后被更改过：你解压缩的内容可能不是签名者制作的内容。
extract-anyway = 仍然解压缩
extract-destination = 目标位置
extract-smart = 如果压缩包中有多个项，则解压缩到以压缩包命名的文件夹中
extract-all-entries = 所有条目
extract-selected-none = 所选条目（未选择任何条目）
extract-selected = 所选条目 ({ $count })
extract-existing = 现有文件
extract-overwrite-ask = 每次询问
extract-overwrite-always = 替换
extract-overwrite-newer = 压缩包中的副本较新时替换
extract-overwrite-rename = 保留两者（重命名新文件）
extract-overwrite-never = 跳过
extract-password-hint = 仅用于已加密的条目。
extract-strip = 去除开头的文件夹
extract-strip-hint = 从每个路径中去掉此数量的开头文件夹。
extract-links = 创建不会指向目标位置之外的符号链接
extract-plan-empty = 不会解压缩任何内容。
extract-plan = { $count ->
   *[other] 将写入 { $count } 个条目：
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path }（已跳过：{ $why }）

job-converting = 正在将 { $name } 转换为 { $output }
job-creating = 正在创建 { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = 无
level-name-fast = 快速
level-name-balanced = 均衡
level-name-high = 高
level-name-max = 最大
level-note-none = 不压缩
level-note-fast = zstd 3：最快
level-note-balanced = zstd 6：快且小
level-note-high = LZMA2：更小，但慢得多
level-note-max = LZMA2：最小，也最慢
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } 最快，{ $max } 最小
# { $value } is a level, or a level's name.
create-default = 默认值为 { $value }。
create-default-configured = 默认值为 { $value }，来自设置。
create-recovery-hint = 让“修复”可以逐字节重建压缩包中损坏的部分。
create-recovery-hint-off = 让“修复”可以逐字节重建压缩包中损坏的部分。默认关闭。
create-recovery-hint-configured = 让“修复”可以逐字节重建压缩包中损坏的部分。默认值为 { $amount }，来自设置。
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (版本 { $version })
convert-keep-ways = 保留谁可以打开它
convert-keep-ways-count = { $count ->
   *[other] 保留谁可以打开它：它的 { $count } 种解锁方式
}
create-no-inputs = 添加要打包的文件或文件夹。
create-no-output = 选择保存位置。
convert-drops-encryption-password = { $name } 已加密：请为新压缩包设置密码，或者不使用密码写入其条目。
convert-drops-encryption-way = { $name } 已加密：请为新压缩包设置解锁方式，或者不加密写入其条目。
convert-drops-encryption-format = { $name } 已加密，而 { $format } 无法加密：请不使用密码写入其条目，或选择其他格式。
create-weaker-zip = Zip 的加密会使名称、大小和日期保持可读，并且其密码很容易被快速猜测。.bhive 会隐藏所有内容，并使每次猜测都很慢。
create-weaker-7z = 7z 的加密无法发现被更改的字节，并且其密码更容易被快速猜测。.bhive 会隐藏所有内容，并使每次猜测都很慢。
create-use-bhive = 使用 .bhive
inputs-add-files-title = 添加文件
inputs-add-folders-title = 添加文件夹
inputs-label = 文件和文件夹
inputs-list = 输入项
inputs-empty = 添加文件或文件夹，或将其拖放到此处。
inputs-remove = 移除 { $name }
convert-title = 转换 { $name }
convert = 转换
create = 创建
create-instead = 这些文件会改为放入新压缩包中。
convert-source = 源
create-save-as = 另存为
create-level = 级别
create-solid = 将文件一起压缩：更小，但读取单个文件更慢
create-threads-hint = 留空则使用配置中的设置；0 表示每个核心一个。
create-password-hint = 留空则不加密。
create-zipcrypto = ZipCrypto（弱，用于旧工具）
create-encrypt-names = 同时加密文件名
convert-who-can-open = 谁可以打开它
convert-keeps-ways-hint = 能打开 { $name } 的，也能打开新压缩包。之后可在“谁可以打开此压缩包”中更改。
convert-new-ways = 新的解锁方式，在下方选择
convert-decrypt = 不使用密码写入 { $name } 的已加密条目
convert-or-password = 或者在上方为新压缩包设置密码。
convert-or-way = 或者在上方为新压缩包设置解锁方式。
convert-cant-encrypt = { $format } 无法加密。
create-volumes = 拆分为分卷
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = 大小，例如 100m、4g 或 700MB。留空则为单个文件。
create-volumes-none = 无
create-exclude = 排除
create-exclude-hint = 每行一个模式，例如 *.tmp 或 node_modules。

job-adding-to = 正在添加到 { $name }
job-checking = 正在检查 { $name }
job-updating = 正在更新 { $name }

## Adding files to an archive.

edit-overwrite-ask = 每次询问
edit-overwrite-always = 替换压缩包中的条目
edit-overwrite-newer = 文件较新时替换
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = 保留两者，将新文件添加为“name (1)”
edit-overwrite-never = 跳过该文件
add-no-inputs = 添加要放入其中的文件或文件夹。
add-password-names = 键入压缩包的密码：其名称已加密。
add-password-new = 为新文件键入密码，或不加密它们。
add-names-encrypted-hint = 压缩包的名称已加密，因此新文件使用其密码。
add-unencrypted-hint = 新文件将以未加密的形式与已加密的文件放在一起。
add-encrypt = 加密新文件
add-title = 添加到 { $name }
add = 添加
add-into = 放入文件夹
add-into-hint = 压缩包中的文件夹；留空则为顶层。如果该文件夹不存在，则会创建它。
add-into-top = 压缩包顶层
add-already-there = 已存在时
add-already-there-hint = 当压缩包中已有与文件路径相同的条目时。
add-method-hint = 用于新文件。
add-level-whole = 整个压缩包会以此级别重新压缩。
add-level-own = 压缩包自己的级别，{ $level }。
add-protection = 保护
add-protection-hint = 新文件会像其余文件一样加密，并可由相同的解锁方式打开。要更改谁可以打开它，请使用“谁可以打开此压缩包”。
add-drops-signatures = { $count ->
   *[other] 添加会更改其中的内容，因此它的 { $count } 个签名将被移除。请在此处重新签名。
}
add-sign-hint = 文件放入后为压缩包签名。

## Updating an archive from a folder.

update-title = 从文件夹更新 { $name }
update-no-folder = 选择用于更新它的文件夹。
update-nothing = 无需更新：压缩包与文件夹一致。
update-new = 新增
update-changed = 已更改
update-unchanged = 未更改
update-gone = 已删除
update-description = 新文件将放入，已更改的文件将被替换。压缩包的其余部分不受影响。
update = 更新
update-folder = 文件夹
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = 其文件位于压缩包中的 { $path }/ 下，与“添加文件夹”的存储方式相同。
update-folder-placeholder = 磁盘上的文件夹
update-into-hint = 它在压缩包中被添加到的文件夹；留空则为顶层。
update-changes = 更改
update-remove = 移除已不存在的文件
update-content = 比较内容（较慢）
update-content-hint = 字节不同的文件视为已更改。
update-time-hint = 大小或修改时间不同的文件视为已更改。
update-protection-hint = 新文件会像其余文件一样加密，并可由相同的解锁方式打开。
update-drops-signatures = { $count ->
   *[other] 更新会更改其中的内容，因此它的 { $count } 个签名将被移除。请在此处重新签名。
}
update-sign-hint = 更新后为压缩包签名。
update-plan = 将要进行的更改
update-checking = 正在检查 { $name }…
update-more = { $count ->
   *[other] 另外 { $count } 项更改
}

job-deleting-from = 正在从 { $name } 中删除
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = 正在重命名 { $name } 中的 { $what }

sign-again-deleting = 删除操作移除了其签名。要重新签名吗？
sign-again-renaming = 重命名操作移除了其签名。要重新签名吗？
delete-cant-undo = 此操作无法撤消。
rename-question = 要将 { $from } 重命名为 { $to } 吗？
rename-new-name = { $name } 的新名称

## A file opened from an archive and changed in its app.

changed-title = { $name } 已更改
changed-question = 要在 { $name } 中更新它吗？

## A program opened from an archive.

run-title = 要从 { $archive } 运行 { $name } 吗？
run-description = 来自压缩包的程序可能会损害你的计算机。Windows 会像检查下载的文件一样先对其进行检查。
run = 运行

folders-list = 已打开的文件夹
folders-heading = 作为文件夹打开
folders-copy-of = { $archive } 的副本
folders-open-name = 打开 { $name }
folders-open-in-explorer = 在文件资源管理器中打开 { $path }
folders-open = 打开
folders-close-name = 关闭 { $name }
folders-close-hint = 关闭：文件夹将被删除
folders-closing-busy = 正在关闭…
folders-offer-title = 将 { $name } 作为文件夹打开
folders-offer-description = Windows 可以通过其投影文件系统（一项可选功能）将压缩包显示为文件夹。要启用它吗？（Windows 会请求权限。）
folders-extract-instead = 改为解压缩
folders-turn-on = 启用
folders-offer-note = “改为解压缩”会将压缩包的副本放入该文件夹：它会占用磁盘空间，“关闭”会将其删除。
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Windows 需要先重新启动
folders-no-projfs-restart = 其投影文件系统已启用，Windows 重新启动后即可将压缩包显示为文件夹。BeeZip 可以改为将 { $name } 的副本解压缩到该文件夹中。
folders-no-projfs-declined-title = 投影文件系统未启用
folders-no-projfs-declined = Windows 未获得启用它的权限。BeeZip 可以改为将 { $name } 的副本解压缩到该文件夹中。
folders-no-projfs-unsupported-title = 此 Windows 无法将压缩包显示为文件夹
folders-no-projfs-unsupported = 其投影文件系统在此处不可用。BeeZip 可以改为将 { $name } 的副本解压缩到该文件夹中。
folders-no-projfs-failed-title = 无法使用投影文件系统
folders-no-projfs-failed = BeeZip 可以改为将 { $name } 的副本解压缩到该文件夹中。
folders-copy-note = 副本会占用磁盘空间，“关闭”会将其删除。
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = 压缩包
folders-move-title = 将 { $name } 中的文件移动到
folders-close-question = 要关闭 { $name } 吗？
folders-keep = 保留
folders-put = 放入压缩包
folders-move = 移动…
folders-your-files = 你的文件
folders-more = 以及另外 { $count } 个
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
   *[other] “保留”会将文件放入文件夹旁边的“{ $folder }”中。“移动…”会将文件放入你选择的文件夹中。
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
       *[other] “放入压缩包”会将文件放入 { $archive }，并从中移除已从文件夹中删除的内容。
    }
   *[no] { $count ->
       *[other] “放入压缩包”会将文件放入 { $archive }。
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = 留空则不设密码。
password-hide = 隐藏密码
password-show = 显示密码
password-suggest = 建议密码
password-suggest-hint = 六个随机单词：约 77 比特
password-cost = 猜测成本
password-cost-standard = 标准：打开约需 0.3 秒，需要 1 GiB 内存
password-cost-strong = 强：打开约需 1 秒，需要 2 GiB 内存
filter-certificates = 证书
filter-certificates-with-keys = 带密钥的证书
recipients-pick-title = 使用证书加密
recipients-label = 人员和密钥
recipients-hint = 使用某人的公钥或证书加密：他们用自己的私钥打开它。
recipients-chips = 加密给
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… 或 age1pq1…，或联系人的姓名
recipients-input = 公钥或联系人
recipients-add-contact = 添加联系人
recipients-add-contact-option = 添加联系人…
recipients-add-certificate = 添加证书
recipients-add-certificate-option = 添加证书…
certificate-file = 证书文件…
protection-recovery-key = 生成恢复密钥：其他方式都失效时可以打开它的 48 位数字，仅显示一次
protection-this-pc = 允许此电脑打开它，使用其 TPM 中永不离开该设备的密钥
protection-pin = “此电脑”的 PIN
protection-pin-placeholder = PIN（可选）
protection-pin-hint = TPM 会保护 PIN 免遭猜测。如果没有 PIN，任何以你的身份登录此电脑的人都可以打开它。
protection-security-key = 允许安全密钥打开它：Windows 会要求触摸
protection-windows-hello = 允许 Windows Hello 打开它：你的面部、指纹或其 PIN，仅限此电脑
sign-with-pick-title = 使用证书文件签名
sign-with = 用于签名
sign-with-hint = 签名可以表明是谁制作了它，以及其中的内容自那以后没有更改。
sign-with-chips = 签名所用
sign-with-none = 没有签名密钥：请在“设置”中生成一个
sign-with-dont = 不签名
sign-with-add = 添加签名者…

job-reading-who-can-open = 正在读取谁可以打开 { $name }
job-removing-way = 正在移除 { $name } 的一种解锁方式
job-adding-ways = 正在向 { $name } 添加解锁方式
job-new-key = 正在为 { $name } 生成新密钥

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }：{ $label }
new-key-title = 生成新密钥
new-key-description = 每个文件都会使用新密钥重新封装，每种解锁方式都会重建，因此保留了旧密钥的人无法打开以后的版本。
new-key-recipients = 要重建这些人的解锁方式吗？压缩包会说明他们是谁，但任何持有其密钥的人都可能更改过这些信息：请检查每个密钥或证书。
new-key-recipients-list = 接收者
new-key-recipient-own = { $way }，你的密钥 { $name }
new-key-recipient-contact = { $way }，你的联系人 { $name }
new-key-certificate = 此处只知道压缩包所述的证书使用者：重建之前，请与其所有者核实。
new-key-password-hint = { $count ->
   *[other] 再次键入其密码，或键入新密码：旧密码无法读回。新密钥只有一个密码（现有 { $count } 个）。留空则删除密码。
}
new-key-recovery-key = 恢复密钥会被替换为新的恢复密钥（仅显示一次）：旧的恢复密钥将失效。
new-key-security-key = 每个安全密钥都需要触摸一次。
new-key-windows-hello = Windows Hello 会要求你的面部、指纹或其 PIN。
new-key-this-pc = “此电脑”可能会要求输入其 PIN。
new-key-keep-portable = 至少保留一种可在其他计算机上使用的解锁方式。
who-remove-question = 要从 { $name } 中移除 { $way } 吗？
who-remove-body = 它将无法再打开此压缩包。之前打开过它的人可能保留了其密钥：新密钥可以阻止他们打开以后的版本。
remove = 移除
who-title = 谁可以打开 { $name }
who-new-key-hint = 使用新密钥重新封装所有内容
who-new-key = 新密钥…
who-add-to-archive = 添加到压缩包
who-add-way = 添加解锁方式…
who-reading = 正在读取…
who-ways = 解锁方式
who-your-key = （你的密钥 { $name }）
who-contact = （联系人 { $name }）
who-this-pc-only = 仅限此电脑。
who-post-quantum = 后量子。
who-classic = 经典：量子计算机可能会打开它。
who-last-stays = 最后一种可在其他计算机上使用的解锁方式会保留
who-resists-quantum = 可抵御量子计算机：所有解锁方式都是后量子的。
who-doesnt-resist-quantum = 无法抵御量子计算机：部分解锁方式使用经典密钥。
who-removing-note = 移除解锁方式并不等于收回它：之前打开过压缩包的人可能保留了其密钥。新密钥可以阻止他们打开以后的版本。
who-add-password = 添加密码
who-add-password-hint = 留空则不添加密码。

## Unlocking an encrypted .bhive.

unlock-use-security-key = 使用安全密钥或 Windows Hello
unlock-use-this-pc = 使用此电脑或你的证书
unlock-use-certificate = 使用你的证书
unlock-use-key = 使用你的密钥
unlock-use-password = 使用密码
unlock-use-recovery-key = 使用恢复密钥
unlock-note-security-key = Windows 会要求触摸、PIN 或你的面部。
unlock-note-pin = Windows 可能会要求输入 PIN。
unlock-with-this-pc = 使用此电脑解锁
unlock-pin-warning = 多次输入错误的 PIN 后，Windows 会将 TPM 锁定几个小时。如果不确定，请使用其他方式打开它。
unlock = 解锁
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }：该压缩包已加密。
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = 未能打开它：{ $reason }
unlock-failed = 未能打开它。请重试，或使用其他解锁方式。
unlock-recovery-key-hint = 48 位数字，分为 8 组，每组 6 位。
unlock-here = 在这台计算机上
unlock-elsewhere = 其他解锁方式
unlock-not-here = { $way }：不在这台计算机上
unlock-this-job = BeeZip 仅在此任务中使用你键入的内容，绝不会保存它。

job-signing = 正在为 { $name } 签名
job-removing-signatures = 正在从 { $name } 中移除签名

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = { $name } 的 BeeZip 恢复密钥
recovery-key-sheet-opens = 当其他所有解锁方式都失效时，它可以打开 { $path }。
recovery-key-sheet-keep-away = 任何拥有它的人都能打开该压缩包：请将其保存在安全的地方，远离压缩包。
recovery-key-sheet-keep = 任何拥有它的人都能打开该压缩包：请将其保存在安全的地方。
recovery-key-copied = 已复制。在复制其他任何内容之前，请将其粘贴到安全的地方。
recovery-key-no-clipboard = 无法访问剪贴板。请选择密钥并复制。
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } 恢复密钥.txt
recovery-key-saved = 已保存到 { $path }。请不要将该文件与压缩包放在一起。
recovery-key-saving = 正在保存恢复密钥
recovery-key-printed = 已发送到打印机。请将这页纸保存在安全的地方。
recovery-key-title = 你的恢复密钥
recovery-key-description = 当其他所有解锁方式都失效时，它可以打开 { $name }。BeeZip 仅显示这一次，并且不会保留它。
recovery-key-copy = 复制
recovery-key-save = 保存…
recovery-key-print = 打印…
recovery-key-keep-hint = 任何拥有它的人都能打开该压缩包。请将其与压缩包分开保存：写在纸上，或保存在密码管理器中。
recovery-key-noted = 我已记下

## Signing a .bhive.

sign-title = 为 { $name } 签名
sign-description = 签名可以表明是谁制作了其中的内容，以及此后没有任何更改。更改谁可以打开它会保留签名；更改其文件会移除签名。
sign = 签名
sign-its-signatures = 其签名
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = 移除 { $signer } 的签名 ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = 已用于签名的你的密钥：{ $names }。

job-adding-contact = 正在将 { $name } 添加到你的联系人

## A .bhive's signatures.

signature-status-valid = 有效
signature-status-changed = 不匹配：压缩包在签名后已更改
signature-status-unknown-algorithm = 无法验证：BeeZip 无法识别该算法
signature-status-not-checked = 无法验证
contact-added = { $name } 已成为联系人
contact-added-body = 从现在起，其签名将显示其姓名。
contact-adding = 正在添加联系人
contact-name = 联系人姓名
contact-name-placeholder = 其姓名
contact-add = 添加到联系人
signature-check-certificate = 系统不信任此证书。在添加之前，请通过电话或当面与签名者核对其指纹 { $fingerprint }。
signature-check-fingerprint = 在添加之前，请通过电话或当面与签名者核对指纹。
signatures-title = { $name } 上的签名
signature-signed-by = 签名者
signature-certificate-for = 证书颁发给
signature-as-certificate-says = { $subject }（证书所述）
signature-status = 状态
signature-known = 已知
signature-not-known = 否：不是你的密钥、联系人的密钥，也不是系统信任的证书
signature-fingerprint = 指纹
signature-certificate-fingerprint = 证书指纹
signature-issued-by = 颁发者
signature-algorithm = 算法
signature-algorithm-post-quantum = { $name }，后量子
signature-signed-at = 签名时间
signature-claimed = { $time }，由签名者声明：未经证实
signature-note = 备注
# { $note } comes from the engine, in English.
signature-cant-add = 无法将其添加到你的联系人：{ $note }。
signature-untrusted = 系统不信任此证书。在信任其签名的内容之前，请与签名者核对指纹。
signature = 签名
signature-line-certificate-for = 颁发给 { $subject } 的证书
signature-details = 详细信息…

job-adding-recovery-data = 正在向 { $name } 添加恢复数据

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = { $name } 似乎已损坏。其恢复数据或许可以修补它。
damage-looks-because = { $name } 似乎已损坏：{ $message }。其恢复数据或许可以修补它。
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }：{ $line }
damage-line-more = { $name }：{ $line }{ $more }
damage-lost = 无法修补的内容将丢失：{ $message }。
damage-reads-in-full = 每个条目仍可完整读取。
damage-uncovered = { $name } 在其恢复数据未覆盖的部分已损坏。
damage-uncovered-because = { $name } 在其恢复数据未覆盖的部分已损坏：{ $message }。
damage = 损坏
repair-button = 修复…
damage-has-recovery-data = 它有恢复数据，或许可以修补它。
recovery-remove-question = 要从 { $name } 中移除恢复数据吗？
recovery-remove-body = BeeZip 会在不含恢复数据的情况下重新写入压缩包，就像精简一样。之后“修复”将无法修补其损坏。
recovery-none = 无
recovery-add-button = 添加恢复数据…
recovery-remove-hint = 重新写入压缩包，不包含其恢复数据
recovery-remove-button = 移除…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = 它{ $mends }；{ $before } → { $after }。
recovery-added = 已向 { $name } 添加恢复数据
recovery-add-title = 向 { $name } 添加恢复数据
recovery-add-description = 恢复数据让“修复”可以逐字节重建压缩包中损坏的部分。它添加在文件末尾，因此不需要密码，会保留签名，也不会添加版本。
recovery-adding = 正在添加…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = 它现在有恢复数据：{ $line }。你添加的恢复数据覆盖整个压缩包；现有的恢复数据会保留到压缩包被精简为止。
recovery-amount = 数据量
recovery-amount-hint = 占压缩包大小的比例。越多，可修补的损坏就越多，文件也会增大同样多。

## Repairing a damaged .bhive.

repair-no-file = 选择要写入的文件。
repair-same-file = 选择其他文件，或就地修补。
repair-lost = { $count ->
   *[other] { $count } 个部分的损坏超出了恢复数据的修补范围，已保持原样：在这些位置有字节的文件无法读取。
}
repair-cut-short = 对它的一次编辑曾被中断：修补后的压缩包已回退到最后一个完整的版本，即版本 { $version } ({ $before } → { $after })。
repair-nothing-mended = { $name } 中没有可修补的内容。
repair-nothing-needed = { $name } 中没有需要修补的内容。
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = 已逐字节重建 { $rebuilt }。
repair-mended-where-it-is = { $name } 已就地修补。
repair-title = 修复 { $name }
repair-showing = 正在显示修补后的压缩包
repair-open-it = 打开它
repair-mended-archive-label = 修补后的压缩包：
repair-description = BeeZip 会根据压缩包的恢复数据检查压缩包，并逐字节重建损坏的部分。
repair-repairing = 正在修复…
repair = 修复
repair-mended-archive = 修补后的压缩包
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = 放在它旁边，名为 { $name }
repair-to-file = 写入其他文件
repair-the-mended-archive = 修补后的压缩包
repair-in-place = 覆盖 { $name }，就地修补
repair-failing-disk = 在出现故障的磁盘上，在其他位置新建文件更安全。

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = 已取消。已删除它开始写入的文件。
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
   *[other] 将更改 { $name } 中的 { $count } 个条目
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {"，"}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"；"}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
   *[other] 添加了 { $count } 个文件
}
edit-replaced = { $count ->
   *[other] 替换了 { $count } 个条目
}
edit-removed = { $count ->
   *[other] 移除了 { $count } 个条目
}
edit-renamed = { $count ->
   *[other] 重命名了 { $count } 个条目
}
# The last part was added files.
edit-done-to = 在 { $name } 中{ $parts }
# The last part was replaced or renamed entries.
edit-done-in = 在 { $name } 中{ $parts }
# The last part was removed entries.
edit-done-from = 在 { $name } 中{ $parts }
edit-nothing = { $name } 中没有任何更改
edit-unchanged = { $count ->
   *[other] { $count } 个文件未更改
}
edit-in-place = 已就地保存
edit-copied = { $count ->
   *[other] { $count } 个条目按原样复制
}
edit-recompressed = { $count ->
   *[other] { $count } 个条目已重新压缩
}
edit-skipped = { $count ->
   *[other] 已跳过 { $count } 个文件
}
edit-unencrypted = { $count ->
   *[other] { $count } 个新文件未加密
}
summary-volumes = { $count ->
   *[other] { $count } 个分卷
}
summary-extract-would = { $count ->
   *[other] 将把 { $count } 个条目解压缩到 { $dest }
}
summary-skipped = 跳过 { $count } 个
summary-renamed = 重命名 { $count } 个
summary-extracted = { $count ->
   *[other] 已将 { $count } 个文件 ({ $size }) 解压缩到 { $dest }
}
summary-create-would = { $count ->
   *[other] 将添加 { $count } 个条目
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
   *[other] 已写入 { $what }：{ $count } 个文件，{ $before } 压缩为 { $after } ({ $ratio })
}
summary-tested = { $count ->
   *[other] { $count } 个条目均正常（已读取 { $size }）
}
summary-versions = { $count ->
   *[other] { $count } 个版本
}
summary-versions-cut-short = { $count ->
   *[other] { $count } 个版本；最后一次编辑被中断
}
summary-compacted = { $count ->
   *[other] 已精简 { $name }，保留 { $count } 个版本
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = 已向 { $name } 添加恢复数据：它{ $mends }
summary-convert-would = { $count ->
   *[other] 将写入 { $count } 个条目
}
summary-converted = { $count ->
   *[other] 已写入 { $what }：{ $count } 个文件，从 { $before } 变为 { $after }
}
summary-converted-left-out = { $count ->
   *[other] { $text }；已排除 { $count } 个目标格式无法容纳的条目
}
summary-opened = 已打开 { $path }
summary-wrote = 已写入 { $path }
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
       *[other] { $count } 种解锁方式，全部为后量子
    }
    [some] { $count ->
       *[other] { $count } 种解锁方式，其中部分为经典
    }
   *[none] { $count ->
       *[other] { $count } 种解锁方式
    }
}
summary-signatures = { $count ->
    [0] 现在没有签名
   *[other] 现在有 { $count } 个签名
}
summary-folders = { $count ->
   *[other] 已打开 { $count } 个文件夹
}
summary-projfs-on = Windows 投影文件系统：已启用
summary-projfs-off = Windows 投影文件系统：未启用
summary-projfs-restart_needed = Windows 投影文件系统：Windows 重新启动后启用
summary-projfs-unsupported = Windows 投影文件系统：此处不可用
summary-enabled-on = 已启用 Windows 投影文件系统
summary-enabled-restart_needed = 已启用 Windows 投影文件系统：Windows 重新启动后生效
summary-enabled-declined = 未启用 Windows 投影文件系统：Windows 未获得权限
summary-key-made = 已生成 { $name } ({ $fingerprint })
summary-key-added = 已添加 { $name } ({ $fingerprint })
summary-key-deleted = 已删除 { $name }
summary-key-exported = 已导出密钥
summary-keys = { $count ->
   *[other] { $count } 个密钥
}
summary-certificates = { $count ->
   *[other] { $count } 个证书
}
job-no-clipboard = 无法访问剪贴板
job-no-clipboard-body = 请改为选择任务的文本并复制。
job-copy-hint = 复制任务的标题、结果和日志
job-copied = 已复制
job-progress-bytes = { $done } / { $total }
job-progress-entries = { $count ->
   *[other] { $done } / { $count } 个条目
}
job-progress-entries-done = { $count ->
   *[other] { $count } 个条目
}
job-not-done = 未完成
job-hide-log = 隐藏日志
job-log = 日志 ({ $count })
job-show-report = 显示报告
job-log-label = { $title }：日志
job-log-more = { $count ->
   *[other] 还有 { $count } 行：“复制”会复制完整日志。
}
jobs-none = 没有任务
jobs-finished = { $count ->
   *[other] { $count } 个已完成的任务
}
jobs-running = { $count } 个任务正在运行
jobs = 任务
jobs-resize = 调整任务面板的大小
jobs-clear = 清除已完成的任务
jobs-hide = 隐藏
jobs-show = 显示
jobs-list = 任务列表

## The report of an extraction that met unsafe entries.

report-title = 未按原样解压缩的条目
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }：{ $error }
report-skipped = 已跳过 ({ $count })
report-renamed = 已重命名 ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = 变为
report-empty = 报告为空。

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line }未写入任何内容。无法修补的内容将丢失；解压缩仍可取出损坏未涉及的所有文件。
job-window-not-extracted = 未解压缩：它在签名后被更改过。
job-window-changed-title = { $name } 在签名后被更改过
job-window-dont-extract = 不解压缩
job-window-extract-anyway = 仍然解压缩
job-window-changed-warning = 你解压缩的内容可能不是签名者制作的内容。
job-window-already-there = { $name } 已存在
job-window-skip = 跳过
job-window-keep-both = 保留两者
job-window-replace = 替换
job-window-add-to-it = 添加到其中
job-window-add-to-it-hint = “添加到其中”会将这些文件添加到其中，并就其中已有的文件询问你。
job-window-keep-both-hint = “保留两者”会在它旁边写入 { $name }。
# How long a job has left: "2 min left".
job-time-left = 剩余 { $time }
job-window-open-folder = 打开文件夹
job-window-skipped = 已跳过：压缩包保持原样。
job-window-done = 完成
job-window-cancelled = 已取消
job-window-failed = { $title }：失败
job-window-some-failed = 已完成，{ $count } 个中有 { $failed } 个失败
# Which step runs: "2 of 3".
job-window-position = 第 { $position } 步，共 { $count } 步
job-window-results = 结果

## Password and overwrite prompts.

password-needed = 需要密码
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }：“{ $name }”已加密。
password-this-job = BeeZip 仅在此任务中使用它，绝不会保存它。
overwrite-Replace = 替换
overwrite-ReplaceAll = 全部替换
overwrite-Skip = 跳过
overwrite-SkipAll = 全部跳过
overwrite-Rename = 保留两者
overwrite-already-in = { $name } 已在 { $archive } 中
overwrite-exists = 已存在同名文件
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = “替换”会用新文件取代它；“保留两者”会以新名称添加它，例如“name (1).txt”。
overwrite-extracting-hint = “保留两者”会以新名称解压缩它，例如“name (1).txt”。

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = 全部
bench-cell-all-threads = { $cell }，所有线程
bench-cell-threads = { $cell }，{ $count } 个线程
bench-mbps = { $speed } MB/s
bench-seconds = { $seconds } 秒
bench-speed-across = 显示的速度
bench-compression-speed = 压缩速度
bench-decompression-speed = 解压缩速度
bench-codecs = 编解码器
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 个线程 · ■ 部分线程 · ◆ 所有线程
bench-empty = 每个单元格完成后会显示在此处。
bench-axis-compression = 压缩速度，MB/s（对数刻度）
bench-axis-decompression = 解压缩速度，MB/s（对数刻度）
bench-axis-size = 压缩后大小（越小越靠上）
bench-tip-size = 为原大小的 { $percent } ({ $size })
bench-tip-compressing = 压缩：{ $speed }，内存 { $memory }
bench-tip-decompressing = 解压缩：{ $speed }，内存 { $memory }
bench-results = 基准测试结果
bench-codec = 编解码器
bench-compressing = 压缩
bench-decompressing = 解压缩
bench-memory-compressing = 压缩时内存
bench-memory-decompressing = 解压缩时内存
bench-time = 时间
# { $error } comes from the engine, in English.
bench-cell-failed = 失败：{ $error }
bench-grid-default = 常用编解码器和级别（约 10 秒）
bench-grid-full = 所有编解码器的所有级别（几分钟）
bench-grid-threads = zstd 和 xz，使用 1 个、4 个和所有线程（64 MiB，约 1 分钟）
bench = 基准测试
bench-pick-title = 对文件进行基准测试
bench-description = 每个编解码器都会在内存中压缩和解压缩一个样本。不会写入任何内容。
bench-sample = 样本
bench-sample-own = BeeZip 自带：8 MiB 的文本、JSON、代码、二进制表和随机字节
bench-sample-file = 文件，从中均匀读取 16 个片段
bench-file = 文件
bench-cells-label = 单元格
bench-cancelled = { $cells ->
   *[other] 已取消，完成了 { $cells } 个单元格，用时 { $secs } 秒。
}
bench-done = { $cells ->
   *[other] { $cells } 个单元格，用时 { $secs } 秒，使用 { $cpus } 个逻辑 CPU。
}
bench-failed = { $count } 个失败。
bench-cell-of = 单元格 { $cell }/{ $count }：{ $current }
bench-preparing = 正在准备样本…

## About BeeZip, and the update banner.

about-notices-failed = 无法加载声明。THIRD_PARTY_NOTICES.md 位于 BeeZip.exe 旁边。
about-loading = 正在加载…
about-checking = 正在检查…
about-up-to-date = BeeZip { $version } 是最新版本。
about-available-download = BeeZip { $version } 现已推出：可通过选项卡下方的横幅下载。
about-available-install = BeeZip { $version } 现已推出：可通过选项卡下方的横幅安装。
about-store = Microsoft Store 会使此 BeeZip 副本保持最新。
about-check = 检查更新
about-update-check = 更新检查
about-title = 关于 BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }，{ $platform }，{ $profile } 构建。
about-version-commit = BeeZip { $version }，{ $platform }，{ $profile } 构建，提交 { $commit }。
about-license = 根据 MIT 或 Apache-2.0 许可证授权，由你选择。
about-formats = 格式
about-read = 读取
about-encrypt = 加密
about-codecs = 编解码器：{ $codecs }。每种格式都可以拆分为分卷（“a.zip.001”…），分卷压缩包可以从其任意分卷打开。
about-notices = 第三方声明
update-downloading-share = 正在下载… { $share }
update-downloading = 正在下载…
update-waiting = { $count ->
   *[other] 正在等待 { $count } 个任务完成…
}
update-installing = 正在安装；BeeZip 将重新启动…
update-available = BeeZip { $version } 现已推出。
update-whats-new = 新增功能
update-download = 下载
update-when-jobs-finish = 任务完成后更新
update-and-restart = 更新并重新启动

## Copy as CLI.

cli-no-clipboard = 无法访问剪贴板。请选择上面的命令行并复制。
cli-copy-hint = 复制执行相同操作的 beezip 命令
cli-copy = 复制为 CLI
cli-password-left-out = 密码已省略；该命令会询问密码。

## The preview pane.

preview-too-big = 此图像超过 16 MiB，太大而无法预览。请将其解压缩后打开。
preview-cancelled = 预览已取消。
preview-first-64k = 显示前 64 KiB。
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = 部分字节不是 UTF-8，显示为 �。
preview-load-more = 加载更多
preview-sha256-no-clipboard = 请改为选择 SHA-256 并复制。
preview-copy-sha256 = 复制 SHA-256
preview-copy-sha256-hint = 复制文件的 SHA-256
preview-select = 选择一个文件进行预览。
preview-solid = 此压缩包为固实压缩包：预览一个文件需要解码其所在块中位于它之前的所有内容，这可能需要一些时间。
preview-files = 预览文件

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = 命令
palette-placeholder = 键入命令或操作…
palette-no-match = 没有匹配的命令。
# The list of what matches what was typed, for screen readers.
palette-matches = 建议
form-no-arguments = 此命令不带参数。
form-choose = 选择…
form-default = 默认
form-one-per-line = 每行一个

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label }（双击恢复默认宽度）
splitter-hint-height = { $label }（双击恢复默认高度）

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = 打开压缩包，后量子 (age1pq1…)
key-kind-classic = 打开压缩包，经典 (age1…)，用于较旧的 age 工具
key-kind-signing = 为压缩包签名 (bzsig1…)
key-kind-short-post-quantum = 打开压缩包，后量子
key-kind-short-classic = 打开压缩包，经典
key-kind-short-signing = 为压缩包签名
key-kind-short-certificate = 证书
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }，由 { $issuer } 颁发
contact-certificate-self = { $who }，自签名
contact-certificate-until = { $text }，有效期至 { $day }
contact-certificate-expired = { $text }，已于 { $day } 过期
keys-sealed-windows = 私钥由 Windows 为你的帐户密封保存，除非你进行备份，否则永远不会离开此电脑。
keys-sealed-macos = 私钥保存在你的登录钥匙串中，除非你进行备份，否则永远不会离开这台 Mac。
keys-sealed-other = 私钥保存在只有你能读取的文件中，就像 age 和 ssh 保存其密钥的方式一样。
keys-no-clipboard-body = 单击窗口，然后重试。
keys-backup-title = 备份 { $name }
keys-backup-description = 任何拥有它的人都能打开该密钥所能打开的内容，或以你的身份签名。请离线保存在安全的地方。
keys-private-copied = 已复制私钥
keys-certificate-copied = 已复制 { $name } 的证书
keys-public-copied = 已复制 { $name } 的公钥
keys-show-private-question = 要显示 { $name } 的私钥吗？
keys-show-private-body = { $signing ->
    [yes] 任何拥有它的人都能打开它所能打开的内容，或以你的身份签名。
   *[no] 任何拥有它的人都能打开它所能打开的内容。
}
keys-show-it = 显示
keys-delete-own-signing = 你将无法再以此密钥的身份签名。
keys-delete-own = 仅能由此密钥打开的压缩包将无法再打开。
keys-delete-contact = 你创建的压缩包将不再提供它。
keys-delete-question = 要删除 { $name } 吗？
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }，添加于 { $date }
# { $reason } comes from the system, in English.
keys-refused = 可识别其签名；无法使用它加密压缩包：{ $reason }
keys-copy-certificate = 复制 { $name } 的证书
keys-copy-public = 复制 { $name } 的公钥
keys-copy-certificate-hint = 复制证书 (PEM)
keys-copy-public-hint = 复制公钥，以便共享
keys-backup-hint = 显示私钥，以便备份
keys-backup = 备份…
keys-delete-name = 删除 { $name }
keys-ready = { $name } 已准备就绪
keys-ready-signing = 在“用于签名”下选择它。
keys-ready-share = 共享其公钥，以便其他人可以使用它为你加密。
keys-make = 生成密钥
keys-name-placeholder = 名称，例如“工作”
keys-what-for = 用途
keys-make-button = 生成
keys-add = 添加密钥或证书
filter-keys-certificates = 密钥和证书
keys-one-of-yours = { $name } 是你的密钥之一
keys-add-hint = 公钥（age1…、age1pq1…、bzsig1…）或他人的证书（.cer、.crt、.der、.pem）会成为联系人；私钥则会成为你自己的密钥。
keys-whose = 所有者
keys-paste-instead = 改为粘贴
keys-key = 密钥
keys-paste-placeholder = 在此处粘贴密钥或证书
keys-from-file = 从文件…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = 可用于加密和签名
certificate-can-encrypt = 可用于加密
certificate-can-sign = 可用于签名
certificate-cant = 无法使用
certificate-key-software = 其私钥在此处
certificate-key-smart-card = 其私钥在智能卡上
certificate-key-tpm = 其私钥在 TPM 中
certificate-key-file = 其私钥在文件中
certificate-no-key = 此处没有私钥
certificate-untrusted = 不受系统信任
certificate-expired = 已过期
certificates-list-failed = 无法列出证书：{ $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = “个人”或“其他人”中没有可用于加密或签名的证书。
certificates-none-macos = 你的钥匙串中没有可用于加密或签名的证书。
certificates-none-other = 在 Linux 上，证书来自文件：请在“人员和密钥”下选择一个。
certificates-title = 证书
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = 由 { $issuer } 颁发，{ $algorithm }，有效期至 { $date }
certificate-line-store = 由 { $issuer } 颁发，{ $algorithm }，有效期至 { $date }，位于“{ $store }”中
certificate-store-other-people = 其他人
certificate-store-personal = 个人
certificate-cant-encrypt = 无法加密：{ $reason }
keys-yours = 你的密钥
# { $sealed } says where the private keys are kept.
keys-yours-description = 可用于加密压缩包的密钥，以及为压缩包签名的密钥。{ $sealed }
keys-list-failed = 无法列出你的密钥：{ $error }
keys-none = 尚无密钥。
keys-contacts = 联系人
keys-contacts-description = 他人的公钥和证书，按姓名列出，用于加密给他们以及识别他们的签名。
keys-no-contacts = 尚无联系人。
certificates-description = 系统中可以加密压缩包或为压缩包签名的证书。

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = 路径用 .. 跳出了目标位置
skip-reason-outside-dest = 指向目标位置之外
skip-reason-links-disabled = 链接已关闭
skip-reason-link-outside = 链接指向目标位置之外
skip-reason-link-target-missing = 链接目标不存在
skip-reason-invalid-path = 路径无效
skip-reason-unsupported = 不受支持
skip-reason-unreadable = 无法读取
skip-reason-exists = 已存在
skip-reason-not-newer = 现有文件不比它旧
skip-reason-blocked = 已阻止
skip-reason-link-failed = 无法创建链接
