# BeeZip in Explorer, in Simplified Chinese (zh-Hans).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = 使用 BeeZip 打开
menu-open-folder = { $count ->
   *[other] 作为文件夹打开
}
menu-extract-here = 解压缩到此处
menu-extract-folder = 解压缩到“{ $name }\”
menu-extract-each = 分别解压缩到各自的文件夹
menu-extract-to = 解压缩到…
menu-test = { $count ->
   *[other] 测试压缩包
}
menu-close = 关闭
# { $name } is the new archive's file name: "photos.zip".
menu-add = 添加到“{ $name }”
menu-compress-to = 压缩为…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = 在 BeeZip 中打开它以查看其中的内容。
preview-online-only = 此文件仅联机可用。打开它即可下载。
preview-turned-off = 预览已在 BeeZip 的设置中关闭。
preview-names-encrypted = 名称已加密。在 BeeZip 中打开它并输入密码，以查看其中的内容。
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = 打开它所用的时间超过了预览允许的时间。在 BeeZip 中打开它以查看其中的内容。
preview-reading = 正在读取…
preview-empty = 其中没有任何内容。
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip 无法读取此文件：{ $message }
preview-internal = 读取时出现问题。
preview-stopped = { $seconds ->
   *[other] 读取 { $seconds } 秒后已停止。在 BeeZip 中打开它以查看全部内容。
}

# The summary's labels, left of their values.
preview-label-contents = 内容
preview-label-size = 大小
preview-label-packed = 压缩后
preview-label-method = 方法
preview-label-encrypted = 加密
preview-label-versions = 版本
preview-label-signed = 签名
preview-label-comment = 注释

# The list's columns.
preview-column-name = 名称
preview-column-size = 大小

# Never a signer's name: the pane checks no signature.
preview-signed-yes = 是 · 在 BeeZip 中检查
preview-encrypted-all = 是
preview-encrypted-some = 部分文件

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
   *[other] { $count } 个文件
}
preview-folders = { $count ->
   *[other] { $count } 个文件夹
}
preview-links = { $count ->
   *[other] { $count } 个链接
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $folders }中的 { $files }
preview-contents-links = { $contents }，{ $links }
preview-so-far = 目前已列出 { $contents }

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent }%)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size }，共 { $count } 个分卷
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }，固实
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · 最新 { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } 字节
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = BeeZip 压缩包
type-zip = ZIP 压缩包
type-tar = tar 压缩包
type-7z = 7z 压缩包
type-rar = RAR 压缩包
type-cpio = cpio 压缩包
type-ar = ar 压缩包
type-deb = Debian 软件包
type-rpm = RPM 软件包
type-cab = Cabinet 文件
type-lzh = LHA 压缩包
type-iso = ISO 映像
type-squashfs = squashfs 映像
type-dmg = Apple 磁盘映像
type-arj = ARJ 压缩包
type-ace = ACE 压缩包
type-zoo = ZOO 压缩包
type-arc = ARC 压缩包
type-pkg = macOS 软件包
type-xar = XAR 压缩包
type-wim = WIM 映像
type-chm = CHM 帮助文件
type-msi = Windows Installer 程序包
type-nsis = NSIS 安装程序
type-vhdx = VHDX 磁盘映像
type-vhd = VHD 磁盘映像
type-vmdk = VMDK 磁盘映像
type-qcow2 = QCOW2 磁盘映像
type-vdi = VDI 磁盘映像
type-fat = FAT 映像
type-ntfs = NTFS 映像
type-ext = ext2/3/4 映像
type-hfs = HFS+ 映像
type-apfs = APFS 映像
type-cramfs = CramFS 映像
type-gpt = GPT 磁盘映像
type-mbr = MBR 磁盘映像
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = 压缩文件
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = { $codec } 压缩文件
# The first part of a split archive (.001).
type-split = 分卷压缩包，第一卷
