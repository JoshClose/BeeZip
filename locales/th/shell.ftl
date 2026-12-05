# BeeZip in Explorer, in Thai (th).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = เปิดด้วย BeeZip
menu-open-folder = { $count ->
   *[other] เปิดเป็นโฟลเดอร์
}
menu-extract-here = แยกที่นี่
menu-extract-folder = แยกไปยัง “{ $name }\”
menu-extract-each = แยกแต่ละไฟล์ไปยังโฟลเดอร์ของตัวเอง
menu-extract-to = แยกไปยัง…
menu-test = { $count ->
   *[other] ทดสอบไฟล์บีบอัด
}
menu-close = ปิด
# { $name } is the new archive's file name: "photos.zip".
menu-add = เพิ่มลงใน “{ $name }”
menu-compress-to = บีบอัดเป็น…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = เปิดใน BeeZip เพื่อดูว่ามีอะไรอยู่ภายใน
preview-online-only = ไฟล์นี้เป็นแบบออนไลน์เท่านั้น เปิดไฟล์เพื่อดาวน์โหลด
preview-turned-off = การแสดงตัวอย่างถูกปิดอยู่ในการตั้งค่าของ BeeZip
preview-names-encrypted = ชื่อถูกเข้ารหัสลับ เปิดใน BeeZip แล้วใส่รหัสผ่านเพื่อดูว่ามีอะไรอยู่ภายใน
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = การเปิดใช้เวลานานเกินกว่าที่การแสดงตัวอย่างจะรอได้ เปิดใน BeeZip เพื่อดูว่ามีอะไรอยู่ภายใน
preview-reading = กำลังอ่าน…
preview-empty = ไม่มีอะไรอยู่ภายใน
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip อ่านไฟล์นี้ไม่ได้: { $message }
preview-internal = เกิดข้อผิดพลาดขณะอ่าน
preview-stopped = หยุดหลังจากอ่านไป { $seconds } วินาที เปิดใน BeeZip เพื่อดูทั้งหมด

# The summary's labels, left of their values.
preview-label-contents = เนื้อหา
preview-label-size = ขนาด
preview-label-packed = ขนาดบีบอัด
preview-label-method = วิธีการ
preview-label-encrypted = เข้ารหัสลับ
preview-label-versions = เวอร์ชัน
preview-label-signed = ลงนาม
preview-label-comment = ข้อคิดเห็น

# The list's columns.
preview-column-name = ชื่อ
preview-column-size = ขนาด

# Never a signer's name: the pane checks no signature.
preview-signed-yes = ใช่ · ตรวจสอบใน BeeZip
preview-encrypted-all = ใช่
preview-encrypted-some = บางไฟล์

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = { $count } ไฟล์
preview-folders = { $count } โฟลเดอร์
preview-links = { $count } ลิงก์
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $files } ใน { $folders }
preview-contents-links = { $contents }, { $links }
preview-so-far = { $contents } (เท่าที่อ่านได้)

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size } ({ $percent }%)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size } ใน { $count } ส่วน
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, โซลิด
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · ล่าสุด { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n } ไบต์
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = ไฟล์บีบอัด BeeZip
type-zip = ไฟล์บีบอัด ZIP
type-tar = ไฟล์บีบอัด tar
type-7z = ไฟล์บีบอัด 7z
type-rar = ไฟล์บีบอัด RAR
type-cpio = ไฟล์บีบอัด cpio
type-ar = ไฟล์บีบอัด ar
type-deb = แพคเกจ Debian
type-rpm = แพคเกจ RPM
type-cab = ไฟล์ Cabinet
type-lzh = ไฟล์บีบอัด LHA
type-iso = อิมเมจ ISO
type-squashfs = อิมเมจ squashfs
type-dmg = อิมเมจดิสก์ของ Apple
type-arj = ไฟล์บีบอัด ARJ
type-ace = ไฟล์บีบอัด ACE
type-zoo = ไฟล์บีบอัด ZOO
type-arc = ไฟล์บีบอัด ARC
type-pkg = แพคเกจ macOS
type-xar = ไฟล์บีบอัด XAR
type-wim = อิมเมจ WIM
type-chm = ไฟล์วิธีใช้ CHM
type-msi = แพคเกจ Windows Installer
type-nsis = ตัวติดตั้ง NSIS
type-vhdx = อิมเมจดิสก์ VHDX
type-vhd = อิมเมจดิสก์ VHD
type-vmdk = อิมเมจดิสก์ VMDK
type-qcow2 = อิมเมจดิสก์ QCOW2
type-vdi = อิมเมจดิสก์ VDI
type-fat = อิมเมจ FAT
type-ntfs = อิมเมจ NTFS
type-ext = อิมเมจ ext2/3/4
type-hfs = อิมเมจ HFS+
type-apfs = อิมเมจ APFS
type-cramfs = อิมเมจ CramFS
type-gpt = อิมเมจดิสก์ GPT
type-mbr = อิมเมจดิสก์ MBR
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = ไฟล์ที่บีบอัด
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = ไฟล์ที่บีบอัดด้วย { $codec }
# The first part of a split archive (.001).
type-split = ไฟล์บีบอัดแบบแบ่งส่วน ส่วนแรก
