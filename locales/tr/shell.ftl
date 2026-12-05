# BeeZip in Explorer, in Turkish (tr).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = BeeZip ile aç
menu-open-folder = { $count ->
    [one] Klasör olarak aç
   *[other] Klasörler olarak aç
}
menu-extract-here = Buraya ayıkla
menu-extract-folder = "{ $name }\" klasörüne ayıkla
menu-extract-each = Her birini kendi klasörüne ayıkla
menu-extract-to = Şuraya ayıkla…
menu-test = { $count ->
    [one] Arşivi test et
   *[other] Arşivleri test et
}
menu-close = Kapat
# { $name } is the new archive's file name: "photos.zip".
menu-add = "{ $name }" arşivine ekle
menu-compress-to = Sıkıştır…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = İçinde ne olduğunu görmek için BeeZip'te açın.
preview-online-only = Bu dosya yalnızca çevrimiçi kullanılabilir. İndirmek için açın.
preview-turned-off = Önizlemeler BeeZip'in ayarlarında kapalı.
preview-names-encrypted = Adlar şifrelenmiş. İçinde ne olduğunu görmek için BeeZip'te açıp parolayı girin.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = Açılması, bir önizlemeye ayrılan süreden uzun sürdü. İçinde ne olduğunu görmek için BeeZip'te açın.
preview-reading = Okunuyor…
preview-empty = İçinde hiçbir şey yok.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip bunu okuyamıyor: { $message }
preview-internal = okunurken bir sorun oluştu.
preview-stopped = { $seconds ->
    [one] { $seconds } saniye okunduktan sonra durduruldu. Tümünü görmek için BeeZip'te açın.
   *[other] { $seconds } saniye okunduktan sonra durduruldu. Tümünü görmek için BeeZip'te açın.
}

# The summary's labels, left of their values.
preview-label-contents = İçerik
preview-label-size = Boyut
preview-label-packed = Sıkıştırılmış
preview-label-method = Yöntem
preview-label-encrypted = Şifrelenmiş
preview-label-versions = Sürümler
preview-label-signed = İmzalı
preview-label-comment = Açıklama

# The list's columns.
preview-column-name = Ad
preview-column-size = Boyut

# Never a signer's name: the pane checks no signature.
preview-signed-yes = Evet · BeeZip'te denetleyin
preview-encrypted-all = Evet
preview-encrypted-some = Bazı dosyalar

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count ->
    [one] { $count } dosya
   *[other] { $count } dosya
}
preview-folders = { $count ->
    [one] { $count } klasör
   *[other] { $count } klasör
}
preview-links = { $count ->
    [one] { $count } bağlantı
   *[other] { $count } bağlantı
}
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $folders } içinde { $files }
preview-contents-links = { $contents }, { $links }
preview-so-far = Şu ana kadar { $contents }

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } (%{ $percent })
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size }, { $count } parça hâlinde
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, katı
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · en son { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } bayt
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = BeeZip arşivi
type-zip = ZIP arşivi
type-tar = tar arşivi
type-7z = 7z arşivi
type-rar = RAR arşivi
type-cpio = cpio arşivi
type-ar = ar arşivi
type-deb = Debian paketi
type-rpm = RPM paketi
type-cab = Cabinet dosyası
type-lzh = LHA arşivi
type-iso = ISO görüntüsü
type-squashfs = squashfs görüntüsü
type-dmg = Apple disk görüntüsü
type-arj = ARJ arşivi
type-ace = ACE arşivi
type-zoo = ZOO arşivi
type-arc = ARC arşivi
type-pkg = macOS paketi
type-xar = XAR arşivi
type-wim = WIM görüntüsü
type-chm = CHM yardım dosyası
type-msi = Windows Installer paketi
type-nsis = NSIS yükleyicisi
type-vhdx = VHDX disk görüntüsü
type-vhd = VHD disk görüntüsü
type-vmdk = VMDK disk görüntüsü
type-qcow2 = QCOW2 disk görüntüsü
type-vdi = VDI disk görüntüsü
type-fat = FAT görüntüsü
type-ntfs = NTFS görüntüsü
type-ext = ext2/3/4 görüntüsü
type-hfs = HFS+ görüntüsü
type-apfs = APFS görüntüsü
type-cramfs = CramFS görüntüsü
type-gpt = GPT disk görüntüsü
type-mbr = MBR disk görüntüsü
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = Sıkıştırılmış dosya
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = { $codec } ile sıkıştırılmış dosya
# The first part of a split archive (.001).
type-split = Bölünmüş arşiv, ilk parça
