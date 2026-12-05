# BeeZip in Explorer, in Japanese (ja).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = BeeZip で開く
menu-open-folder = { $count ->
   *[other] フォルダーとして開く
}
menu-extract-here = ここに展開
menu-extract-folder = 「{ $name }\」に展開
menu-extract-each = 個別のフォルダーに展開
menu-extract-to = 展開先を指定…
menu-test = { $count ->
   *[other] アーカイブをテスト
}
menu-close = 閉じる
# { $name } is the new archive's file name: "photos.zip".
menu-add = 「{ $name }」に追加
menu-compress-to = 圧縮先を指定…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = BeeZip で開くと、中身を確認できます。
preview-online-only = このファイルはオンライン専用です。開くとダウンロードされます。
preview-turned-off = BeeZip の設定でプレビューがオフになっています。
preview-names-encrypted = 名前が暗号化されています。BeeZip で開いてパスワードを入力すると、中身を確認できます。
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = 開くのに、プレビューで待てる時間より長くかかりました。BeeZip で開くと、中身を確認できます。
preview-reading = 読み取り中…
preview-empty = 何も入っていません。
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip はこのファイルを読み取れません: { $message }
preview-internal = 読み取り中に問題が発生しました。
preview-stopped = { $seconds } 秒間読み取ったところで停止しました。BeeZip で開くと、すべて確認できます。

# The summary's labels, left of their values.
preview-label-contents = 内容
preview-label-size = サイズ
preview-label-packed = 圧縮サイズ
preview-label-method = 圧縮方式
preview-label-encrypted = 暗号化
preview-label-versions = バージョン
preview-label-signed = 署名
preview-label-comment = コメント

# The list's columns.
preview-column-name = 名前
preview-column-size = サイズ

# Never a signer's name: the pane checks no signature.
preview-signed-yes = はい · BeeZip で確認してください
preview-encrypted-all = はい
preview-encrypted-some = 一部のファイル

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count } 個のファイル
preview-folders = { $count } 個のフォルダー
preview-links = { $count } 個のリンク
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $folders }に { $files }
preview-contents-links = { $contents }、{ $links }
preview-so-far = { $contents } (途中まで)

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent }%)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size }、{ $count } 個に分割
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }、ソリッド
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · 最新 { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } バイト
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = BeeZip アーカイブ
type-zip = ZIP アーカイブ
type-tar = tar アーカイブ
type-7z = 7z アーカイブ
type-rar = RAR アーカイブ
type-cpio = cpio アーカイブ
type-ar = ar アーカイブ
type-deb = Debian パッケージ
type-rpm = RPM パッケージ
type-cab = キャビネット ファイル
type-lzh = LHA アーカイブ
type-iso = ISO イメージ
type-squashfs = squashfs イメージ
type-dmg = Apple ディスク イメージ
type-arj = ARJ アーカイブ
type-ace = ACE アーカイブ
type-zoo = ZOO アーカイブ
type-arc = ARC アーカイブ
type-pkg = macOS パッケージ
type-xar = XAR アーカイブ
type-wim = WIM イメージ
type-chm = CHM ヘルプ ファイル
type-msi = Windows インストーラー パッケージ
type-nsis = NSIS インストーラー
type-vhdx = VHDX ディスク イメージ
type-vhd = VHD ディスク イメージ
type-vmdk = VMDK ディスク イメージ
type-qcow2 = QCOW2 ディスク イメージ
type-vdi = VDI ディスク イメージ
type-fat = FAT イメージ
type-ntfs = NTFS イメージ
type-ext = ext2/3/4 イメージ
type-hfs = HFS+ イメージ
type-apfs = APFS イメージ
type-cramfs = CramFS イメージ
type-gpt = GPT ディスク イメージ
type-mbr = MBR ディスク イメージ
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = 圧縮ファイル
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = { $codec } 圧縮ファイル
# The first part of a split archive (.001).
type-split = 分割アーカイブ (最初のパート)
