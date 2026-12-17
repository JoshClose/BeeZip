# BeeZip's app, in Thai (th).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (th): the words this translation uses throughout.
# archive → ไฟล์บีบอัด (a file compressed on its own → ไฟล์ที่บีบอัด)
# entry → รายการ
# item (a file or folder, as Explorer counts them) → รายการ
# file → ไฟล์
# folder → โฟลเดอร์
# extract → แยก (as Explorer's "แยกทั้งหมด")
# compress → บีบอัด; decompress → คลายการบีบอัด
# add → เพิ่ม
# open → เปิด
# test → ทดสอบ
# convert → แปลง
# repair → ซ่อมแซม
# mend → ซ่อม; rebuild (damaged parts) → สร้างขึ้นใหม่
# recovery data → ข้อมูลการกู้คืน (a RAR's recovery record → ระเบียนการกู้คืน)
# recovery key → คีย์การกู้คืน (as BitLocker's)
# password → รหัสผ่าน
# key → คีย์
# public key → คีย์สาธารณะ; private key → คีย์ส่วนตัว; signing key → คีย์การลงนาม
# contact → ผู้ติดต่อ
# certificate → ใบรับรอง
# fingerprint (of a key) → ลายนิ้วมือ
# signature / sign → ลายเซ็น / ลงนาม; signer → ผู้ลงนาม
# encrypt / encrypted → เข้ารหัสลับ / ที่เข้ารหัสลับ (as Windows writes it; kept apart from
# a name encoding → การเข้ารหัสอักขระ)
# encrypt to (someone's key or certificate) → เข้ารหัสลับสำหรับ
# unlock → ปลดล็อก
# way in → วิธีปลดล็อก
# who can open (the dialog) → ผู้ที่เปิดได้
# overwrite → เขียนทับ; replace → แทนที่; keep both → เก็บไว้ทั้งคู่
# skip → ข้าม
# job → งาน (job window → หน้าต่างงาน); a job's title is a noun: "การแยก photos.zip"
# version → เวอร์ชัน
# compact → กระชับ (as Access names it)
# cut short (an edit) → ถูกขัดจังหวะ; cut back (to a version) → ย้อนกลับ
# in place → ในที่เดิม
# damaged / damage → เสียหาย / ความเสียหาย; damaged place → จุดที่เสียหาย
# settings → การตั้งค่า
# preview → ตัวอย่าง, การแสดงตัวอย่าง
# preview pane → บานหน้าต่างแสดงตัวอย่าง
# right-click menu → เมนูคลิกขวา
# Explorer → ตัวสำรวจไฟล์
# open as a folder → เปิดเป็นโฟลเดอร์
# put in archive → ใส่ลงในไฟล์บีบอัด
# mark of the web → เครื่องหมายเว็บ (Mark of the Web); Settings' "Downloaded mark" →
# เครื่องหมายการดาวน์โหลด
# volume, part (of a split archive) → ส่วน; split → แบ่ง
# copy (of BeeZip) → สำเนา (as "Windows สำเนานี้")
# compression level → ระดับการบีบอัด, ระดับ
# solid → โซลิด
# codec → โคเดก
# benchmark → ทดสอบประสิทธิภาพ; its sample → ข้อมูลตัวอย่าง (kept apart from a preview)
# tab → แท็บ
# command line → บรรทัดคำสั่ง
# portable (copy) → แบบพกพา
# This PC → พีซีเครื่องนี้
# security key → คีย์ความปลอดภัย
# post-quantum / classic → หลังควอนตัม / แบบดั้งเดิม
# Projected File System → Projected File System (as Windows Features lists it)
# Default apps → แอปเริ่มต้น
# restart → เริ่มระบบใหม่ (Windows, as its Power menu says); เริ่มใหม่ (BeeZip)
# expand / collapse (a folder in the tree) → ขยาย / ยุบ
# KiB, MiB, GiB, TiB, PiB → KB, MB, GB, TB, PB; B → ไบต์ (as Explorer shows sizes)
# s, min, h → วินาที, นาที, ชั่วโมง
# Ctrl, Del, Backspace → Ctrl, Del, Backspace (as Thai keyboards label them)
# Address: "คุณ", only where a sentence needs it. Quotation marks: “…”. No full stop: a
# sentence ends with a space, and a question with "หรือไม่", as Thai Windows writes them.
# Numbers: Western digits, with a space on each side, and the counted noun after: "3 ไฟล์".

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip ไม่พบสิ่งที่ระบุ
error-UnsupportedFormat = BeeZip เปิดไฟล์ชนิดนี้ไม่ได้
error-UnsupportedOperation = BeeZip ทำสิ่งนั้นกับไฟล์บีบอัดนี้ไม่ได้
error-PasswordRequired = ต้องใช้รหัสผ่าน
error-WrongPassword = รหัสผ่านไม่ถูกต้อง
error-Corrupt = ไฟล์บีบอัดเสียหาย
error-OutsideSandbox = ตำแหน่งนั้นอยู่นอกโฟลเดอร์ที่ BeeZip ได้รับอนุญาตให้เขียนในที่นี้
error-KeyRequired = ข้อมูลนี้ถูกเข้ารหัสลับ และไม่มีสิ่งใดในเครื่องนี้ที่เปิดได้
error-SignatureRequired = ไม่ได้ลงนามโดยผู้ลงนามที่กำหนด
error-Conflict = มีบางอย่างอยู่ที่นั่นแล้ว
error-LimitExceeded = เกินขีดจำกัดข้อหนึ่งของ BeeZip
error-Cancelled = ยกเลิกแล้ว
error-BackendUnavailable = สิ่งที่ BeeZip ต้องใช้สำหรับการทำงานนี้ไม่พร้อมใช้งาน
error-Io = การอ่านหรือเขียนไฟล์ล้มเหลว
error-Unsafe = บางรายการถูกละไว้ เพราะการแยกรายการเหล่านั้นไม่ปลอดภัย
error-InvalidArgs = BeeZip ได้รับคำขอให้ทำสิ่งที่ทำไม่ได้
error-Internal = เกิดข้อผิดพลาดภายใน BeeZip

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = รายการที่เสียหาย { $count } รายการ ({ $what })
error-already-exists = มี `{ $path }` อยู่แล้ว
# { $dest } is the folder the files went to.
error-unsafe-skipped = ข้ามรายการที่ไม่ปลอดภัย { $count } รายการ และแยก { $files } ไฟล์ไปยัง { $dest } แล้ว
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = ไม่ได้แยก `{ $entry }`: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error } ไฟล์บีบอัดนี้มีข้อมูลการกู้คืน ซึ่งอาจซ่อมได้: { $command }
error-recovery-mends = { $error } ไฟล์บีบอัดเสียหาย { $places } จุด ({ $size }) และข้อมูลการกู้คืนซ่อมได้: { $command }
error-recovery-mends-itself = { $error } ข้อมูลการกู้คืนเองเสียหาย { $places } จุด และข้อมูลการกู้คืนซ่อมได้: { $command }
error-recovery-too-much = { $error } ไฟล์บีบอัดเสียหาย { $places } จุด ({ $size }) ซึ่งมากกว่าที่ข้อมูลการกู้คืนซ่อมได้ (สูงสุด { $most } จุด หรือ { $run } ต่อเนื่องกัน) จึงซ่อมไม่ได้
error-recovery-too-much-itself = { $error } ข้อมูลการกู้คืนเองเสียหาย { $places } จุด ซึ่งมากกว่าที่ข้อมูลการกู้คืนซ่อมได้ (สูงสุด { $most } จุด หรือ { $run } ต่อเนื่องกัน) จึงซ่อมไม่ได้
error-recovery-no-damage = { $error } ข้อมูลการกู้คืนไม่พบความเสียหายในส่วนที่ครอบคลุม จึงซ่อมสิ่งนี้ไม่ได้

## The welcome screen, shown with no archive open.

welcome-drop-here = วางไฟล์ที่นี่
welcome-drop-to-open = วางเพื่อเปิด
welcome-intro = วางไฟล์บีบอัดเพื่อเรียกดู หรือวางไฟล์และโฟลเดอร์เพื่อรวมเป็นไฟล์บีบอัดใหม่ BeeZip อ่านได้ทั้ง zip, 7z, RAR, tar และไฟล์ที่บีบอัด รวมถึงไฟล์บีบอัดแบบแบ่งส่วน
welcome-open = เปิดไฟล์บีบอัด…
welcome-open-as-folder = เปิดเป็นโฟลเดอร์…
welcome-open-as-folder-title = แสดงไฟล์บีบอัดเป็นโฟลเดอร์ที่โปรแกรมใดก็ใช้ได้
welcome-new = ไฟล์บีบอัดใหม่…
welcome-settings = การตั้งค่า
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K แสดงคำสั่งทั้งหมด

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = เปิดไฟล์บีบอัดด้วย BeeZip หรือไม่
default-app-choose = เลือก BeeZip…
default-app-not-now = ไม่ใช่ตอนนี้
default-app-close = ปิด
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Windows ให้คุณเลือก BeeZip สำหรับไฟล์แต่ละชนิดที่คุณใช้ โดยไปที่หน้าของ BeeZip ในการตั้งค่า
default-app-windows-settings = Windows ให้คุณเลือก BeeZip สำหรับไฟล์แต่ละชนิดที่คุณใช้ โดยไปที่ การตั้งค่า → แอป → แอปเริ่มต้น
default-app-other = BeeZip จะเป็นแอปสำหรับ zip, 7z, tar และไฟล์บีบอัดอื่นๆ ที่อ่านได้
default-app-macos = BeeZip จะเป็นแอปสำหรับ zip, 7z, tar และไฟล์บีบอัดอื่นๆ ที่อ่านได้ macOS อาจขอให้คุณยืนยัน
default-app-choosing = กำลังเลือก BeeZip
default-app-another = แอปอื่น

opening-title = การเปิดไฟล์บีบอัด
opening-description = { $platform ->
    [windows] แอปที่ตัวสำรวจไฟล์ใช้เปิดไฟล์บีบอัดแต่ละชนิด
    [macos] แอปที่ Finder ใช้เปิดไฟล์บีบอัดแต่ละชนิด
   *[other] แอปที่ตัวจัดการไฟล์ของคุณใช้เปิดไฟล์บีบอัดแต่ละชนิด
}
opening-now = ตอนนี้
opening-checking = กำลังตรวจสอบ…
opening-check-failed = ตรวจสอบไม่ได้: { $error }
opening-unknown = ระบบไม่ได้ระบุว่าแอปใดเปิดไฟล์แต่ละชนิด
opening-windows-asks = Windows จะถาม
opening-no-app = ไม่มีแอป
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = BeeZip จาก Microsoft Store
opening-copy-in = BeeZip ใน { $folder }
opening-another-copy = BeeZip อีกสำเนาหนึ่ง
opening-no-types = ยังไม่มีชนิดไฟล์
opening-not-installed = BeeZip สำเนานี้ไม่ได้ติดตั้งไว้ จึงไม่เปลี่ยนแอปที่ใช้เปิดไฟล์แต่ละชนิด
opening-default-apps = แอปเริ่มต้น
opening-default-apps-title = หน้าของ BeeZip ในการตั้งค่าของ Windows ซึ่งคุณเลือก BeeZip สำหรับแต่ละชนิดได้
opening-with-beezip = เปิดไฟล์บีบอัดด้วย BeeZip

## Settings. A `$platform` is windows, macos or linux.

settings-title = การตั้งค่า
settings-description = ระบบจะบันทึกการเปลี่ยนแปลงทันทีที่คุณทำ
settings-created-later = (สร้างขึ้นเมื่อคุณเปลี่ยนการตั้งค่า)
settings-open-config = เปิด config.toml
settings-opening-config = กำลังเปิด config.toml
settings-show-in-folder = แสดงในโฟลเดอร์
settings-showing-config = กำลังแสดง config.toml
settings-done = เสร็จสิ้น
settings-load-failed = อ่านการตั้งค่าไม่ได้: { $error }
settings-config-broken = ใช้ config.toml ไม่ได้ BeeZip จึงใช้ค่าเริ่มต้นจนกว่าจะแก้ไขไฟล์ การเปลี่ยนการตั้งค่าที่นี่จะแก้ไขไฟล์ให้ หากไฟล์ยังเป็น TOML ที่ถูกต้อง
settings-paths-none = ไม่มี

settings-appearance = ลักษณะที่ปรากฏ
settings-theme = ธีม
settings-theme-hint = { $platform ->
    [macos] “ระบบ” ใช้โหมดสว่างหรือมืดตาม macOS
    [linux] “ระบบ” ใช้โหมดสว่างหรือมืดตามระบบ
   *[windows] “ระบบ” ใช้โหมดสว่างหรือมืดตาม Windows
}
theme-system = ระบบ
theme-light = สว่าง
theme-dark = มืด

settings-language = ภาษา
settings-language-system = { $platform ->
    [macos] เหมือนกับ macOS ({ $name })
    [linux] เหมือนกับระบบ ({ $name })
   *[windows] เหมือนกับ Windows ({ $name })
}
settings-language-hint = { $platform ->
    [windows] ใช้กับแอป หน้าต่างงาน เมนูของตัวสำรวจไฟล์ และบานหน้าต่างแสดงตัวอย่าง บรรทัดคำสั่งยังคงเป็นภาษาอังกฤษ
   *[other] ใช้กับแอป บรรทัดคำสั่งยังคงเป็นภาษาอังกฤษ
}
# Shown under the Language setting in every language but English.
settings-language-ai = แปลโดย Claude (AI)
settings-language-correct = เสนอการแก้ไขคำแปล
settings-language-pseudo = ภาษาจำลอง สำหรับการทดสอบ

settings-extracting = การแยก
settings-extract-overwrite = เมื่อมีไฟล์อยู่แล้ว
overwrite-ask = ถาม
overwrite-always = แทนที่
overwrite-newer = แทนที่หากสำเนาในไฟล์บีบอัดใหม่กว่า
overwrite-rename = เก็บไว้ทั้งคู่ โดยเปลี่ยนชื่อไฟล์ใหม่
overwrite-never = เก็บไฟล์ที่มีอยู่ไว้
settings-links = ลิงก์
settings-links-hint = เมื่อปิดไว้ ลิงก์สัญลักษณ์และฮาร์ดลิงก์ในไฟล์บีบอัดจะถูกข้าม
settings-links-check = สร้างลิงก์ที่อยู่ในไฟล์บีบอัด
settings-motw = เครื่องหมายการดาวน์โหลด
settings-motw-hint = { $platform ->
    [macos] macOS จะตรวจสอบแอปที่มีเครื่องหมายว่าดาวน์โหลดจากอินเทอร์เน็ตก่อนเปิดครั้งแรก
   *[other] Windows จะเตือนก่อนเปิดไฟล์ที่มีเครื่องหมายว่าดาวน์โหลดจากอินเทอร์เน็ต
}
settings-motw-all = { $platform ->
    [macos] คงเครื่องหมายไว้ในไฟล์ที่แยกออกมา เหมือนที่ Archive Utility ทำ
   *[other] คงเครื่องหมายไว้ในไฟล์ที่แยกออกมา เหมือนที่ตัวสำรวจไฟล์ทำ
}
settings-motw-none = ไม่ใส่เครื่องหมาย
settings-names = การเข้ารหัสอักขระของชื่อ
settings-names-hint = สำหรับชื่อที่ไฟล์บีบอัดเก็บเป็นไบต์: zip ที่ไม่มีแฟล็ก UTF-8 และ tar แต่ละแท็บเลือกเองได้
settings-threads = เธรด
settings-extract-threads-hint = สำหรับ zip และ xz ค่า 0 คือหนึ่งเธรดต่อคอร์ ค่า 1 คือใช้เธรดเดียว

settings-editing = การแก้ไข
settings-editing-description = การเพิ่มไฟล์ลงในไฟล์บีบอัด จากกล่องโต้ตอบการเพิ่มหรือ beezip add
settings-edit-overwrite = เมื่อมีรายการอยู่แล้ว

settings-creating = การสร้าง
settings-create-threads-hint = ค่า 0 คือหนึ่งเธรดต่อคอร์
settings-recovery = ข้อมูลการกู้คืน
settings-recovery-hint = สำหรับไฟล์บีบอัด .bhive ใหม่ จาก “ไฟล์บีบอัดใหม่” และบรรทัดคำสั่ง: ทำให้ “ซ่อมแซม” สร้างส่วนที่เสียหายขึ้นใหม่ได้ครบทุกไบต์
settings-codec = โคเดกสำหรับไฟล์เดี่ยว
settings-codec-hint = โคเดกที่ beezip compress ใช้เมื่อไม่ได้ระบุโคเดก

settings-levels = ระดับการบีบอัด
settings-levels-description = { $platform ->
    [windows] ระดับที่ BeeZip ใช้บีบอัดเมื่อคุณไม่ได้เลือก เช่น จากเมนูของตัวสำรวจไฟล์หรือบรรทัดคำสั่ง “ไฟล์บีบอัดใหม่” และ “เพิ่มไฟล์” ก็เริ่มต้นที่ระดับนี้ ระดับต่ำจะเร็วกว่า ระดับสูงได้ไฟล์ที่เล็กกว่า จนกว่าคุณจะเลื่อนแถบเลื่อน แต่ละรูปแบบจะใช้ค่าเริ่มต้นของตัวเอง
   *[other] ระดับที่ BeeZip ใช้บีบอัดเมื่อคุณไม่ได้เลือก เช่น จากบรรทัดคำสั่ง “ไฟล์บีบอัดใหม่” และ “เพิ่มไฟล์” ก็เริ่มต้นที่ระดับนี้ ระดับต่ำจะเร็วกว่า ระดับสูงได้ไฟล์ที่เล็กกว่า จนกว่าคุณจะเลื่อนแถบเลื่อน แต่ละรูปแบบจะใช้ค่าเริ่มต้นของตัวเอง
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = สำหรับ{ $what }
settings-levels-and = { $first } และ{ $second }
settings-levels-files = ไฟล์ { $list }
settings-levels-streams = สตรีม { $name }
settings-levels-archives = ไฟล์บีบอัด { $list }
settings-levels-default-of = ค่าเริ่มต้นของ { $name } คือ { $level }
level-default = { $level } (ค่าเริ่มต้น)
level-reset = คืนค่า { $name } เป็นค่าเริ่มต้น
level-reset-all-title = กลับไปใช้ค่าเริ่มต้น
level-reset-title = กลับไปใช้ค่าเริ่มต้น { $level }

settings-limits = ขีดจำกัด
settings-limits-description = สิ่งที่หยุด zip bomb และไฟล์บีบอัดที่ขยายตัวไม่หยุด ปล่อยว่างไว้เพื่อคืนค่าขีดจำกัดเป็นค่าเริ่มต้น
settings-expansion = การขยายตัว
settings-expansion-hint = ขนาดที่ไฟล์บีบอัดขยายได้มากที่สุด: ขนาดเมื่อแยกออกมาเทียบกับขนาดที่บีบอัด
settings-entries = รายการ
settings-entries-hint = จำนวนรายการมากที่สุดที่ไฟล์บีบอัดหนึ่งมีได้
settings-memory = หน่วยความจำของตัวถอดรหัส
settings-memory-hint = หน่วยเป็น MB สำหรับตัวถอดรหัสแต่ละตัว
settings-total = ขนาดรวม
settings-total-hint = ขนาดมากที่สุดที่งานหนึ่งแยกออกมาได้ หน่วยเป็นไบต์
settings-unlimited = ไม่จำกัด

settings-job-windows = หน้าต่างงาน
settings-job-windows-description = เมนูของตัวสำรวจไฟล์เปิดหน้าต่างหนึ่งต่อการคลิกแต่ละครั้ง: “แยกที่นี่” “ทดสอบไฟล์บีบอัด” “เพิ่มลงใน…”
settings-when-done = เมื่อเสร็จแล้ว
settings-close-when-done = ปิดหน้าต่างเมื่อทำงานสำเร็จ หากไม่มีสิ่งใดถูกข้ามหรือเปลี่ยนชื่อ

settings-store = Microsoft Store
settings-store-description = Microsoft Store จะอัปเดต BeeZip สำเนานี้ให้เป็นปัจจุบัน
settings-store-local-cache = การตั้งค่าเหล่านี้อยู่ในโฟลเดอร์ของแพคเกจ Store เอง ซึ่ง Windows จะลบออกเมื่อถอนการติดตั้ง BeeZip
settings-updates = การอัปเดต
settings-updates-description = BeeZip จะสอบถาม GitHub เพื่อหาเวอร์ชันล่าสุด การอัปเดตจะถูกดาวน์โหลดและติดตั้งเมื่อคุณคลิกเท่านั้น
settings-look-for-updates = ตรวจหาการอัปเดต
settings-updates-check = เมื่อ BeeZip เริ่มทำงาน ไม่เกินวันละครั้ง

settings-mcp = เซิร์ฟเวอร์ MCP
settings-mcp-description = สำหรับ beezip mcp ที่ผู้ช่วย AI ใช้ แฟล็ก --root และ --read-only ของคำสั่งนั้นมีผลเหนือการตั้งค่าเหล่านี้
settings-mcp-roots = เขียนได้ภายใต้
settings-mcp-roots-hint = หนึ่งโฟลเดอร์ต่อบรรทัด หากไม่มีเลย ผู้ช่วยจะอ่านไฟล์บีบอัดได้แต่เขียนอะไรไม่ได้
settings-read-only = อ่านอย่างเดียว
settings-read-only-check = เสนอเฉพาะคำสั่งที่ไม่เขียนข้อมูล

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = เมนูของตัวสำรวจไฟล์
explorer-description = รายการของ BeeZip ในเมนูคลิกขวาของตัวสำรวจไฟล์ และบานหน้าต่างแสดงตัวอย่าง สำหรับบัญชี Windows ของคุณ
explorer-menu = เมนู
explorer-checking = กำลังตรวจสอบ…
explorer-only-windows = เมนูของตัวสำรวจไฟล์มีเฉพาะบน Windows
explorer-check-failed = ตรวจสอบเมนูไม่ได้: { $error }
explorer-installed-top = ติดตั้งแล้ว: รายการอยู่ที่ระดับบนสุด
explorer-installed-submenu = ติดตั้งแล้ว: เมนูย่อย “BeeZip”
explorer-installed-modern-dev = ติดตั้งแล้ว: เมนูของ Windows 11 ในรูปแพคเกจสำหรับการพัฒนา
explorer-installed-modern = ติดตั้งแล้ว: เมนูของ Windows 11
explorer-from-store = มาจากแพคเกจ Microsoft Store
explorer-not-installed = ไม่ได้ติดตั้ง
explorer-other-store = มีการติดตั้ง BeeZip จาก Microsoft Store ไว้ด้วย ตัวสำรวจไฟล์จึงแสดงเมนู BeeZip สองเมนู ถอนการติดตั้งตัวใดตัวหนึ่ง
explorer-other-installer = BeeZip จากตัวติดตั้งหรือสำเนาแบบพกพาก็มีเมนูด้วย ตัวสำรวจไฟล์จึงแสดงเมนู BeeZip สองเมนู ถอนการติดตั้งตัวใดตัวหนึ่ง หรือเอาเมนูออกในการตั้งค่าของสำเนานั้น
explorer-install-question = เพิ่ม BeeZip ลงในเมนูคลิกขวาของตัวสำรวจไฟล์หรือไม่
explorer-install = ติดตั้ง
explorer-repair-question = ลงทะเบียนเมนูของ BeeZip ในตัวสำรวจไฟล์อีกครั้งหรือไม่ วิธีนี้แก้ไขเมนูที่หยุดทำงาน
explorer-repair = ซ่อมแซม
explorer-remove-question = เอา BeeZip ออกจากเมนูคลิกขวาของตัวสำรวจไฟล์หรือไม่ การตั้งค่าเหล่านี้จะยังคงอยู่ไว้สำหรับเมื่อคุณติดตั้งอีกครั้ง
explorer-remove = เอาออก
explorer-cancel = ยกเลิก
explorer-layout = เค้าโครง
explorer-layout-modern-hint = เมนูของ Windows 11 เองแสดงเมนูย่อยเสมอ
explorer-layout-hint = เมื่อปิดไว้ แต่ละรายการจะอยู่ที่ระดับบนสุดของเมนู
explorer-layout-check = แสดงรายการในเมนูย่อย “BeeZip”
explorer-items = รายการ
explorer-items-hint = รายการสำหรับไฟล์บีบอัดจะแสดงเฉพาะกับไฟล์บีบอัด
explorer-preview = บานหน้าต่างแสดงตัวอย่าง
explorer-preview-store-hint = บานหน้าต่างแสดงตัวอย่างของตัวสำรวจไฟล์ (Alt+P) แสดงสิ่งที่อยู่ในไฟล์บีบอัดที่คุณเลือก แพคเกจ Microsoft Store มีการแสดงตัวอย่างเสมอ ดังนั้นเมื่อปิดตัวเลือกนี้ บานหน้าต่างจะแจ้งว่าการแสดงตัวอย่างถูกปิดอยู่แทน
explorer-preview-hint = บานหน้าต่างแสดงตัวอย่างของตัวสำรวจไฟล์ (Alt+P) แสดงสิ่งที่อยู่ในไฟล์บีบอัดที่คุณเลือก แม้ว่าแอปอื่นจะเป็นแอปที่เปิดชนิดนั้น
explorer-preview-check = แสดงเนื้อหาของไฟล์บีบอัดในบานหน้าต่างแสดงตัวอย่าง
explorer-preview-skipped = { $count ->
   *[other] { $types } ยังคงใช้การแสดงตัวอย่างจากแอปอื่น
}
menu-item-open = เปิดด้วย BeeZip
menu-item-open-folder = เปิดเป็นโฟลเดอร์
menu-item-extract-here = แยกที่นี่
menu-item-extract-folder = แยกไปยัง “a\”
menu-item-extract-to = แยกไปยัง…
menu-item-test = ทดสอบไฟล์บีบอัด
menu-item-close-folder = ปิด (บนโฟลเดอร์ที่เปิดอยู่)
menu-item-add-zip = เพิ่มลงใน “a.zip”
menu-item-add-bhive = เพิ่มลงใน “a.bhive”
menu-item-add-7z = เพิ่มลงใน “a.7z”
menu-item-add-tar-zst = เพิ่มลงใน “a.tar.zst”
menu-item-compress-to = บีบอัดเป็น…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = การเปิดไฟล์บีบอัดนี้ด้วยรหัสผ่านต้องใช้หน่วยความจำ { $need } GB ซึ่งมากกว่าครึ่งหนึ่งของ { $total } GB ในคอมพิวเตอร์เครื่องนี้ โปรแกรมอื่นอาจทำงานช้าลงจนกว่าจะเสร็จ
memory-question-ask = ใช้หน่วยความจำมากขนาดนั้นหรือไม่
memory-use = ใช้
memory-dont = ไม่เปิด
update-store = Microsoft Store จะอัปเดต BeeZip สำเนานี้ให้เป็นปัจจุบัน
update-not-built = BeeZip บิลด์นี้ไม่ตรวจหาการอัปเดต
update-off = การตรวจหาการอัปเดตถูกปิดอยู่ในการตั้งค่า
update-portable = BeeZip สำเนาแบบพกพาไม่ติดตั้งการอัปเดต: ดาวน์โหลดเวอร์ชันใหม่จากแบนเนอร์
update-none = ไม่มีการอัปเดตให้ติดตั้ง: ตรวจหาการอัปเดตก่อน
# { $error } is the updater's own message, in English.
update-download-failed = ดาวน์โหลดการอัปเดตเป็นเวอร์ชัน { $version } ไม่ได้: { $error }
update-install-failed = ติดตั้งการอัปเดตเป็นเวอร์ชัน { $version } ไม่ได้: { $error }

## Sizes, speeds and times (docs/M19.md §3.4). { $n } is already written your language's way.
## Use the unit symbols your language's Windows uses in Explorer (French: o, Ko, Mo).

size-b = { $n } ไบต์
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB
# A speed: "36.4 MiB/s".
rate = { $size }/วินาที
# How long a job has left, roughly.
duration-seconds = { $s } วินาที
duration-minutes = { $m } นาที
duration-hours = { $h } ชั่วโมง { $m } นาที

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = ธีม: { $theme }
# Beside the theme in use now.
palette-current = ปัจจุบัน

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = อัตโนมัติ: UTF-8 หรือโค้ดเพจของ Windows
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, สหรัฐอเมริกา (437)
encoding-cp850 = DOS, ยุโรปตะวันตก (850)
encoding-cp852 = DOS, ยุโรปกลาง (852)
encoding-cp866 = DOS, ซีริลลิก (866)
encoding-cp932 = ญี่ปุ่น, Shift-JIS (932)
encoding-euc-jp = ญี่ปุ่น, EUC-JP
encoding-cp936 = จีนตัวย่อ, GBK (936)
encoding-gb18030 = จีนตัวย่อ, GB18030
encoding-cp950 = จีนตัวเต็ม, Big5 (950)
encoding-cp949 = เกาหลี (949)
encoding-cp874 = ไทย (874)
encoding-cp1250 = Windows, ยุโรปกลาง (1250)
encoding-cp1251 = Windows, ซีริลลิก (1251)
encoding-cp1252 = Windows, ยุโรปตะวันตก (1252)
encoding-cp1253 = Windows, กรีก (1253)
encoding-cp1254 = Windows, ตุรกี (1254)
encoding-cp1255 = Windows, ฮีบรู (1255)
encoding-cp1256 = Windows, อาหรับ (1256)
encoding-cp1257 = Windows, บอลติก (1257)
encoding-cp1258 = Windows, เวียดนาม (1258)
encoding-koi8-r = ซีริลลิก, KOI8-R
encoding-koi8-u = ซีริลลิก, KOI8-U
encoding-iso-8859-1 = Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = ซีริลลิก (ISO 8859-5)
encoding-iso-8859-7 = กรีก (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = อ่าน { $name } ไม่ได้: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = มีงานที่กำลังทำอยู่ { $count } งาน ยกเลิกงานแล้วออกจากโปรแกรมหรือไม่
close-guard-close-question = มีงานที่กำลังทำอยู่ { $count } งาน ยกเลิกงานแล้วปิดหรือไม่
close-guard-quit = ยกเลิกและออก
close-guard-close = ยกเลิกและปิด
close-guard-keep-working = ทำงานต่อ

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = การอ่าน { $name }
job-adding = การเพิ่ม { $name }
job-deleting = การลบ { $name }
job-exporting = การส่งออก { $name }
job-making = การสร้าง { $name }

## Buttons many dialogs share.

dialog-done = เสร็จสิ้น
dialog-cancel = ยกเลิก
dialog-close = ปิด
dialog-browse = เรียกดู…
dialog-dismiss = ปิด

## A tab's name encoding.

encoding-as-settings = ตามการตั้งค่า
encoding-hint = สำหรับชื่อที่ไฟล์บีบอัดเก็บเป็นไบต์: zip ที่ไม่มีแฟล็ก UTF-8 และ tar เลือกแบบอื่นหากชื่อแสดงผลผิด
encoding-title = การเข้ารหัสอักขระของชื่อสำหรับ { $name }
encoding-read-as = อ่านชื่อเป็น

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = ปิด
recovery-amount-suggested = { $amount } (แนะนำ)
# { $run } is a size: "31.2 MiB".
recovery-mends = ซ่อมจุดที่เสียหายได้สูงสุด { $places } จุด หรือ { $run } ต่อเนื่องกัน
recovery-mends-each-part = ซ่อมจุดที่เสียหายได้สูงสุด { $places } จุด หรือ { $run } ต่อเนื่องกัน ในแต่ละส่วนจากทั้งหมด { $parts } ส่วน
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = การแก้ไขล่าสุดอยู่นอกความครอบคลุม: { $size } ที่เขียนโดย BeeZip เวอร์ชันที่ไม่มีข้อมูลการกู้คืน
recovery-no-damage = ไม่มีความเสียหายในส่วนที่ข้อมูลการกู้คืนครอบคลุม
recovery-damaged-own = เสียหาย { $count } จุดในข้อมูลการกู้คืนเอง
recovery-damaged = เสียหาย { $count } จุด ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where } ข้อมูลการกู้คืนซ่อมได้
recovery-damage-too-much = { $where }: มากกว่าที่ข้อมูลการกู้คืนซ่อมได้ (สูงสุด { $places } จุด หรือ { $run } ต่อเนื่องกัน)

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = บล็อกของข้อมูลการกู้คืนเอง { $count } บล็อก
repair-places = จุดที่เสียหาย { $count } จุด ({ $size })
repair-places-and-own = { $places } และ{ $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = ซ่อม { $name } ในที่เดิมแล้ว สร้างขึ้นใหม่: { $rebuilt }
repair-mended-into = ซ่อม { $name } และบันทึกเป็น { $out } แล้ว สร้างขึ้นใหม่: { $rebuilt }
repair-couldnt-mend = ซ่อม { $name } ไม่ได้
repair-unmendable-parts = ส่วนที่เสียหายเกินกว่าข้อมูลการกู้คืนจะซ่อมได้ { $count } ส่วน ถูกปล่อยไว้ตามเดิม
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = ย้อน { $name } กลับไปเป็นเวอร์ชัน { $version } แล้ว ({ $before } → { $after })
# The same, after another part of the line.
repair-then-cut-back = ย้อน { $name } กลับไปเป็นเวอร์ชัน { $version } ({ $before } → { $after })
repair-join = { $first }; { $second }
repair-not-needed-checked = { $name } ไม่จำเป็นต้องซ่อมแซม: ข้อมูลการกู้คืนไม่พบความเสียหาย
repair-not-needed = { $name } ไม่จำเป็นต้องซ่อมแซม

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = รหัสผ่าน
slot-recovery-key = คีย์การกู้คืน
slot-public-key = คีย์สาธารณะ
slot-post-quantum-key = คีย์สาธารณะหลังควอนตัม
slot-rsa-certificate = ใบรับรอง RSA
slot-ec-p256 = ใบรับรอง EC หรือพีซีเครื่องนี้ (P-256)
slot-ec-p384 = ใบรับรอง EC (P-384)
slot-security-key = คีย์ความปลอดภัยหรือ Windows Hello
way-windows-hello = Windows Hello
way-this-pc = พีซีเครื่องนี้
way-security-key = คีย์ความปลอดภัย
way-ec-p256 = ใบรับรอง EC (P-256)

recipient-empty = วางคีย์สาธารณะ หรือพิมพ์ชื่อผู้ติดต่อ
recipient-private-key = นั่นคือคีย์ส่วนตัว: ใครก็ตามที่มีคีย์นี้จะเปิดสิ่งที่คีย์นี้เปิดได้ วางคีย์สาธารณะ (age1…) แทน
recipient-signing-key = นั่นคือคีย์การลงนาม (bzsig1…): ใช้ตรวจสอบลายเซ็น และเข้ารหัสลับไฟล์บีบอัดสำหรับคีย์นี้ไม่ได้
recipient-unknown = ไม่ใช่คีย์สาธารณะ (age1… หรือ age1pq1…) หรือชื่อผู้ติดต่อ
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (ของคุณ)

protection-only-here-this-pc = “พีซีเครื่องนี้” เปิดไฟล์บีบอัดนี้ได้เฉพาะในคอมพิวเตอร์เครื่องนี้ เพิ่มรหัสผ่าน คีย์การกู้คืน คีย์ความปลอดภัย หรือคีย์ของผู้อื่นด้วย เพื่อให้เปิดจากที่อื่นได้
protection-only-here-hello = Windows Hello เปิดไฟล์บีบอัดนี้ได้เฉพาะในคอมพิวเตอร์เครื่องนี้ เพิ่มรหัสผ่าน คีย์การกู้คืน คีย์ความปลอดภัย หรือคีย์ของผู้อื่นด้วย เพื่อให้เปิดจากที่อื่นได้
protection-only-here-both = “พีซีเครื่องนี้” และ Windows Hello เปิดไฟล์บีบอัดนี้ได้เฉพาะในคอมพิวเตอร์เครื่องนี้ เพิ่มรหัสผ่าน คีย์การกู้คืน คีย์ความปลอดภัย หรือคีย์ของผู้อื่นด้วย เพื่อให้เปิดจากที่อื่นได้
protection-others-could-forge = ใครก็ตามที่เปิดไฟล์บีบอัดนี้ได้ ก็สามารถสร้างไฟล์บีบอัดที่รหัสผ่านของคุณเปิดได้เช่นกัน
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = ต้านทานคอมพิวเตอร์ควอนตัม: ทุกวิธีปลดล็อกเป็นแบบหลังควอนตัม
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
   *[other] ไม่ต้านทานคอมพิวเตอร์ควอนตัม: { $names } ใช้คีย์แบบดั้งเดิม
}

recovery-key-length = คีย์การกู้คืนมี 48 หลัก แต่ค่านี้มี { $count } หลัก
# { $digits } is the group as typed: "123456".
recovery-key-typo = กลุ่มที่ { $group } ({ $digits }) พิมพ์ผิด

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = ประมาณ { $bits } บิต: อ่อนมาก เดาได้ในพริบตา
strength-weak = ประมาณ { $bits } บิต: อ่อน คำสุ่มตั้งแต่สี่คำขึ้นไปจะปลอดภัยกว่า
strength-good = ประมาณ { $bits } บิต: ดี
strength-strong = ประมาณ { $bits } บิต: แข็งแกร่ง

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = การตรวจสอบ Projected File System ของ Windows
folders-turning-on-projfs = การเปิดใช้ Projected File System ของ Windows
folders-extracting-into = การแยก { $name } ลงในโฟลเดอร์
folders-opening-as = การเปิด { $name } เป็นโฟลเดอร์
folders-opening = การเปิด { $name }
folders-closing = การปิด { $name }
folders-pick-title = เปิดเป็นโฟลเดอร์
folders-left-out-links = ลิงก์ { $count } ลิงก์
folders-left-out-names = ชื่อที่ Windows รองรับไม่ได้ { $count } ชื่อ
folders-left-out-unsafe = เส้นทางที่ไม่ปลอดภัย { $count } เส้นทาง
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
   *[other] ไม่แสดง{ $list }
}
folders-open-already = เปิดอยู่แล้วใน { $path }
folders-opened-copy = เป็นสำเนาที่แยกไว้ใน { $path } ซึ่ง “ปิด” จะลบออก
folders-opened-in = ใน { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened } { $left }
folders-open-as-copy = { $name } เปิดอยู่ในรูปสำเนา
folders-open-as-folder = { $name } เปิดอยู่ในรูปโฟลเดอร์
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $whose ->
    [added] ไฟล์ที่คุณเพิ่ม { $count } ไฟล์
    [changed] ไฟล์ที่คุณแก้ไข { $count } ไฟล์
   *[both] ไฟล์ที่คุณเพิ่มหรือแก้ไข { $count } ไฟล์
}
# { $subject } is the phrase above.
folders-added-put = ใส่{ $subject }ลงใน { $archive } แล้ว
folders-added-moved = ย้าย{ $subject }ไปยัง { $folder } แล้ว
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = ย้าย{ $subject }ไปยัง { $folder } แทนการใส่ลงใน { $archive }: { $why }
folders-added-deleted = ลบ{ $subject }แล้ว
folders-closed = ปิด { $name } แล้ว
# { $line } is what became of the files, from the phrases above.
folders-closed-line = ปิด { $name } แล้ว { $line }
folders-closed-unchanged = ปิด { $name } แล้ว แต่ไฟล์บีบอัดไม่มีการเปลี่ยนแปลง
folders-added-question = { $whose ->
    [added] โฟลเดอร์นี้มีไฟล์ที่คุณเพิ่ม { $count } ไฟล์ การปิดจะลบโฟลเดอร์นี้
    [changed] โฟลเดอร์นี้มีไฟล์ที่คุณแก้ไข { $count } ไฟล์ การปิดจะลบโฟลเดอร์นี้
   *[both] โฟลเดอร์นี้มีไฟล์ที่คุณเพิ่มหรือแก้ไข { $count } ไฟล์ การปิดจะลบโฟลเดอร์นี้
}
folders-item-changed = { $name } (แก้ไขแล้ว)
folders-item-gone = { $name } (ไม่มีแล้ว)
folders-close-title = ปิดโฟลเดอร์
folders-none-open = ไม่มีไฟล์บีบอัดที่เปิดเป็นโฟลเดอร์อยู่
# { $where } is a folder, or a list of them.
folders-cleaned-named = { $name } ถูกเปิดค้างไว้เมื่อ BeeZip หรือ Windows หยุดทำงานครั้งล่าสุด และตอนนี้ปิดแล้ว ไฟล์ที่คุณเพิ่มหรือแก้ไขอยู่ใน { $where }
folders-cleaned-several = โฟลเดอร์ { $count } โฟลเดอร์ถูกเปิดค้างไว้เมื่อ BeeZip หรือ Windows หยุดทำงานครั้งล่าสุด และตอนนี้ปิดแล้ว ไฟล์ที่คุณเพิ่มหรือแก้ไขอยู่ใน { $where }
folders-cleaned-one = มีโฟลเดอร์หนึ่งถูกเปิดค้างไว้เมื่อ BeeZip หรือ Windows หยุดทำงานครั้งล่าสุด และตอนนี้ปิดแล้ว ไฟล์ที่คุณเพิ่มหรือแก้ไขอยู่ใน { $where }
folders-kept-title = เก็บไฟล์ที่คุณเพิ่มหรือแก้ไขไว้แล้ว

job-extracting = การแยก { $name }
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = การแยก { $what } จาก { $name }
job-extracting-items-from = การแยก { $count } รายการจาก { $name }
job-measuring = การวัดขนาด { $name }

## Dragging files out of an archive into Explorer.

drag-failed = การลากออก
drag-changed-since-signed = ไฟล์บีบอัดนี้เปลี่ยนไปหลังจากลงนาม จึงลากไฟล์ออกไม่ได้: แยกไฟล์จากที่นี่หากคุณยังต้องการ
drag-too-big = รายการนี้มีขนาด { $size } มากกว่า { $cap } ที่การลากรองรับได้: ตัวสำรวจไฟล์จะหยุดตอบสนองจนกว่าจะแยกเสร็จทั้งหมด แยกจากที่นี่แทน

## Unlocking an encrypted archive.

unlock-kept = BeeZip จะปลดล็อกไฟล์บีบอัดนี้ไว้จนกว่าคุณจะปิดแท็บ และจะไม่บันทึกสิ่งที่คุณพิมพ์

job-opening = การเปิด { $name }
# { $what } is a file in the archive { $name }.
job-updating-in = การอัปเดต { $what } ใน { $name }

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = คีย์การลงนามของ BeeZip (ML-DSA-65 และ Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = อัลกอริทึมที่ BeeZip ไม่รู้จัก
# Whom a signature is from, inside the lines below.
signer-you = { $name } (คุณ)
signer-expired = { $name } ซึ่งใบรับรองหมดอายุแล้ว
signer-revoked = { $name } ซึ่งใบรับรองถูกเพิกถอน
signer-unknown = ผู้ลงนามที่ไม่รู้จัก
signer-own-key = { $name } (คีย์การลงนามของคุณ)
signer-certificate = { $subject } (ใบรับรอง)
signatures-changed = เปลี่ยนไปหลังจากลงนาม
signatures-unchecked = { $count ->
   *[other] ลงนามแล้ว แต่ตรวจสอบลายเซ็นไม่ได้
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = ลงนามโดย { $signers }
signatures-signed-by-unchecked = ลงนามโดย { $signers } ส่วนอีก { $count } ลายเซ็นตรวจสอบไม่ได้
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [1] ลายเซ็นของไฟล์บีบอัดนี้จะถูกลบออกด้วย จากนั้น BeeZip จะเสนอให้ลงนามอีกครั้งด้วยคีย์ { $keys } ของคุณ
   *[other] ลายเซ็นทั้ง { $count } ลายเซ็นของไฟล์บีบอัดนี้จะถูกลบออกด้วย จากนั้น BeeZip จะเสนอให้ลงนามอีกครั้งด้วยคีย์ { $keys } ของคุณ
}
signatures-dropped = { $count ->
    [1] ลายเซ็นของไฟล์บีบอัดนี้จะถูกลบออกด้วย: มีเพียงผู้ลงนามเท่านั้นที่ลงนามใหม่ได้
   *[other] ลายเซ็นทั้ง { $count } ลายเซ็นของไฟล์บีบอัดนี้จะถูกลบออกด้วย: มีเพียงผู้ลงนามเท่านั้นที่ลงนามใหม่ได้
}

keys-reading = การอ่านคีย์ของคุณ
certificates-reading = การอ่านใบรับรองของคุณ
certificate-expired-warning = ใบรับรองหมดอายุแล้ว แต่ยังใช้เปิดไฟล์บีบอัดได้
certificate-untrusted-warning = ระบบไม่เชื่อถือใบรับรองนี้ แต่ยังใช้เปิดไฟล์บีบอัดได้

## Changing an archive.

edit-earlier-version = เวอร์ชันก่อนหน้าเป็นแบบอ่านอย่างเดียว
edit-reading = กำลังอ่านไฟล์บีบอัด…
delete-question-one = ลบ { $name } ออกจาก { $archive } หรือไม่
delete-question = ลบ { $count } รายการออกจาก { $archive } หรือไม่
rename-empty = ชื่อต้องไม่ว่างเปล่า
rename-separator = ชื่อต้องไม่มี / หรือ \
rename-dots = ชื่อต้องไม่เป็น { $name }

## The Open dialog's file types.

filter-archives = ไฟล์บีบอัด
filter-all-files = ไฟล์ทั้งหมด

## The main window.

app-not-archive = { $name } ไม่ใช่ไฟล์บีบอัด
app-not-archive-pack = BeeZip รวมไฟล์นี้เป็นไฟล์บีบอัดใหม่ได้: วางไฟล์ลงบนหน้าต่าง
app-open-title = เปิดไฟล์บีบอัด
app-opening = กำลังเปิด
app-update-title = อัปเดตจากโฟลเดอร์
app-recovery-data-title = เพิ่มข้อมูลการกู้คืน
app-recovery-data-not-now = ยังเพิ่มข้อมูลการกู้คืนให้ { $name } ไม่ได้ในตอนนี้
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = มีเพียง .bhive ที่มีข้อมูลการกู้คืนได้ แต่ { $name } เป็น { $format }
app-still-reading = ยังอ่าน { $name } อยู่
app-protection-title = ผู้ที่เปิดได้
app-protection-earlier = { $name } เป็นเวอร์ชันก่อนหน้า: เปลี่ยนผู้ที่เปิดไฟล์บีบอัดได้จากแท็บของไฟล์บีบอัดนั้นเอง
app-protection-not-encrypted = { $name } ไม่ใช่ .bhive ที่เข้ารหัสลับ: ไม่มีวิธีปลดล็อกให้เปลี่ยน
app-sign-title = ลงนาม
app-sign-not-now = ยังลงนาม { $name } ไม่ได้ในตอนนี้
app-sign-only-bhive = มีเพียง .bhive ที่ลงนามได้ แต่ { $name } เป็น { $format }
app-drop-cant-edit = แก้ไข { $name } ไม่ได้: วางเพื่อรวมไฟล์เป็นไฟล์บีบอัดใหม่
app-drop-add = วางเพื่อเพิ่มลงใน { $name }
app-drop-open = วางไฟล์บีบอัดเพื่อเปิด หรือวางไฟล์เพื่อรวมเป็นไฟล์บีบอัด

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = เปิดไฟล์บีบอัด…
palette-open-as-folder = เปิดไฟล์บีบอัดเป็นโฟลเดอร์…
palette-new = ไฟล์บีบอัดใหม่…
palette-extract = แยก { $name }…
palette-test = ทดสอบ { $name }
palette-open-folder = เปิด { $name } เป็นโฟลเดอร์
palette-add-files = เพิ่มไฟล์ลงใน { $name }…
palette-add-folder = เพิ่มโฟลเดอร์ลงใน { $name }…
palette-update = อัปเดต { $name } จากโฟลเดอร์…
palette-rename = เปลี่ยนชื่อใน { $name }
palette-delete = ลบรายการที่เลือกออกจาก { $name }
palette-convert = แปลง { $name }…
palette-info = ข้อมูลของ { $name }
palette-encoding = การเข้ารหัสอักขระของชื่อสำหรับ { $name }…
palette-protection = ผู้ที่เปิด { $name } ได้…
palette-sign = ลงนาม { $name }…
palette-recovery-data = เพิ่มข้อมูลการกู้คืนลงใน { $name }…
palette-repair = ซ่อมแซม { $name }…
palette-close = ปิด { $name }
palette-bench = ทดสอบประสิทธิภาพโคเดก…
palette-settings = การตั้งค่า…
palette-about = เกี่ยวกับ BeeZip

job-testing = การทดสอบ { $name }

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = เพิ่มไฟล์ลงใน { $name }
browser-pick-folder-title = เพิ่มโฟลเดอร์ลงใน { $name }
browser-test-damaged = { $name } เสียหาย
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } ทุกรายการยังอ่านได้
browser-test-ok = { $name } ไม่มีปัญหา
browser-test-checked = ตรวจสอบ { $count } รายการ ขนาด { $size } แล้ว
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = เส้นทาง
browser-up = ขึ้นไปหนึ่งโฟลเดอร์
browser-up-title = ขึ้นไปหนึ่งโฟลเดอร์ (Backspace)
browser-listing-cancelled = ยกเลิกการแสดงรายการแล้ว
browser-couldnt-open = เปิด { $name } ไม่ได้
browser-list-again = แสดงรายการอีกครั้ง
browser-open-left = เปิดส่วนที่เหลือ
browser-open-left-hint = ส่วนท้ายของไฟล์บีบอัดนี้หายไป แต่ BeeZip ยังแสดงรายการและแยกไฟล์ในส่วนที่มีอยู่ได้
browser-opening = กำลังเปิด { $name }…
browser-extract-title = แยก (Ctrl+E)
browser-extract-selected = แยก { $count } รายการ
browser-extract-all = แยกทั้งหมด
browser-test-title = ทดสอบความสมบูรณ์ของไฟล์บีบอัด
browser-test = ทดสอบ
browser-open-folder = เปิดเป็นโฟลเดอร์
browser-open-folder-title = เปิดเป็นโฟลเดอร์: ตัวสำรวจไฟล์จะแสดงไฟล์ในไฟล์บีบอัด และโปรแกรมใดก็เปิดไฟล์เหล่านั้นได้
browser-info = ข้อมูลไฟล์บีบอัด
browser-add-files = เพิ่มไฟล์…
browser-add-folder = เพิ่มโฟลเดอร์…
browser-update = อัปเดตจากโฟลเดอร์…
browser-rename = เปลี่ยนชื่อ
browser-rename-title = เปลี่ยนชื่อ (F2)
browser-delete = ลบ
browser-delete-title = ลบ (Del)
browser-convert = แปลง…
browser-convert-title = แปลงเป็นรูปแบบอื่น…
browser-sign = ลงนาม…
browser-sign-title = ลงนาม หรือเอาลายเซ็นออก…
browser-resize-tree = ปรับขนาดแผนผังโฟลเดอร์
browser-resize-preview = ปรับขนาดตัวอย่าง
browser-items = { $count } รายการ
browser-selected = เลือก { $count } รายการ
browser-version-of = เวอร์ชัน { $version } จาก { $versions } (อ่านอย่างเดียว)
browser-version = เวอร์ชัน { $version } (อ่านอย่างเดียว)
browser-cut-short = การแก้ไขล่าสุดถูกขัดจังหวะ
browser-missing-volumes = มีส่วนที่หายไป
browser-short-volumes = บางส่วนไม่สมบูรณ์
browser-incomplete = ไม่สมบูรณ์: แสดงเฉพาะส่วนที่เหลือ
# { $reason } is BeeZip's reason, in English.
browser-not-editable = แก้ไขไม่ได้: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size } บีบอัดเหลือ { $packed }{ $encrypted ->
    [yes] , เข้ารหัสลับ
   *[no] { "" }
}{ $solid ->
    [yes] , โซลิด
   *[no] { "" }
}

job-listing = การแสดงรายการ { $name }
job-compacting = การกระชับ { $name }
job-repairing = การซ่อมแซม { $name }
job-reading-versions = การอ่านเวอร์ชันของ { $name }

## An archive's info.

info-reading = กำลังอ่าน…
info-format = รูปแบบ
info-version = เวอร์ชัน
# After the version: "3 of 5, read-only".
info-read-only = {" "}(อ่านอย่างเดียว)
info-levels = ระดับ
info-entries = รายการ
info-entries-value = { $entries }: { $files } ไฟล์, { $dirs } โฟลเดอร์, { $links } ลิงก์
info-size = ขนาด
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size } บีบอัดเหลือ { $packed } ({ $ratio })
info-methods = วิธีการ
info-encryption = การเข้ารหัสลับ
# { $names } is yes when the names are encrypted too.
info-encryption-none = ไม่มี
info-encryption-some = บางรายการ{ $names ->
    [yes] {" "}(รวมถึงชื่อ)
   *[no] { "" }
}
info-encryption-all = ทุกรายการ{ $names ->
    [yes] {" "}(รวมถึงชื่อ)
   *[no] { "" }
}
info-solid = โซลิด
info-solid-blocks = { $solid ->
    [yes] ใช่
   *[no] ไม่
} ({ $count } บล็อก)
info-yes = ใช่
info-no = ไม่
info-sfx = แยกตัวเองได้
info-volumes = ส่วน
info-missing-volumes = ส่วนที่หายไป
info-missing-volumes-hint = ไฟล์ที่มีไบต์อยู่ในส่วนเหล่านี้แม้เพียงบางส่วนจะแยกออกมาไม่ได้ ไฟล์อื่นแยกได้
info-short-volumes = ส่วนที่ถูกตัดสั้น
info-short-volumes-hint = ไฟล์ที่มีไบต์อยู่หลังจุดสิ้นสุดของส่วนเหล่านี้แม้เพียงบางส่วนจะแยกออกมาไม่ได้ ไฟล์อื่นแยกได้
info-locked = ล็อก
info-locked-value = ใช่ ป้องกันการเปลี่ยนแปลง
info-recovery-record = ระเบียนการกู้คืน
info-comment = ข้อคิดเห็น
info-note = หมายเหตุ

## A .bhive's versions, in its info.

versions-of = { $version } จาก { $versions }
versions-repair-question = ซ่อมแซม { $name } หรือไม่
versions-repair-body = การแก้ไขไฟล์นี้ถูกขัดจังหวะ BeeZip จะย้อนไฟล์กลับไปเป็นเวอร์ชัน { $version } ซึ่งเป็นเวอร์ชันสุดท้ายที่สมบูรณ์ ตามสภาพก่อนการแก้ไขนั้น สิ่งที่การแก้ไขนั้นเขียนไว้จะสูญหาย
versions-repair-body-size = การแก้ไขไฟล์นี้ถูกขัดจังหวะ BeeZip จะย้อนไฟล์กลับไปเป็นเวอร์ชัน { $version } ซึ่งเป็นเวอร์ชันสุดท้ายที่สมบูรณ์ ตามสภาพก่อนการแก้ไขนั้น สิ่งที่การแก้ไขนั้นเขียนไว้ ({ $size }) จะสูญหาย
versions-repair = ซ่อมแซม
versions-repair-button = ซ่อมแซม…
versions-cut-short = การแก้ไข { $name } ถูกขัดจังหวะ
versions-cut-short-shown = BeeZip แสดงเวอร์ชัน { $version } ซึ่งเป็นเวอร์ชันสุดท้ายที่สมบูรณ์ ข้อมูล { $size } ที่การแก้ไขทิ้งไว้ต่อท้ายสามารถตัดออกได้
versions-cut-short-shown-earlier = BeeZip แสดงเวอร์ชัน { $version } ซึ่งเป็นเวอร์ชันสุดท้ายที่สมบูรณ์ ข้อมูล { $size } ที่การแก้ไขทิ้งไว้ต่อท้ายสามารถตัดออกได้ เปิดแท็บของไฟล์บีบอัดนั้นเองเพื่อซ่อมแซม
versions-title = เวอร์ชัน
versions-description = การแก้ไขแต่ละครั้งจะเพิ่มข้อมูลต่อท้ายไฟล์และเก็บเวอร์ชันก่อนหน้าไว้ ซึ่งเปิดแบบอ่านอย่างเดียวได้จนกว่าจะกระชับไฟล์บีบอัด
versions-written = เขียนเมื่อ
versions-signed = ลงนาม
versions-open = เปิด
versions-current = (ปัจจุบัน)
versions-not-recorded = ไม่ได้บันทึกไว้
versions-shown-here = แสดงอยู่ที่นี่
versions-open-current = เปิดเวอร์ชันปัจจุบัน
versions-open-version = เปิดเวอร์ชัน { $version }
versions-open-version-title = เปิดเวอร์ชัน { $version } แบบอ่านอย่างเดียวในแท็บ
versions-earlier-use = พื้นที่ที่เวอร์ชันก่อนหน้าใช้
versions-compact = กระชับ…
compact-title = กระชับ { $name } หรือไม่
compact-description = BeeZip จะเขียนไฟล์ใหม่โดยไม่มีข้อมูลที่ใช้เฉพาะในเวอร์ชันก่อนหน้า เวอร์ชันที่ไม่ได้เก็บไว้จะเปิดไม่ได้อีก
compact-description-size = BeeZip จะเขียนไฟล์ใหม่โดยไม่มีข้อมูลที่ใช้เฉพาะในเวอร์ชันก่อนหน้า ({ $size } หากไม่เก็บเวอร์ชันใดไว้) เวอร์ชันที่ไม่ได้เก็บไว้จะเปิดไม่ได้อีก
compact = กระชับ
compact-keep = เวอร์ชันก่อนหน้าที่จะเก็บไว้
compact-keep-none = เหลือเฉพาะเวอร์ชันปัจจุบัน
compact-keep-some = เก็บเวอร์ชันปัจจุบันไว้ พร้อมกับ { $count } เวอร์ชันก่อนหน้า
compact-recovery-own = คงของเดิมไว้: { $amount }
compact-recovery-none = ไม่มี เหมือนตอนนี้
compact-recovery-off = ปิด: ไม่ใส่
compact-recovery-off-hint = ไฟล์บีบอัดที่กระชับแล้วจะไม่มีข้อมูลการกู้คืน
compact-recovery-own-hint = หนึ่งบล็อกสำหรับไฟล์บีบอัดที่กระชับแล้วทั้งไฟล์ ตามปริมาณเดิม

## The tab strip.

tabs-label = ไฟล์บีบอัดที่เปิดอยู่
tabs-open = เปิด
tabs-open-title = เปิดไฟล์บีบอัด (Ctrl+O)
tabs-new = ไฟล์บีบอัดใหม่
tabs-new-title = ไฟล์บีบอัดใหม่ (Ctrl+N)
tabs-commands = คำสั่ง
tabs-commands-title = คำสั่งทั้งหมด (Ctrl+K)

## The entry list's columns.

column-name = ชื่อ
column-size = ขนาด
column-packed = ขนาดบีบอัด
column-modified = วันที่ปรับเปลี่ยน
column-method = วิธีการ
column-crc = CRC
column-encrypted = เข้ารหัสลับ
column-name-sort = เรียงตามชื่อ
column-size-sort = เรียงตามขนาด
column-packed-sort = เรียงตามขนาดบีบอัด
column-modified-sort = เรียงตามวันที่ปรับเปลี่ยน
column-method-sort = เรียงตามวิธีการ
column-crc-sort = เรียงตาม CRC
column-encrypted-sort = เรียงตามการเข้ารหัสลับ
# { $share } is a percentage: "36%".
entries-packed-share = { $share } ของขนาดเดิม
entries-loading = กำลังโหลด

## The folder tree.

tree-label = โฟลเดอร์
tree-open = ขยาย { $name }
tree-close = ยุบ { $name }
tree-failed = แสดงรายการในโฟลเดอร์นี้ไม่ได้

job-planning = การวางแผน { $name }
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = ตามการตั้งค่า: { $value }

## The extract dialog.

extract-title = แยก { $name }
extract = แยก
extract-to-title = แยกไปยัง
extract-show-plan = แสดงแผน
extract-changed-since-signed = { $name } เปลี่ยนไปหลังจากลงนาม: สิ่งที่คุณแยกอาจไม่ใช่สิ่งที่ผู้ลงนามสร้างไว้
extract-anyway = แยกต่อไป
extract-destination = ปลายทาง
extract-smart = ลงในโฟลเดอร์ที่ตั้งชื่อตามไฟล์บีบอัด หากมีมากกว่าหนึ่งรายการ
extract-all-entries = ทุกรายการ
extract-selected-none = รายการที่เลือก (ไม่ได้เลือกไว้)
extract-selected = รายการที่เลือก ({ $count })
extract-existing = ไฟล์ที่มีอยู่
extract-overwrite-ask = ถามทุกครั้ง
extract-overwrite-always = แทนที่
extract-overwrite-newer = แทนที่หากสำเนาในไฟล์บีบอัดใหม่กว่า
extract-overwrite-rename = เก็บไว้ทั้งคู่ (เปลี่ยนชื่อไฟล์ใหม่)
extract-overwrite-never = ข้าม
extract-password-hint = สำหรับรายการที่เข้ารหัสลับเท่านั้น
extract-strip = ตัดโฟลเดอร์
extract-strip-hint = ตัดโฟลเดอร์ที่นำหน้าออกจากทุกเส้นทางตามจำนวนนี้
extract-links = สร้างลิงก์สัญลักษณ์ที่ชี้อยู่ภายในปลายทาง
extract-plan-empty = จะไม่มีสิ่งใดถูกแยก
extract-plan = จะเขียน { $count } รายการ:
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (ข้าม: { $why })

job-converting = การแปลง { $name } เป็น { $output }
job-creating = การสร้าง { $name }

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = ไม่มี
level-name-fast = เร็ว
level-name-balanced = สมดุล
level-name-high = สูง
level-name-max = สูงสุด
level-note-none = ไม่บีบอัด
level-note-fast = zstd 3: เร็วที่สุด
level-note-balanced = zstd 6: เร็วและเล็ก
level-note-high = LZMA2: เล็กกว่า แต่ช้ากว่ามาก
level-note-max = LZMA2: เล็กที่สุด ช้าที่สุด
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } เร็วที่สุด, { $max } เล็กที่สุด
# { $value } is a level, or a level's name.
create-default = ค่าเริ่มต้น { $value }
create-default-configured = ค่าเริ่มต้น { $value } จากการตั้งค่า
create-recovery-hint = ทำให้ “ซ่อมแซม” สร้างส่วนที่เสียหายของไฟล์บีบอัดขึ้นใหม่ได้ครบทุกไบต์
create-recovery-hint-off = ทำให้ “ซ่อมแซม” สร้างส่วนที่เสียหายของไฟล์บีบอัดขึ้นใหม่ได้ครบทุกไบต์ ค่าเริ่มต้นคือปิด
create-recovery-hint-configured = ทำให้ “ซ่อมแซม” สร้างส่วนที่เสียหายของไฟล์บีบอัดขึ้นใหม่ได้ครบทุกไบต์ ค่าเริ่มต้น { $amount } จากการตั้งค่า
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (เวอร์ชัน { $version })
convert-keep-ways = คงผู้ที่เปิดได้ไว้
convert-keep-ways-count = คงผู้ที่เปิดได้ไว้: วิธีปลดล็อก { $count } วิธี
create-no-inputs = เพิ่มไฟล์หรือโฟลเดอร์ที่จะรวม
create-no-output = เลือกตำแหน่งที่จะบันทึก
convert-drops-encryption-password = { $name } เข้ารหัสลับอยู่: ตั้งรหัสผ่านให้ไฟล์บีบอัดใหม่ หรือเขียนรายการโดยไม่มีรหัสผ่าน
convert-drops-encryption-way = { $name } เข้ารหัสลับอยู่: กำหนดวิธีปลดล็อกให้ไฟล์บีบอัดใหม่ หรือเขียนรายการโดยไม่เข้ารหัสลับ
convert-drops-encryption-format = { $name } เข้ารหัสลับอยู่ แต่ { $format } เข้ารหัสลับไม่ได้: เขียนรายการโดยไม่มีรหัสผ่าน หรือเลือกรูปแบบอื่น
create-weaker-zip = การเข้ารหัสลับของ zip ยังให้อ่านชื่อ ขนาด และวันที่ได้ และรหัสผ่านถูกเดาได้เร็ว ส่วน .bhive ซ่อนทุกอย่างและทำให้การเดาแต่ละครั้งช้า
create-weaker-7z = การเข้ารหัสลับของ 7z ไม่ตรวจพบไบต์ที่ถูกเปลี่ยน และรหัสผ่านถูกเดาได้เร็วกว่า ส่วน .bhive ซ่อนทุกอย่างและทำให้การเดาแต่ละครั้งช้า
create-use-bhive = ใช้ .bhive
inputs-add-files-title = เพิ่มไฟล์
inputs-add-folders-title = เพิ่มโฟลเดอร์
inputs-label = ไฟล์และโฟลเดอร์
inputs-list = สิ่งที่จะรวม
inputs-empty = เพิ่มไฟล์หรือโฟลเดอร์ หรือวางไว้ที่นี่
inputs-remove = เอา { $name } ออก
convert-title = แปลง { $name }
convert = แปลง
create = สร้าง
create-instead = ไฟล์จะถูกรวมเป็นไฟล์บีบอัดใหม่แทน
convert-source = ต้นฉบับ
create-save-as = บันทึกเป็น
create-level = ระดับ
create-solid = บีบอัดไฟล์รวมกัน: เล็กกว่า แต่อ่านไฟล์เดียวได้ช้ากว่า
create-threads-hint = ปล่อยว่างเพื่อใช้ค่าจากไฟล์การตั้งค่า ค่า 0 คือหนึ่งเธรดต่อคอร์
create-password-hint = ปล่อยว่างไว้หากไม่ต้องการเข้ารหัสลับ
create-zipcrypto = ZipCrypto (อ่อน สำหรับเครื่องมือรุ่นเก่า)
create-encrypt-names = เข้ารหัสลับชื่อไฟล์ด้วย
convert-who-can-open = ผู้ที่เปิดได้
convert-keeps-ways-hint = ไฟล์บีบอัดใหม่จะเปิดได้แบบเดียวกับ { $name } หากต้องการเปลี่ยนในภายหลัง ให้ใช้ “ผู้ที่เปิดได้”
convert-new-ways = วิธีปลดล็อกใหม่ที่เลือกด้านล่าง
convert-decrypt = เขียนรายการที่เข้ารหัสลับของ { $name } โดยไม่มีรหัสผ่าน
convert-or-password = หรือตั้งรหัสผ่านให้ไฟล์บีบอัดใหม่ด้านบน
convert-or-way = หรือกำหนดวิธีปลดล็อกให้ไฟล์บีบอัดใหม่ด้านบน
convert-cant-encrypt = { $format } เข้ารหัสลับไม่ได้
create-volumes = แบ่งเป็นหลายส่วน
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = ขนาด เช่น 100m, 4g หรือ 700MB ปล่อยว่างไว้สำหรับไฟล์เดียว
create-volumes-none = ไม่มี
create-exclude = ไม่รวม
create-exclude-hint = หนึ่งรูปแบบต่อบรรทัด เช่น *.tmp หรือ node_modules

job-adding-to = การเพิ่มลงใน { $name }
job-checking = การตรวจสอบ { $name }
job-updating = การอัปเดต { $name }

## Adding files to an archive.

edit-overwrite-ask = ถามทุกครั้ง
edit-overwrite-always = แทนที่รายการในไฟล์บีบอัด
edit-overwrite-newer = แทนที่หากไฟล์ใหม่กว่า
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = เก็บไว้ทั้งคู่ โดยเพิ่มไฟล์ใหม่เป็น “ชื่อ (1)”
edit-overwrite-never = ข้ามไฟล์
add-no-inputs = เพิ่มไฟล์หรือโฟลเดอร์ที่จะใส่ลงไป
add-password-names = พิมพ์รหัสผ่านของไฟล์บีบอัด: ชื่อในไฟล์บีบอัดถูกเข้ารหัสลับ
add-password-new = พิมพ์รหัสผ่านสำหรับไฟล์ใหม่ หรือไม่ต้องเข้ารหัสลับ
add-names-encrypted-hint = ชื่อในไฟล์บีบอัดถูกเข้ารหัสลับ ไฟล์ใหม่จึงใช้รหัสผ่านเดียวกัน
add-unencrypted-hint = ไฟล์ใหม่จะถูกใส่โดยไม่เข้ารหัสลับ อยู่ข้างไฟล์ที่เข้ารหัสลับ
add-encrypt = เข้ารหัสลับไฟล์ใหม่
add-title = เพิ่มลงใน { $name }
add = เพิ่ม
add-into = ลงในโฟลเดอร์
add-into-hint = โฟลเดอร์ภายในไฟล์บีบอัด ปล่อยว่างไว้สำหรับระดับบนสุด หากยังไม่มีจะถูกสร้างขึ้น
add-into-top = ระดับบนสุดของไฟล์บีบอัด
add-already-there = มีอยู่แล้ว
add-already-there-hint = เมื่อไฟล์บีบอัดมีรายการที่เส้นทางเดียวกับไฟล์
add-method-hint = สำหรับไฟล์ใหม่
add-level-whole = ทั้งไฟล์บีบอัดจะถูกบีบอัดใหม่ที่ระดับนี้
add-level-own = ระดับของไฟล์บีบอัดเอง: { $level }
add-protection = การป้องกัน
add-protection-hint = ไฟล์ใหม่จะถูกเข้ารหัสลับแบบเดียวกับไฟล์อื่น และเปิดได้ด้วยวิธีปลดล็อกเดียวกัน หากต้องการเปลี่ยนผู้ที่เปิดได้ ให้ใช้ “ผู้ที่เปิดได้”
add-drops-signatures = { $count ->
    [1] การเพิ่มจะเปลี่ยนเนื้อหา ลายเซ็นของไฟล์บีบอัดนี้จึงถูกลบออก ลงนามอีกครั้งได้ที่นี่
   *[other] การเพิ่มจะเปลี่ยนเนื้อหา ลายเซ็นทั้ง { $count } ลายเซ็นของไฟล์บีบอัดนี้จึงถูกลบออก ลงนามอีกครั้งได้ที่นี่
}
add-sign-hint = ลงนามไฟล์บีบอัดเมื่อใส่ไฟล์เสร็จแล้ว

## Updating an archive from a folder.

update-title = อัปเดต { $name } จากโฟลเดอร์
update-no-folder = เลือกโฟลเดอร์ที่จะใช้อัปเดต
update-nothing = ไม่มีอะไรต้องอัปเดต: ไฟล์บีบอัดตรงกับโฟลเดอร์
update-new = ใหม่
update-changed = เปลี่ยนแปลง
update-unchanged = ไม่เปลี่ยนแปลง
update-gone = ไม่มีแล้ว
update-description = ไฟล์ใหม่จะถูกใส่ลงไป และไฟล์ที่เปลี่ยนแปลงจะถูกแทนที่ ส่วนอื่นของไฟล์บีบอัดจะไม่ถูกแตะต้อง
update = อัปเดต
update-folder = โฟลเดอร์
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = ไฟล์ของโฟลเดอร์นี้อยู่ในไฟล์บีบอัดภายใต้ { $path }/ ตามที่ “เพิ่มโฟลเดอร์” จัดเก็บ
update-folder-placeholder = โฟลเดอร์บนดิสก์
update-into-hint = โฟลเดอร์ภายในไฟล์บีบอัดที่โฟลเดอร์นี้ถูกเพิ่มไว้ ปล่อยว่างไว้สำหรับระดับบนสุด
update-changes = การเปลี่ยนแปลง
update-remove = เอาไฟล์ที่ไม่มีแล้วออก
update-content = เปรียบเทียบเนื้อหา (ช้ากว่า)
update-content-hint = ไฟล์ที่ไบต์ต่างกันถือว่าเปลี่ยนแปลง
update-time-hint = ไฟล์ที่ขนาดหรือเวลาที่ปรับเปลี่ยนต่างกันถือว่าเปลี่ยนแปลง
update-protection-hint = ไฟล์ใหม่จะถูกเข้ารหัสลับแบบเดียวกับไฟล์อื่น และเปิดได้ด้วยวิธีปลดล็อกเดียวกัน
update-drops-signatures = { $count ->
    [1] การอัปเดตจะเปลี่ยนเนื้อหา ลายเซ็นของไฟล์บีบอัดนี้จึงถูกลบออก ลงนามอีกครั้งได้ที่นี่
   *[other] การอัปเดตจะเปลี่ยนเนื้อหา ลายเซ็นทั้ง { $count } ลายเซ็นของไฟล์บีบอัดนี้จึงถูกลบออก ลงนามอีกครั้งได้ที่นี่
}
update-sign-hint = ลงนามไฟล์บีบอัดเมื่ออัปเดตเสร็จแล้ว
update-plan = สิ่งที่จะเปลี่ยนแปลง
update-checking = กำลังตรวจสอบ { $name }…
update-more = และการเปลี่ยนแปลงอีก { $count } รายการ

job-deleting-from = การลบออกจาก { $name }
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = การเปลี่ยนชื่อ { $what } ใน { $name }

sign-again-deleting = การลบทำให้ลายเซ็นถูกลบออก ลงนามอีกครั้งหรือไม่
sign-again-renaming = การเปลี่ยนชื่อทำให้ลายเซ็นถูกลบออก ลงนามอีกครั้งหรือไม่
delete-cant-undo = ไม่สามารถเลิกทำการดำเนินการนี้ได้
rename-question = เปลี่ยนชื่อ { $from } เป็น { $to } หรือไม่
rename-new-name = ชื่อใหม่สำหรับ { $name }

## A file opened from an archive and changed in its app.

changed-title = { $name } มีการเปลี่ยนแปลง
changed-question = อัปเดตไฟล์นี้ใน { $name } หรือไม่

## A program opened from an archive.

run-title = เรียกใช้ { $name } จาก { $archive } หรือไม่
run-description = โปรแกรมจากไฟล์บีบอัดอาจเป็นอันตรายต่อคอมพิวเตอร์ของคุณ Windows จะตรวจสอบก่อน เหมือนที่ทำกับไฟล์ที่ดาวน์โหลด
run = เรียกใช้

folders-list = โฟลเดอร์ที่เปิดอยู่
folders-heading = เปิดเป็นโฟลเดอร์
folders-copy-of = สำเนาของ { $archive }
folders-open-name = เปิด { $name }
folders-open-in-explorer = เปิด { $path } ในตัวสำรวจไฟล์
folders-open = เปิด
folders-close-name = ปิด { $name }
folders-close-hint = ปิด: โฟลเดอร์จะถูกลบ
folders-closing-busy = กำลังปิด…
folders-offer-title = เปิด { $name } เป็นโฟลเดอร์
folders-offer-description = Windows แสดงไฟล์บีบอัดเป็นโฟลเดอร์ได้ด้วย Projected File System ซึ่งเป็นฟีเจอร์เสริม เปิดใช้หรือไม่ (Windows จะขอสิทธิ์)
folders-extract-instead = แยกแทน
folders-turn-on = เปิดใช้
folders-offer-note = “แยกแทน” จะใส่สำเนาของไฟล์บีบอัดไว้ในโฟลเดอร์: สำเนาใช้พื้นที่ดิสก์ และ “ปิด” จะลบออก
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Windows ต้องเริ่มระบบใหม่ก่อน
folders-no-projfs-restart = Projected File System เปิดใช้แล้ว และจะแสดงไฟล์บีบอัดเป็นโฟลเดอร์เมื่อ Windows เริ่มระบบใหม่ BeeZip สามารถแยกสำเนาของ { $name } ลงในโฟลเดอร์แทนได้
folders-no-projfs-declined-title = ไม่ได้เปิดใช้ Projected File System
folders-no-projfs-declined = Windows ไม่ได้รับสิทธิ์ให้เปิดใช้ BeeZip สามารถแยกสำเนาของ { $name } ลงในโฟลเดอร์แทนได้
folders-no-projfs-unsupported-title = Windows นี้แสดงไฟล์บีบอัดเป็นโฟลเดอร์ไม่ได้
folders-no-projfs-unsupported = Projected File System ไม่มีให้ใช้ที่นี่ BeeZip สามารถแยกสำเนาของ { $name } ลงในโฟลเดอร์แทนได้
folders-no-projfs-failed-title = ใช้ Projected File System ไม่ได้
folders-no-projfs-failed = BeeZip สามารถแยกสำเนาของ { $name } ลงในโฟลเดอร์แทนได้
folders-copy-note = สำเนาใช้พื้นที่ดิสก์ และ “ปิด” จะลบออก
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = ไฟล์บีบอัด
folders-move-title = ย้ายไฟล์จาก { $name } ไปยัง
folders-close-question = ปิด { $name } หรือไม่
folders-keep = เก็บไว้
folders-put = ใส่ลงในไฟล์บีบอัด
folders-move = ย้าย…
folders-your-files = ไฟล์ของคุณ
folders-more = และอีก { $count } รายการ
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
   *[other] “เก็บไว้” จะใส่ไฟล์ไว้ใน “{ $folder }” ข้างโฟลเดอร์ “ย้าย…” จะใส่ไฟล์ไว้ในโฟลเดอร์ที่คุณเลือก
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
       *[other] “ใส่ลงในไฟล์บีบอัด” จะใส่ไฟล์ลงใน { $archive } และเอาสิ่งที่ไม่มีในโฟลเดอร์แล้วออกจากไฟล์บีบอัด
    }
   *[no] { $count ->
       *[other] “ใส่ลงในไฟล์บีบอัด” จะใส่ไฟล์ลงใน { $archive }
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = ปล่อยว่างไว้หากไม่ต้องการรหัสผ่าน
password-hide = ซ่อนรหัสผ่าน
password-show = แสดงรหัสผ่าน
password-suggest = แนะนำรหัสผ่าน
password-suggest-hint = คำสุ่มหกคำ: ประมาณ 77 บิต
password-cost = ต้นทุนการเดา
password-cost-standard = มาตรฐาน: ใช้เวลาเปิดประมาณ 0.3 วินาที ต้องใช้หน่วยความจำ 1 GB
password-cost-strong = แข็งแกร่ง: ใช้เวลาเปิดประมาณ 1 วินาที ต้องใช้หน่วยความจำ 2 GB
filter-certificates = ใบรับรอง
filter-certificates-with-keys = ใบรับรองที่มีคีย์
recipients-pick-title = เข้ารหัสลับสำหรับใบรับรอง
recipients-label = บุคคลและคีย์
recipients-hint = เข้ารหัสลับสำหรับคีย์สาธารณะหรือใบรับรองของผู้อื่น: ผู้นั้นจะเปิดด้วยคีย์ส่วนตัวของตน
recipients-chips = เข้ารหัสลับสำหรับ
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… หรือ age1pq1… หรือชื่อผู้ติดต่อ
recipients-input = คีย์สาธารณะหรือผู้ติดต่อ
recipients-add-contact = เพิ่มผู้ติดต่อ
recipients-add-contact-option = เพิ่มผู้ติดต่อ…
recipients-add-certificate = เพิ่มใบรับรอง
recipients-add-certificate-option = เพิ่มใบรับรอง…
certificate-file = ไฟล์ใบรับรอง…
protection-recovery-key = สร้างคีย์การกู้คืน: ตัวเลข 48 หลักที่เปิดไฟล์บีบอัดได้เมื่อวิธีอื่นใช้ไม่ได้ทั้งหมด แสดงเพียงครั้งเดียว
protection-this-pc = ให้พีซีเครื่องนี้เปิดได้ ด้วยคีย์ใน TPM ที่ไม่มีวันออกจากเครื่อง
protection-pin = PIN สำหรับพีซีเครื่องนี้
protection-pin-placeholder = PIN (ไม่บังคับ)
protection-pin-hint = TPM ป้องกัน PIN จากการเดา หากไม่มี PIN ทุกคนที่ลงชื่อเข้าใช้พีซีเครื่องนี้ด้วยบัญชีของคุณจะเปิดได้
protection-security-key = ให้คีย์ความปลอดภัยเปิดได้: Windows จะขอให้แตะ
protection-windows-hello = ให้ Windows Hello เปิดได้: ใบหน้า ลายนิ้วมือ หรือ PIN ของคุณ บนพีซีเครื่องนี้เท่านั้น
sign-with-pick-title = ลงนามด้วยไฟล์ใบรับรอง
sign-with = ลงนามด้วย
sign-with-hint = ลายเซ็นแสดงว่าใครเป็นผู้สร้าง และไม่มีสิ่งใดในไฟล์ถูกเปลี่ยนแปลงตั้งแต่นั้น
sign-with-chips = ลงนามด้วย
sign-with-none = ไม่มีคีย์การลงนาม: สร้างได้ในการตั้งค่า
sign-with-dont = ไม่ลงนาม
sign-with-add = เพิ่มผู้ลงนาม…

job-reading-who-can-open = การอ่านผู้ที่เปิด { $name } ได้
job-removing-way = การเอาวิธีปลดล็อกออกจาก { $name }
job-adding-ways = การเพิ่มวิธีปลดล็อกให้ { $name }
job-new-key = การสร้างคีย์ใหม่ให้ { $name }

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = สร้างคีย์ใหม่
new-key-description = ทุกไฟล์จะถูกเข้ารหัสลับใหม่ด้วยคีย์ใหม่ และทุกวิธีปลดล็อกจะถูกสร้างขึ้นใหม่ ผู้ที่เก็บคีย์เก่าไว้จึงเปิดเวอร์ชันถัดไปไม่ได้
new-key-recipients = สร้างวิธีปลดล็อกของบุคคลเหล่านี้ขึ้นใหม่หรือไม่ ไฟล์บีบอัดระบุว่าพวกเขาเป็นใคร แต่ใครก็ตามที่เคยมีคีย์ของไฟล์บีบอัดอาจเปลี่ยนข้อมูลนั้นได้: ตรวจสอบแต่ละคีย์หรือใบรับรอง
new-key-recipients-list = ผู้รับ
new-key-recipient-own = { $way } คีย์ { $name } ของคุณ
new-key-recipient-contact = { $way } ผู้ติดต่อ { $name } ของคุณ
new-key-certificate = ที่นี่ทราบเพียงชื่อเจ้าของใบรับรองตามที่ไฟล์บีบอัดระบุ: ตรวจสอบกับเจ้าของก่อนสร้างวิธีปลดล็อกนี้ขึ้นใหม่
new-key-password-hint = { $count ->
    [1] พิมพ์รหัสผ่านอีกครั้ง หรือรหัสผ่านใหม่: รหัสผ่านเดิมอ่านย้อนกลับไม่ได้ ปล่อยว่างไว้เพื่อเอารหัสผ่านออก
   *[other] พิมพ์รหัสผ่านอีกครั้ง หรือรหัสผ่านใหม่: รหัสผ่านเดิมอ่านย้อนกลับไม่ได้ ไฟล์บีบอัดมีรหัสผ่าน { $count } รายการ แต่คีย์ใหม่จะมีเพียงหนึ่งรายการ ปล่อยว่างไว้เพื่อเอารหัสผ่านออก
}
new-key-recovery-key = คีย์การกู้คืนจะถูกแทนที่ด้วยคีย์ใหม่ที่แสดงเพียงครั้งเดียว: คีย์เดิมจะใช้ไม่ได้อีก
new-key-security-key = คีย์ความปลอดภัยแต่ละอันต้องแตะหนึ่งครั้ง
new-key-windows-hello = Windows Hello จะขอใบหน้า ลายนิ้วมือ หรือ PIN ของคุณ
new-key-this-pc = “พีซีเครื่องนี้” อาจขอ PIN
new-key-keep-portable = เก็บวิธีปลดล็อกที่ใช้ได้บนเครื่องอื่นไว้อย่างน้อยหนึ่งวิธี
who-remove-question = เอา { $way } ออกจาก { $name } หรือไม่
who-remove-body = วิธีนี้จะเปิดไฟล์บีบอัดไม่ได้อีก ผู้ที่เคยเปิดได้อาจเก็บคีย์ไว้: คีย์ใหม่จะกันผู้นั้นออกจากเวอร์ชันถัดไป
remove = เอาออก
who-title = ผู้ที่เปิด { $name } ได้
who-new-key-hint = เข้ารหัสลับทุกอย่างใหม่ด้วยคีย์ใหม่
who-new-key = คีย์ใหม่…
who-add-to-archive = เพิ่มลงในไฟล์บีบอัด
who-add-way = เพิ่มวิธีปลดล็อก…
who-reading = กำลังอ่าน…
who-ways = วิธีปลดล็อก
who-your-key = (คีย์ { $name } ของคุณ)
who-contact = (ผู้ติดต่อ { $name })
who-this-pc-only = เฉพาะบนพีซีเครื่องนี้
who-post-quantum = หลังควอนตัม
who-classic = แบบดั้งเดิม: คอมพิวเตอร์ควอนตัมอาจเปิดได้
who-last-stays = วิธีปลดล็อกสุดท้ายที่ใช้ได้บนเครื่องอื่นต้องคงไว้
who-resists-quantum = ต้านทานคอมพิวเตอร์ควอนตัม: ทุกวิธีปลดล็อกเป็นแบบหลังควอนตัม
who-doesnt-resist-quantum = ไม่ต้านทานคอมพิวเตอร์ควอนตัม: บางวิธีปลดล็อกใช้คีย์แบบดั้งเดิม
who-removing-note = การเอาวิธีปลดล็อกออกไม่ใช่การเรียกคืน: ผู้ที่เคยเปิดไฟล์บีบอัดได้อาจเก็บคีย์ไว้ คีย์ใหม่จะกันผู้นั้นออกจากเวอร์ชันถัดไป
who-add-password = เพิ่มรหัสผ่าน
who-add-password-hint = ปล่อยว่างไว้หากไม่ต้องการเพิ่มรหัสผ่าน

## Unlocking an encrypted .bhive.

unlock-use-security-key = ใช้คีย์ความปลอดภัยหรือ Windows Hello
unlock-use-this-pc = ใช้พีซีเครื่องนี้หรือใบรับรองของคุณ
unlock-use-certificate = ใช้ใบรับรองของคุณ
unlock-use-key = ใช้คีย์ของคุณ
unlock-use-password = ใช้รหัสผ่าน
unlock-use-recovery-key = ใช้คีย์การกู้คืน
unlock-note-security-key = Windows จะขอให้แตะ ใส่ PIN หรือใช้ใบหน้าของคุณ
unlock-note-pin = Windows อาจขอ PIN
unlock-with-this-pc = ปลดล็อกด้วยพีซีเครื่องนี้
unlock-pin-warning = Windows จะบล็อก TPM เป็นเวลาหลายชั่วโมงหลังใส่ PIN ผิดหลายครั้ง หากไม่แน่ใจ ให้เปิดด้วยวิธีอื่น
unlock = ปลดล็อก
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: ไฟล์บีบอัดถูกเข้ารหัสลับ
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = เปิดไม่ได้: { $reason }
unlock-failed = เปิดไม่ได้ ลองอีกครั้ง หรือใช้วิธีปลดล็อกอื่น
unlock-recovery-key-hint = ตัวเลข 48 หลัก แบ่งเป็น 8 กลุ่ม กลุ่มละ 6 หลัก
unlock-here = บนเครื่องนี้
unlock-elsewhere = วิธีปลดล็อกอื่น
unlock-not-here = { $way }: ไม่มีบนเครื่องนี้
unlock-this-job = BeeZip ใช้สิ่งที่คุณพิมพ์สำหรับงานนี้เท่านั้น และจะไม่บันทึกไว้

job-signing = การลงนาม { $name }
job-removing-signatures = การเอาลายเซ็นออกจาก { $name }

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = คีย์การกู้คืน BeeZip สำหรับ { $name }
recovery-key-sheet-opens = คีย์นี้เปิด { $path } ได้เมื่อวิธีปลดล็อกอื่นใช้ไม่ได้ทั้งหมด
recovery-key-sheet-keep-away = ใครก็ตามที่มีคีย์นี้จะเปิดไฟล์บีบอัดได้: เก็บไว้ในที่ปลอดภัย แยกจากไฟล์บีบอัด
recovery-key-sheet-keep = ใครก็ตามที่มีคีย์นี้จะเปิดไฟล์บีบอัดได้: เก็บไว้ในที่ปลอดภัย
recovery-key-copied = คัดลอกแล้ว วางไว้ในที่ปลอดภัยก่อนคัดลอกสิ่งอื่น
recovery-key-no-clipboard = เข้าถึงคลิปบอร์ดไม่ได้ เลือกคีย์แล้วคัดลอก
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } คีย์การกู้คืน.txt
recovery-key-saved = บันทึกไปยัง { $path } แล้ว เก็บไฟล์ไว้ที่อื่นที่ไม่ใช่ข้างไฟล์บีบอัด
recovery-key-saving = การบันทึกคีย์การกู้คืน
recovery-key-printed = ส่งไปยังเครื่องพิมพ์แล้ว เก็บกระดาษไว้ในที่ปลอดภัย
recovery-key-title = คีย์การกู้คืนของคุณ
recovery-key-description = คีย์นี้เปิด { $name } ได้เมื่อวิธีปลดล็อกอื่นใช้ไม่ได้ทั้งหมด BeeZip แสดงคีย์นี้เพียงครั้งนี้และไม่เก็บไว้
recovery-key-copy = คัดลอก
recovery-key-save = บันทึก…
recovery-key-print = พิมพ์…
recovery-key-keep-hint = ใครก็ตามที่มีคีย์นี้จะเปิดไฟล์บีบอัดได้ เก็บไว้แยกจากไฟล์บีบอัด: บนกระดาษ หรือในตัวจัดการรหัสผ่าน
recovery-key-noted = จดไว้แล้ว

## Signing a .bhive.

sign-title = ลงนาม { $name }
sign-description = ลายเซ็นแสดงว่าใครเป็นผู้สร้างเนื้อหา และไม่มีสิ่งใดเปลี่ยนแปลงตั้งแต่นั้น การเปลี่ยนผู้ที่เปิดได้จะคงลายเซ็นไว้ การเปลี่ยนไฟล์ในไฟล์บีบอัดจะลบลายเซ็นออก
sign = ลงนาม
sign-its-signatures = ลายเซ็นของไฟล์บีบอัดนี้
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = เอาลายเซ็นของ { $signer } ออก ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = คีย์ของคุณที่ลงนามไฟล์นี้แล้ว: { $names }

job-adding-contact = การเพิ่ม { $name } ในผู้ติดต่อของคุณ

## A .bhive's signatures.

signature-status-valid = ถูกต้อง
signature-status-changed = ไม่ตรงกัน: ไฟล์บีบอัดเปลี่ยนไปหลังจากลงนาม
signature-status-unknown-algorithm = ตรวจสอบไม่ได้: อัลกอริทึมที่ BeeZip ไม่รู้จัก
signature-status-not-checked = ตรวจสอบไม่ได้
contact-added = { $name } เป็นผู้ติดต่อแล้ว
contact-added-body = ลายเซ็นของบุคคลนี้จะแสดงชื่อของเขาตั้งแต่นี้ไป
contact-adding = การเพิ่มผู้ติดต่อ
contact-name = ชื่อผู้ติดต่อ
contact-name-placeholder = ชื่อของบุคคลนี้
contact-add = เพิ่มในผู้ติดต่อ
signature-check-certificate = ระบบไม่เชื่อถือใบรับรองนี้ ตรวจสอบลายนิ้วมือ { $fingerprint } กับผู้ลงนามทางโทรศัพท์หรือต่อหน้า ก่อนเพิ่มเป็นผู้ติดต่อ
signature-check-fingerprint = ตรวจสอบลายนิ้วมือกับผู้ลงนามทางโทรศัพท์หรือต่อหน้า ก่อนเพิ่มเป็นผู้ติดต่อ
signatures-title = ลายเซ็นใน { $name }
signature-signed-by = ลงนามโดย
signature-certificate-for = ใบรับรองสำหรับ
signature-as-certificate-says = { $subject } ตามที่ใบรับรองระบุ
signature-status = สถานะ
signature-known = รู้จัก
signature-not-known = ไม่: ไม่ใช่คีย์ของคุณ ของผู้ติดต่อ หรือใบรับรองที่ระบบเชื่อถือ
signature-fingerprint = ลายนิ้วมือ
signature-certificate-fingerprint = ลายนิ้วมือของใบรับรอง
signature-issued-by = ออกโดย
signature-algorithm = อัลกอริทึม
signature-algorithm-post-quantum = { $name } (หลังควอนตัม)
signature-signed-at = ลงนามเมื่อ
signature-claimed = { $time } ตามที่ผู้ลงนามอ้าง: ไม่ได้พิสูจน์
signature-note = หมายเหตุ
# { $note } comes from the engine, in English.
signature-cant-add = เพิ่มในผู้ติดต่อของคุณไม่ได้: { $note }
signature-untrusted = ระบบไม่เชื่อถือใบรับรองนี้ ตรวจสอบลายนิ้วมือกับผู้ลงนามก่อนเชื่อถือสิ่งที่เขาลงนาม
signature = ลายเซ็น
signature-line-certificate-for = ใบรับรองสำหรับ { $subject }
signature-details = รายละเอียด…

job-adding-recovery-data = การเพิ่มข้อมูลการกู้คืนลงใน { $name }

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = { $name } ดูเหมือนจะเสียหาย ข้อมูลการกู้คืนอาจซ่อมได้
damage-looks-because = { $name } ดูเหมือนจะเสียหาย: { $message } ข้อมูลการกู้คืนอาจซ่อมได้
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = สิ่งที่ซ่อมไม่ได้จะสูญหาย: { $message }
damage-reads-in-full = ทุกรายการยังอ่านได้ครบถ้วน
damage-uncovered = { $name } เสียหายในส่วนที่ข้อมูลการกู้คืนไม่ครอบคลุม
damage-uncovered-because = { $name } เสียหายในส่วนที่ข้อมูลการกู้คืนไม่ครอบคลุม: { $message }
damage = ความเสียหาย
repair-button = ซ่อมแซม…
damage-has-recovery-data = ไฟล์บีบอัดนี้มีข้อมูลการกู้คืน ซึ่งอาจซ่อมได้
recovery-remove-question = เอาข้อมูลการกู้คืนออกจาก { $name } หรือไม่
recovery-remove-body = BeeZip จะเขียนไฟล์บีบอัดใหม่โดยไม่มีข้อมูลการกู้คืน เหมือนการกระชับ หลังจากนั้น “ซ่อมแซม” จะซ่อมความเสียหายไม่ได้
recovery-none = ไม่มี
recovery-add-button = เพิ่มข้อมูลการกู้คืน…
recovery-remove-hint = เขียนไฟล์บีบอัดใหม่โดยไม่มีข้อมูลการกู้คืน
recovery-remove-button = เอาออก…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = ข้อมูลการกู้คืนนี้{ $mends } ขนาดไฟล์ { $before } → { $after }
recovery-added = เพิ่มข้อมูลการกู้คืนลงใน { $name } แล้ว
recovery-add-title = เพิ่มข้อมูลการกู้คืนลงใน { $name }
recovery-add-description = ข้อมูลการกู้คืนทำให้ “ซ่อมแซม” สร้างส่วนที่เสียหายของไฟล์บีบอัดขึ้นใหม่ได้ครบทุกไบต์ ข้อมูลนี้ถูกเพิ่มไว้ท้ายไฟล์ จึงไม่ต้องใช้รหัสผ่าน คงลายเซ็นไว้ และไม่เพิ่มเวอร์ชัน
recovery-adding = กำลังเพิ่ม…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = ไฟล์บีบอัดนี้มีข้อมูลการกู้คืนอยู่แล้ว: { $line } สิ่งที่คุณเพิ่มจะครอบคลุมทั้งไฟล์บีบอัด ส่วนข้อมูลเดิมจะคงอยู่จนกว่าจะกระชับไฟล์บีบอัด
recovery-amount = ปริมาณ
recovery-amount-hint = สัดส่วนของขนาดไฟล์บีบอัด ยิ่งมากยิ่งซ่อมความเสียหายได้มาก และเพิ่มขนาดไฟล์ในปริมาณเท่ากัน

## Repairing a damaged .bhive.

repair-no-file = เลือกไฟล์ที่จะเขียน
repair-same-file = เลือกไฟล์อื่น หรือซ่อมในที่เดิม
repair-lost = ส่วนที่เสียหายเกินกว่าข้อมูลการกู้คืนจะซ่อมได้ { $count } ส่วน ถูกปล่อยไว้ตามเดิม: ไฟล์ที่มีข้อมูลอยู่ในส่วนนั้นจะอ่านไม่ได้
repair-cut-short = การแก้ไขไฟล์นี้เคยถูกขัดจังหวะ: ไฟล์บีบอัดที่ซ่อมแล้วถูกย้อนกลับไปเป็นเวอร์ชัน { $version } ซึ่งเป็นเวอร์ชันสุดท้ายที่สมบูรณ์ ({ $before } → { $after })
repair-nothing-mended = ไม่มีสิ่งใดใน { $name } ที่ซ่อมได้
repair-nothing-needed = ไม่มีสิ่งใดใน { $name } ที่ต้องซ่อม
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = สร้างขึ้นใหม่ครบทุกไบต์: { $rebuilt }
repair-mended-where-it-is = ซ่อม { $name } ในที่เดิมแล้ว
repair-title = ซ่อมแซม { $name }
repair-showing = การแสดงไฟล์บีบอัดที่ซ่อมแล้ว
repair-open-it = เปิดไฟล์
repair-mended-archive-label = ไฟล์บีบอัดที่ซ่อมแล้ว:
repair-description = BeeZip จะตรวจสอบไฟล์บีบอัดกับข้อมูลการกู้คืน และสร้างส่วนที่เสียหายขึ้นใหม่ครบทุกไบต์
repair-repairing = กำลังซ่อมแซม…
repair = ซ่อมแซม
repair-mended-archive = ไฟล์บีบอัดที่ซ่อมแล้ว
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = ข้างไฟล์เดิม ในชื่อ { $name }
repair-to-file = ไปยังไฟล์อื่น
repair-the-mended-archive = ไฟล์บีบอัดที่ซ่อมแล้ว
repair-in-place = เขียนทับ { $name } ในที่เดิม
repair-failing-disk = บนดิสก์ที่กำลังเสีย การเขียนไฟล์ใหม่ไว้ที่อื่นจะปลอดภัยกว่า

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = ยกเลิกแล้ว ไฟล์ที่เริ่มเขียนไว้ถูกลบออกแล้ว
job-cancelled = ยกเลิกแล้ว
# A line in a job's copied log.
job-log-warning = คำเตือน: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text } { $more }
edit-would-change = จะเปลี่ยน { $count } รายการใน { $name }
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = เพิ่ม { $count } ไฟล์
edit-replaced = แทนที่ { $count } รายการ
edit-removed = ลบ { $count } รายการ
edit-renamed = เปลี่ยนชื่อ { $count } รายการ
# The last part was added files.
edit-done-to = { $parts }ลงใน { $name }
# The last part was replaced or renamed entries.
edit-done-in = { $parts }ใน { $name }
# The last part was removed entries.
edit-done-from = { $parts }ออกจาก { $name }
edit-nothing = ไม่มีการเปลี่ยนแปลงใน { $name }
edit-unchanged = ไม่เปลี่ยนแปลง { $count } ไฟล์
edit-in-place = บันทึกในที่เดิม
edit-copied = คัดลอกตามเดิม { $count } รายการ
edit-recompressed = บีบอัดใหม่ { $count } รายการ
edit-skipped = ข้าม { $count } ไฟล์
edit-unencrypted = ไฟล์ใหม่ที่ไม่ได้เข้ารหัสลับ { $count } ไฟล์
summary-volumes = { $count } ส่วน
summary-extract-would = จะแยก { $count } รายการไปยัง { $dest }
summary-skipped = ข้าม { $count } รายการ
summary-renamed = เปลี่ยนชื่อ { $count } รายการ
summary-extracted = แยก { $count } ไฟล์ ขนาด { $size } ไปยัง { $dest } แล้ว
summary-create-would = จะเพิ่ม { $count } รายการ
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = เขียน { $what } แล้ว: { $count } ไฟล์ บีบอัดจาก { $before } เหลือ { $after } ({ $ratio })
summary-tested = ทุกรายการไม่มีปัญหา: { $count } รายการ (อ่าน { $size })
summary-versions = { $count } เวอร์ชัน
summary-versions-cut-short = { $count } เวอร์ชัน; การแก้ไขล่าสุดถูกขัดจังหวะ
summary-compacted = กระชับ { $name } แล้ว โดยเก็บไว้ { $count } เวอร์ชัน
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = เพิ่มข้อมูลการกู้คืนลงใน { $name } แล้ว: { $mends }
summary-convert-would = จะเขียน { $count } รายการ
summary-converted = เขียน { $what } แล้ว: { $count } ไฟล์ { $before } → { $after }
summary-converted-left-out = { $text }; ละไว้ { $count } รายการที่รูปแบบนี้เก็บไม่ได้
summary-opened = เปิด { $path } แล้ว
summary-wrote = เขียน { $path } แล้ว
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] วิธีปลดล็อก { $count } วิธี ทุกวิธีเป็นแบบหลังควอนตัม
    [some] วิธีปลดล็อก { $count } วิธี บางวิธีเป็นแบบดั้งเดิม
   *[none] วิธีปลดล็อก { $count } วิธี
}
summary-signatures = { $count ->
    [0] ตอนนี้ไม่มีลายเซ็น
   *[other] ตอนนี้มี { $count } ลายเซ็น
}
summary-folders = เปิดอยู่ { $count } โฟลเดอร์
summary-projfs-on = Projected File System ของ Windows: เปิด
summary-projfs-off = Projected File System ของ Windows: ปิด
summary-projfs-restart_needed = Projected File System ของ Windows: เปิดเมื่อ Windows เริ่มระบบใหม่
summary-projfs-unsupported = Projected File System ของ Windows: ไม่มีให้ใช้ที่นี่
summary-enabled-on = เปิดใช้ Projected File System ของ Windows แล้ว
summary-enabled-restart_needed = เปิดใช้ Projected File System ของ Windows แล้ว: จะทำงานเมื่อ Windows เริ่มระบบใหม่
summary-enabled-declined = ไม่ได้เปิดใช้ Projected File System ของ Windows: Windows ไม่ได้รับสิทธิ์
summary-key-made = สร้าง { $name } ({ $fingerprint }) แล้ว
summary-key-added = เพิ่ม { $name } ({ $fingerprint }) แล้ว
summary-key-deleted = ลบ { $name } แล้ว
summary-key-exported = ส่งออกคีย์แล้ว
summary-keys = { $count } คีย์
summary-certificates = ใบรับรอง { $count } ใบ
job-no-clipboard = เข้าถึงคลิปบอร์ดไม่ได้
job-no-clipboard-body = เลือกข้อความของงานแล้วคัดลอกแทน
job-copy-hint = คัดลอกชื่อ ผลลัพธ์ และบันทึกของงาน
job-copied = คัดลอกแล้ว
job-progress-bytes = { $done } จาก { $total }
job-progress-entries = { $done } จาก { $count } รายการ
job-progress-entries-done = { $count } รายการ
job-not-done = ยังไม่เสร็จ
job-hide-log = ซ่อนบันทึก
job-log = บันทึก ({ $count })
job-show-report = แสดงรายงาน
job-log-label = { $title }: บันทึก
job-log-more = อีก { $count } บรรทัด: “คัดลอก” จะคัดลอกบันทึกทั้งหมด
jobs-none = ไม่มีงาน
jobs-finished = งานที่เสร็จแล้ว { $count } งาน
jobs-running = งานที่กำลังทำ { $count } งาน
jobs = งาน
jobs-resize = ปรับขนาดรายการงาน
jobs-clear = ล้างงานที่เสร็จแล้ว
jobs-hide = ซ่อน
jobs-show = แสดง
jobs-list = รายการงาน

## The report of an extraction that met unsafe entries.

report-title = รายการที่ไม่ได้แยกตามที่จัดเก็บไว้
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = ข้าม ({ $count })
report-renamed = เปลี่ยนชื่อ ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = กลายเป็น
report-empty = รายงานว่างเปล่า

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } ไม่มีการเขียนสิ่งใด สิ่งที่ซ่อมไม่ได้จะสูญหาย การแยกยังคงนำทุกไฟล์ที่ความเสียหายไปไม่ถึงออกมาได้
job-window-not-extracted = ไม่ได้แยก: ไฟล์บีบอัดเปลี่ยนไปหลังจากลงนาม
job-window-changed-title = { $name } เปลี่ยนไปหลังจากลงนาม
job-window-dont-extract = ไม่แยก
job-window-extract-anyway = แยกต่อไป
job-window-changed-warning = สิ่งที่คุณแยกอาจไม่ใช่สิ่งที่ผู้ลงนามสร้างไว้
job-window-already-there = มี { $name } อยู่แล้ว
job-window-skip = ข้าม
job-window-keep-both = เก็บไว้ทั้งคู่
job-window-replace = แทนที่
job-window-add-to-it = เพิ่มลงในไฟล์นี้
job-window-add-to-it-hint = “เพิ่มลงในไฟล์นี้” จะเพิ่มไฟล์ลงในไฟล์บีบอัดนั้น และถามเกี่ยวกับไฟล์ที่มีอยู่แล้ว
job-window-keep-both-hint = “เก็บไว้ทั้งคู่” จะเขียน { $name } ไว้ข้างไฟล์นั้น
# How long a job has left: "2 min left".
job-time-left = เหลืออีก { $time }
job-window-open-folder = เปิดโฟลเดอร์
job-window-skipped = ข้ามแล้ว: ไฟล์บีบอัดยังคงเหมือนเดิม
job-window-done = เสร็จสิ้น
job-window-cancelled = ยกเลิกแล้ว
job-window-failed = { $title } ล้มเหลว
job-window-some-failed = เสร็จสิ้น แต่ล้มเหลว { $failed } จาก { $count } รายการ
# Which step runs: "2 of 3".
job-window-position = { $position } จาก { $count }
job-window-results = ผลลัพธ์

## Password and overwrite prompts.

password-needed = ต้องใช้รหัสผ่าน
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: “{ $name }” ถูกเข้ารหัสลับ
password-this-job = BeeZip ใช้รหัสผ่านนี้สำหรับงานนี้เท่านั้น และจะไม่บันทึกไว้
overwrite-Replace = แทนที่
overwrite-ReplaceAll = แทนที่ทั้งหมด
overwrite-Skip = ข้าม
overwrite-SkipAll = ข้ามทั้งหมด
overwrite-Rename = เก็บไว้ทั้งคู่
overwrite-already-in = มี { $name } อยู่ใน { $archive } แล้ว
overwrite-exists = มีไฟล์ชื่อนี้อยู่แล้ว
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = “แทนที่” จะใส่ไฟล์ใหม่แทนไฟล์เดิม “เก็บไว้ทั้งคู่” จะเพิ่มไฟล์ใหม่ด้วยชื่อใหม่ เช่น “ชื่อ (1).txt”
overwrite-extracting-hint = “เก็บไว้ทั้งคู่” จะแยกไฟล์ด้วยชื่อใหม่ เช่น “ชื่อ (1).txt”

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = ทั้งหมด
bench-cell-all-threads = { $cell }, ทุกเธรด
bench-cell-threads = { $cell }, { $count } เธรด
bench-mbps = { $speed } MB/วินาที
bench-seconds = { $seconds } วินาที
bench-speed-across = ความเร็วที่แสดง
bench-compression-speed = ความเร็วในการบีบอัด
bench-decompression-speed = ความเร็วในการคลายการบีบอัด
bench-codecs = โคเดก
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 เธรด · ■ หลายเธรด · ◆ ทุกเธรด
bench-empty = แต่ละเซลล์จะแสดงที่นี่เมื่อทำเสร็จ
bench-axis-compression = ความเร็วในการบีบอัด, MB/วินาที (สเกลลอการิทึม)
bench-axis-decompression = ความเร็วในการคลายการบีบอัด, MB/วินาที (สเกลลอการิทึม)
bench-axis-size = ขนาดหลังบีบอัด (ยิ่งเล็กยิ่งอยู่สูง)
bench-tip-size = { $percent } ของขนาด ({ $size })
bench-tip-compressing = การบีบอัด: { $speed }, หน่วยความจำ { $memory }
bench-tip-decompressing = การคลายการบีบอัด: { $speed }, หน่วยความจำ { $memory }
bench-results = ผลการทดสอบประสิทธิภาพ
bench-codec = โคเดก
bench-compressing = การบีบอัด
bench-decompressing = การคลายการบีบอัด
bench-memory-compressing = หน่วยความจำขณะบีบอัด
bench-memory-decompressing = หน่วยความจำขณะคลายการบีบอัด
bench-time = เวลา
# { $error } comes from the engine, in English.
bench-cell-failed = ล้มเหลว: { $error }
bench-grid-default = โคเดกและระดับที่ใช้บ่อย (ประมาณ 10 วินาที)
bench-grid-full = ทุกโคเดกในทุกระดับ (ไม่กี่นาที)
bench-grid-threads = zstd และ xz บน 1, 4 และทุกเธรด (64 MB ประมาณหนึ่งนาที)
bench = ทดสอบประสิทธิภาพ
bench-pick-title = ทดสอบประสิทธิภาพกับไฟล์
bench-description = แต่ละโคเดกจะบีบอัดและคลายการบีบอัดข้อมูลตัวอย่างในหน่วยความจำ ไม่มีการเขียนสิ่งใด
bench-sample = ข้อมูลตัวอย่าง
bench-sample-own = ของ BeeZip เอง: ข้อความ JSON โค้ด ตารางไบนารี และไบต์สุ่ม รวม 8 MB
bench-sample-file = ไฟล์หนึ่งไฟล์ อ่านเป็น 16 ช่วงตลอดทั้งไฟล์
bench-file = ไฟล์
bench-cells-label = เซลล์
bench-cancelled = ยกเลิกหลังจากทำไป { $cells } เซลล์ ใน { $secs } วินาที
bench-done = { $cells } เซลล์ใน { $secs } วินาที บนตัวประมวลผลแบบลอจิคัล { $cpus } ตัว
bench-failed = ล้มเหลว { $count } เซลล์
bench-cell-of = เซลล์ { $cell } จาก { $count }: { $current }
bench-preparing = กำลังเตรียมข้อมูลตัวอย่าง…

## About BeeZip, and the update banner.

about-notices-failed = โหลดประกาศไม่ได้ THIRD_PARTY_NOTICES.md อยู่ข้าง BeeZip.exe
about-loading = กำลังโหลด…
about-checking = กำลังตรวจสอบ…
about-up-to-date = BeeZip { $version } เป็นเวอร์ชันล่าสุด
about-available-download = BeeZip { $version } พร้อมให้ใช้งาน: แบนเนอร์ใต้แท็บจะดาวน์โหลดให้
about-available-install = BeeZip { $version } พร้อมให้ใช้งาน: แบนเนอร์ใต้แท็บจะติดตั้งให้
about-store = Microsoft Store จะอัปเดต BeeZip สำเนานี้ให้เป็นปัจจุบัน
about-check = ตรวจหาการอัปเดต
about-update-check = การตรวจหาการอัปเดต
about-title = เกี่ยวกับ BeeZip
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, บิลด์ { $profile }
about-version-commit = BeeZip { $version }, { $platform }, บิลด์ { $profile }, คอมมิต { $commit }
about-license = ใช้สัญญาอนุญาต MIT หรือ Apache-2.0 ตามที่คุณเลือก
about-formats = รูปแบบ
about-read = อ่าน
about-encrypt = เข้ารหัสลับ
about-codecs = โคเดก: { $codecs } ทุกรูปแบบแบ่งเป็นหลายส่วนได้ (“a.zip.001”…) และไฟล์บีบอัดแบบแบ่งส่วนเปิดได้จากส่วนใดก็ได้
about-notices = ประกาศของบุคคลที่สาม
update-downloading-share = กำลังดาวน์โหลด… { $share }
update-downloading = กำลังดาวน์โหลด…
update-waiting = กำลังรอให้งาน { $count } งานเสร็จ…
update-installing = กำลังติดตั้ง BeeZip จะเริ่มใหม่…
update-available = BeeZip { $version } พร้อมให้ใช้งานแล้ว
update-whats-new = มีอะไรใหม่
update-download = ดาวน์โหลด
update-when-jobs-finish = อัปเดตเมื่องานเสร็จ
update-and-restart = อัปเดตและเริ่มใหม่

## Copy as CLI.

cli-no-clipboard = เข้าถึงคลิปบอร์ดไม่ได้ เลือกบรรทัดด้านบนแล้วคัดลอก
cli-copy-hint = คัดลอกคำสั่ง beezip ที่ทำงานเดียวกัน
cli-copy = คัดลอกเป็น CLI
cli-password-left-out = ไม่ได้ใส่รหัสผ่านไว้ในคำสั่ง คำสั่งจะถามรหัสผ่านเอง

## The preview pane.

preview-too-big = รูปภาพนี้ใหญ่กว่า 16 MB ซึ่งใหญ่เกินกว่าจะแสดงตัวอย่างได้ แยกไฟล์ออกมาเพื่อเปิด
preview-cancelled = ยกเลิกการแสดงตัวอย่างแล้ว
preview-first-64k = แสดง 64 KB แรก
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = บางไบต์ไม่ใช่ UTF-8 และแสดงเป็น �
preview-load-more = โหลดเพิ่มเติม
preview-sha256-no-clipboard = เลือก SHA-256 แล้วคัดลอกแทน
preview-copy-sha256 = คัดลอก SHA-256
preview-copy-sha256-hint = คัดลอก SHA-256 ของไฟล์
preview-select = เลือกไฟล์เพื่อแสดงตัวอย่าง
preview-solid = ไฟล์บีบอัดนี้เป็นแบบโซลิด: การแสดงตัวอย่างไฟล์ต้องคลายการบีบอัดทุกอย่างที่เก็บไว้ก่อนไฟล์นั้นในบล็อกเดียวกัน ซึ่งอาจใช้เวลาสักครู่
preview-files = แสดงตัวอย่างไฟล์

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = คำสั่ง
palette-placeholder = พิมพ์คำสั่งหรือการดำเนินการ…
palette-no-match = ไม่มีคำสั่งที่ตรงกัน
# The list of what matches what was typed, for screen readers.
palette-matches = คำแนะนำ
form-no-arguments = คำสั่งนี้ไม่มีอาร์กิวเมนต์
form-choose = เลือก…
form-default = ค่าเริ่มต้น
form-one-per-line = หนึ่งรายการต่อบรรทัด

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (ดับเบิลคลิกเพื่อใช้ความกว้างเริ่มต้น)
splitter-hint-height = { $label } (ดับเบิลคลิกเพื่อใช้ความสูงเริ่มต้น)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = เปิดไฟล์บีบอัด แบบหลังควอนตัม (age1pq1…)
key-kind-classic = เปิดไฟล์บีบอัด แบบดั้งเดิม (age1…) สำหรับเครื่องมือ age รุ่นเก่า
key-kind-signing = ลงนามไฟล์บีบอัด (bzsig1…)
key-kind-short-post-quantum = เปิดไฟล์บีบอัด แบบหลังควอนตัม
key-kind-short-classic = เปิดไฟล์บีบอัด แบบดั้งเดิม
key-kind-short-signing = ลงนามไฟล์บีบอัด
key-kind-short-certificate = ใบรับรอง
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, ออกโดย { $issuer }
contact-certificate-self = { $who }, ลงนามด้วยตนเอง
contact-certificate-until = { $text }, ใช้ได้ถึง { $day }
contact-certificate-expired = { $text }, หมดอายุเมื่อ { $day }
keys-sealed-windows = Windows เก็บคีย์ส่วนตัวแบบปิดผนึกไว้สำหรับบัญชีของคุณ และคีย์จะไม่ออกจากพีซีเครื่องนี้ เว้นแต่คุณจะสำรองไว้
keys-sealed-macos = คีย์ส่วนตัวถูกเก็บไว้ในพวงกุญแจ (Keychain) ล็อกอินของคุณ และจะไม่ออกจาก Mac เครื่องนี้ เว้นแต่คุณจะสำรองไว้
keys-sealed-other = คีย์ส่วนตัวถูกเก็บไว้ในไฟล์ที่มีเพียงคุณอ่านได้ เหมือนที่ age และ ssh เก็บคีย์ของตน
keys-no-clipboard-body = คลิกที่หน้าต่างแล้วลองอีกครั้ง
keys-backup-title = สำรอง { $name }
keys-backup-description = ใครก็ตามที่มีข้อมูลนี้จะเปิดสิ่งที่คีย์นี้เปิดได้ หรือลงนามในนามของคุณได้ เก็บไว้แบบออฟไลน์ในที่ปลอดภัย
keys-private-copied = คัดลอกคีย์ส่วนตัวแล้ว
keys-certificate-copied = คัดลอกใบรับรองของ { $name } แล้ว
keys-public-copied = คัดลอกคีย์สาธารณะของ { $name } แล้ว
keys-show-private-question = แสดงคีย์ส่วนตัวของ { $name } หรือไม่
keys-show-private-body = { $signing ->
    [yes] ใครก็ตามที่มีคีย์นี้จะเปิดสิ่งที่คีย์นี้เปิดได้ หรือลงนามในนามของคุณได้
   *[no] ใครก็ตามที่มีคีย์นี้จะเปิดสิ่งที่คีย์นี้เปิดได้
}
keys-show-it = แสดง
keys-delete-own-signing = คุณจะลงนามด้วยคีย์นี้ไม่ได้อีก
keys-delete-own = ไฟล์บีบอัดที่มีเพียงคีย์นี้เปิดได้จะเปิดไม่ได้อีก
keys-delete-contact = ไฟล์บีบอัดที่คุณสร้างจะไม่เสนอผู้ติดต่อนี้อีก
keys-delete-question = ลบ { $name } หรือไม่
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, เพิ่มเมื่อ { $date }
# { $reason } comes from the system, in English.
keys-refused = รู้จักลายเซ็นของบุคคลนี้ แต่เข้ารหัสลับไฟล์บีบอัดสำหรับใบรับรองนี้ไม่ได้: { $reason }
keys-copy-certificate = คัดลอกใบรับรองของ { $name }
keys-copy-public = คัดลอกคีย์สาธารณะของ { $name }
keys-copy-certificate-hint = คัดลอกใบรับรอง (PEM)
keys-copy-public-hint = คัดลอกคีย์สาธารณะเพื่อแชร์
keys-backup-hint = แสดงคีย์ส่วนตัวเพื่อสำรอง
keys-backup = สำรอง…
keys-delete-name = ลบ { $name }
keys-ready = { $name } พร้อมใช้งานแล้ว
keys-ready-signing = เลือกคีย์นี้ใน “ลงนามด้วย”
keys-ready-share = แชร์คีย์สาธารณะเพื่อให้ผู้อื่นเข้ารหัสลับสำหรับคุณได้
keys-make = สร้างคีย์
keys-name-placeholder = ชื่อ เช่น งาน
keys-what-for = ใช้สำหรับ
keys-make-button = สร้าง
keys-add = เพิ่มคีย์หรือใบรับรอง
filter-keys-certificates = คีย์และใบรับรอง
keys-one-of-yours = { $name } เป็นคีย์หนึ่งของคุณ
keys-add-hint = คีย์สาธารณะ (age1…, age1pq1…, bzsig1…) หรือใบรับรองของผู้อื่น (.cer, .crt, .der, .pem) จะเป็นผู้ติดต่อ ส่วนคีย์ส่วนตัวจะเป็นคีย์ของคุณ
keys-whose = เป็นของใคร
keys-paste-instead = วางแทน
keys-key = คีย์
keys-paste-placeholder = วางคีย์หรือใบรับรองที่นี่
keys-from-file = จากไฟล์…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = ใช้เข้ารหัสลับและลงนามได้
certificate-can-encrypt = ใช้เข้ารหัสลับได้
certificate-can-sign = ใช้ลงนามได้
certificate-cant = ใช้ไม่ได้
certificate-key-software = คีย์ส่วนตัวอยู่ที่นี่
certificate-key-smart-card = คีย์ส่วนตัวอยู่บนสมาร์ทการ์ด
certificate-key-tpm = คีย์ส่วนตัวอยู่ใน TPM
certificate-key-file = คีย์ส่วนตัวอยู่ในไฟล์
certificate-no-key = ไม่มีคีย์ส่วนตัวที่นี่
certificate-untrusted = ระบบไม่เชื่อถือ
certificate-expired = หมดอายุแล้ว
certificates-list-failed = แสดงรายการใบรับรองไม่ได้: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = ไม่มีใบรับรองใน “ส่วนบุคคล” หรือ “บุคคลอื่น” ที่ใช้เข้ารหัสลับหรือลงนามได้
certificates-none-macos = ไม่มีใบรับรองในพวงกุญแจ (Keychain) ของคุณที่ใช้เข้ารหัสลับหรือลงนามได้
certificates-none-other = บน Linux ใบรับรองมาจากไฟล์: เลือกได้ใน “บุคคลและคีย์”
certificates-title = ใบรับรอง
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = ออกโดย { $issuer }, { $algorithm }, ใช้ได้ถึง { $date }
certificate-line-store = ออกโดย { $issuer }, { $algorithm }, ใช้ได้ถึง { $date }, ใน { $store }
certificate-store-other-people = บุคคลอื่น
certificate-store-personal = ส่วนบุคคล
certificate-cant-encrypt = เข้ารหัสลับไม่ได้: { $reason }
keys-yours = คีย์ของคุณ
# { $sealed } says where the private keys are kept.
keys-yours-description = คีย์ที่ใช้เข้ารหัสลับไฟล์บีบอัดสำหรับคุณได้ และคีย์ที่ใช้ลงนาม { $sealed }
keys-list-failed = แสดงรายการคีย์ของคุณไม่ได้: { $error }
keys-none = ยังไม่มีคีย์
keys-contacts = ผู้ติดต่อ
keys-contacts-description = คีย์สาธารณะและใบรับรองของผู้อื่นตามชื่อ เพื่อเข้ารหัสลับสำหรับผู้นั้นและเพื่อรู้จักลายเซ็นของผู้นั้น
keys-no-contacts = ยังไม่มีผู้ติดต่อ
certificates-description = ใบรับรองในระบบที่ใช้เข้ารหัสลับหรือลงนามไฟล์บีบอัดได้

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = เส้นทางที่ไต่ออกไปด้วย ..
skip-reason-outside-dest = อยู่นอกปลายทาง
skip-reason-links-disabled = ปิดการสร้างลิงก์อยู่
skip-reason-link-outside = ลิงก์ชี้ออกนอกปลายทาง
skip-reason-link-target-missing = ไม่พบเป้าหมายของลิงก์
skip-reason-invalid-path = เส้นทางไม่ถูกต้อง
skip-reason-unsupported = ไม่รองรับ
skip-reason-unreadable = อ่านไม่ได้
skip-reason-exists = มีอยู่แล้ว
skip-reason-not-newer = ไม่ใหม่กว่าไฟล์ที่มีอยู่
skip-reason-blocked = ถูกบล็อก
skip-reason-link-failed = สร้างลิงก์ไม่ได้
