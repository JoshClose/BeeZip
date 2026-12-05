# BeeZip in Explorer, in Traditional Chinese (zh-Hant).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = 以 BeeZip 開啟
menu-open-folder = { $count ->
   *[other] 以資料夾開啟
}
menu-extract-here = 解壓縮到這裡
menu-extract-folder = 解壓縮到「{ $name }\」
menu-extract-each = 分別解壓縮到各自的資料夾
menu-extract-to = 解壓縮到…
menu-test = { $count ->
   *[other] 測試壓縮檔
}
menu-close = 關閉
# { $name } is the new archive's file name: "photos.zip".
menu-add = 新增至「{ $name }」
menu-compress-to = 壓縮至…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = 在 BeeZip 中開啟它，即可查看其中的內容。
preview-online-only = 此檔案僅限線上使用。開啟它即可下載。
preview-turned-off = 預覽已在 BeeZip 的設定中關閉。
preview-names-encrypted = 名稱已加密。請在 BeeZip 中開啟它並輸入密碼，即可查看其中的內容。
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = 開啟它所需的時間超過預覽允許的時間。請在 BeeZip 中開啟它，即可查看其中的內容。
preview-reading = 正在讀取…
preview-empty = 其中沒有任何內容。
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip 無法讀取此檔案：{ $message }
preview-internal = 讀取時發生錯誤。
preview-stopped = { $seconds ->
   *[other] 讀取 { $seconds } 秒後已停止。請在 BeeZip 中開啟它，即可查看所有內容。
}

# The summary's labels, left of their values.
preview-label-contents = 內容
preview-label-size = 大小
preview-label-packed = 壓縮後
preview-label-method = 方法
preview-label-encrypted = 加密
preview-label-versions = 版本
preview-label-signed = 簽署
preview-label-comment = 註解

# The list's columns.
preview-column-name = 名稱
preview-column-size = 大小

# Never a signer's name: the pane checks no signature.
preview-signed-yes = 是 · 在 BeeZip 中檢查
preview-encrypted-all = 是
preview-encrypted-some = 部分檔案

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
   *[other] { $count } 個檔案
}
preview-folders = { $count ->
   *[other] { $count } 個資料夾
}
preview-links = { $count ->
   *[other] { $count } 個連結
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $folders }中的 { $files }
preview-contents-links = { $contents }，{ $links }
preview-so-far = 目前已列出 { $contents }

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent }%)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size }，共 { $count } 個分割檔
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }，固實
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · 最新 { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } 位元組
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = BeeZip 壓縮檔
type-zip = ZIP 壓縮檔
type-tar = tar 壓縮檔
type-7z = 7z 壓縮檔
type-rar = RAR 壓縮檔
type-cpio = cpio 壓縮檔
type-ar = ar 壓縮檔
type-deb = Debian 套件
type-rpm = RPM 套件
type-cab = Cabinet 檔案
type-lzh = LHA 壓縮檔
type-iso = ISO 映像檔
type-squashfs = squashfs 映像檔
type-dmg = Apple 磁碟映像檔
type-arj = ARJ 壓縮檔
type-ace = ACE 壓縮檔
type-zoo = ZOO 壓縮檔
type-arc = ARC 壓縮檔
type-pkg = macOS 套件
type-xar = XAR 壓縮檔
type-wim = WIM 映像檔
type-chm = CHM 說明檔
type-msi = Windows Installer 套件
type-nsis = NSIS 安裝程式
type-vhdx = VHDX 磁碟映像檔
type-vhd = VHD 磁碟映像檔
type-vmdk = VMDK 磁碟映像檔
type-qcow2 = QCOW2 磁碟映像檔
type-vdi = VDI 磁碟映像檔
type-fat = FAT 映像檔
type-ntfs = NTFS 映像檔
type-ext = ext2/3/4 映像檔
type-hfs = HFS+ 映像檔
type-apfs = APFS 映像檔
type-cramfs = CramFS 映像檔
type-gpt = GPT 磁碟映像檔
type-mbr = MBR 磁碟映像檔
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = 壓縮檔案
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = { $codec } 壓縮檔案
# The first part of a split archive (.001).
type-split = 分割壓縮檔，第一部分
