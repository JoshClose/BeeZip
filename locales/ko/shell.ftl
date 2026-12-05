# BeeZip in Explorer, in Korean (ko).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
# Explorer's menu, and the preview pane. CONTRIBUTING.md says how to translate it.

## Explorer's menu. Use the words Explorer itself uses in your language ("Extract all…",
## "Open with"). Keep titles short: BeeZip cuts a name to keep its title within 40
## characters, so the fewer the words, the more of the name shows.

# { $name } is the archive's name; the \ after it says it's a folder.
menu-open = BeeZip으로 열기
menu-open-folder = { $count ->
   *[other] 폴더로 열기
}
menu-extract-here = 여기에 압축 풀기
menu-extract-folder = "{ $name }\"에 압축 풀기
menu-extract-each = 각각 별도 폴더에 압축 풀기
menu-extract-to = 압축 풀기…
menu-test = { $count ->
   *[other] 압축 파일 테스트
}
menu-close = 닫기
# { $name } is the new archive's file name: "photos.zip".
menu-add = "{ $name }"에 추가
menu-compress-to = 압축하기…

## The preview pane, in Explorer's preview pane beside a selected archive.

preview-no-path = BeeZip에서 열면 내용을 볼 수 있습니다.
preview-online-only = 이 파일은 온라인 전용입니다. 다운로드하려면 파일을 여세요.
preview-turned-off = BeeZip 설정에서 미리 보기가 꺼져 있습니다.
preview-names-encrypted = 이름이 암호화되어 있습니다. 내용을 보려면 BeeZip에서 열고 암호를 입력하세요.
# An archive inside a compressed file that has to be read whole first (an .iso.xz).
preview-too-slow = 여는 데 미리 보기에 허용되는 시간보다 오래 걸렸습니다. 내용을 보려면 BeeZip에서 여세요.
preview-reading = 읽는 중…
preview-empty = 비어 있습니다.
# { $message } is the reader's own message, in English, or preview-internal.
preview-cant-read = BeeZip에서 이 파일을 읽을 수 없습니다: { $message }
preview-internal = 읽는 중에 문제가 발생했습니다.
preview-stopped = { $seconds }초 동안 읽은 후 중지했습니다. 모두 보려면 BeeZip에서 여세요.

# The summary's labels, left of their values.
preview-label-contents = 내용
preview-label-size = 크기
preview-label-packed = 압축 크기
preview-label-method = 방식
preview-label-encrypted = 암호화
preview-label-versions = 버전
preview-label-signed = 서명
preview-label-comment = 주석

# The list's columns.
preview-column-name = 이름
preview-column-size = 크기

# Never a signer's name: the pane checks no signature.
preview-signed-yes = 예 · BeeZip에서 확인하세요
preview-encrypted-all = 예
preview-encrypted-some = 일부 파일

# "156 files in 31 folders, 2 links", and "so far" when the listing was cut short.
preview-files = 파일 { $count }개
preview-folders = 폴더 { $count }개
preview-links = 링크 { $count }개
# { $files } and { $folders } are preview-files and preview-folders, which is only used here.
preview-contents = { $folders }에 { $files }
preview-contents-links = { $contents }, { $links }
preview-so-far = 지금까지 { $contents }

# The archive's size, and the share of the unpacked size it is: "866 KiB (36%)". Write the
# percentage as your language does ("36 %", "%36").
preview-packed-share = { $size }({ $percent }%)
# A split archive: "2.0 KiB in 3 parts". { $count } is always 2 or more.
preview-packed-parts = { $size }, { $count }개 부분으로 분할
# "LZMA2:24, BCJ, solid": { $methods } are the compression methods' own names.
preview-solid = { $methods }, 솔리드
# "3 · latest 2026-11-03 14:05".
preview-versions-latest = { $count } · 최신 { $when }

## Sizes. { $n } is already written as your language writes numbers: "1.5", "1,5".

size-b = { $n }바이트
size-kib = { $n }KB
size-mib = { $n }MB
size-gib = { $n }GB
size-tib = { $n }TB
size-pib = { $n }PB

## What a file is: in the preview pane, and in Explorer's Type column for the types BeeZip
## opens. Keep the formats' own names (ZIP, RAR, Debian, NSIS) as they are.

type-bhive = BeeZip 압축 파일
type-zip = ZIP 압축 파일
type-tar = tar 압축 파일
type-7z = 7z 압축 파일
type-rar = RAR 압축 파일
type-cpio = cpio 압축 파일
type-ar = ar 압축 파일
type-deb = Debian 패키지
type-rpm = RPM 패키지
type-cab = 캐비닛 파일
type-lzh = LHA 압축 파일
type-iso = ISO 이미지
type-squashfs = squashfs 이미지
type-dmg = Apple 디스크 이미지
type-arj = ARJ 압축 파일
type-ace = ACE 압축 파일
type-zoo = ZOO 압축 파일
type-arc = ARC 압축 파일
type-pkg = macOS 패키지
type-xar = XAR 압축 파일
type-wim = WIM 이미지
type-chm = CHM 도움말 파일
type-msi = Windows Installer 패키지
type-nsis = NSIS 설치 프로그램
type-vhdx = VHDX 디스크 이미지
type-vhd = VHD 디스크 이미지
type-vmdk = VMDK 디스크 이미지
type-qcow2 = QCOW2 디스크 이미지
type-vdi = VDI 디스크 이미지
type-fat = FAT 이미지
type-ntfs = NTFS 이미지
type-ext = ext2/3/4 이미지
type-hfs = HFS+ 이미지
type-apfs = APFS 이미지
type-cramfs = CramFS 이미지
type-gpt = GPT 디스크 이미지
type-mbr = MBR 디스크 이미지
# A file compressed on its own, in the preview pane: "Compressed file, gzip".
type-stream = 압축된 파일
# The same in Explorer's Type column: { $codec } is the compression's name, "gzip".
type-compressed = { $codec } 압축 파일
# The first part of a split archive (.001).
type-split = 분할 압축 파일, 첫 번째 부분
