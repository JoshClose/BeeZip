# BeeZip's app, in Korean (ko).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (ko): the words this translation uses throughout.
# archive → 압축 파일 (as Korean archive managers and GNOME's 압축 관리자 say it)
# entry → 항목
# item (in Explorer's sense) → 항목
# file → 파일
# folder → 폴더
# extract → 압축 풀기 (Extract all → 모두 압축 풀기, as Explorer says it)
# compress → 압축 / 압축하다; decompress → 압축 해제
# add → 추가
# open → 열기
# test → 테스트
# convert → 변환
# repair → 복구 (as Windows' Settings names an app's Repair)
# mend → 복구 (the same word as repair); rebuild → 재구성
# recovery data → 복구 데이터 (a RAR's recovery record → 복구 레코드)
# recovery key → 복구 키 (as BitLocker's)
# password → 암호 (as Windows names it)
# key → 키
# public key → 공개 키; private key → 개인 키; signing key → 서명 키
# contact → 연락처
# certificate → 인증서; Windows' stores Personal / Other People → 개인 / 다른 사용자 (as certmgr names them)
# signature / sign → 서명 / 서명하다; signer → 서명자; fingerprint → 지문
# encrypt / encrypted → 암호화하다 / 암호화된
# unlock → 잠금 해제
# way in → 잠금 해제 방법
# who can open (the dialog) → 열 수 있는 사람
# overwrite → 덮어쓰기; replace → 바꾸기 (교체 in a job's summary); keep both → 둘 다 유지
# skip → 건너뛰기
# job → 작업
# version → 버전
# damaged → 손상된; damage → 손상; a damaged place → 곳
# dropped (signatures) → 제거됨; remove → 제거; delete → 삭제
# compact → 정리
# covered (by recovery data) → 보호 범위
# solid → 솔리드
# volume (of a split archive) → 볼륨; part → 부분
# level → 수준
# settings → 설정
# preview → 미리 보기
# preview pane → 미리 보기 창
# right-click menu → 오른쪽 클릭 메뉴
# Explorer → 파일 탐색기
# open as a folder → 폴더로 열기
# mark of the web → 웹 표시 (Settings' "Downloaded mark" → 다운로드 표시)
# Default apps → 기본 앱
# This PC → 내 PC
# security key → 보안 키
# post-quantum → 양자 내성; classic → 기존 방식
# command line → 명령줄
# AI assistant → AI 도우미
# Projected File System → kept in English, as Windows' optional feature
# Counters: 개 for files, folders, entries, items, keys, jobs, signatures and the like; 곳 for
# damaged places; 줄 for lines.
# Particles: after a value, only those that don't change with the sound before them (에, 에서,
# 의, 도, 까지); otherwise a noun names the value's kind first ("{ $name } 파일을"), or a
# value goes in parentheses after its noun ("내 키({ $keys })로"), or Microsoft's 을(를).

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip에서 찾을 수 없습니다.
error-UnsupportedFormat = BeeZip에서 열 수 없는 파일 형식입니다.
error-UnsupportedOperation = 이 압축 파일에서는 BeeZip이 그 작업을 할 수 없습니다.
error-PasswordRequired = 암호가 필요합니다.
error-WrongPassword = 암호가 올바르지 않습니다.
error-Corrupt = 압축 파일이 손상되었습니다.
error-OutsideSandbox = 여기에서 BeeZip이 쓸 수 있는 폴더 밖입니다.
error-KeyRequired = 암호화되어 있으며, 여기에 있는 어떤 것으로도 열 수 없습니다.
error-SignatureRequired = 필요한 서명자의 서명이 없습니다.
error-Conflict = 해당 위치에 이미 항목이 있습니다.
error-LimitExceeded = BeeZip의 제한 중 하나를 넘습니다.
error-Cancelled = 취소되었습니다.
error-BackendUnavailable = BeeZip이 이 작업에 필요한 구성 요소를 사용할 수 없습니다.
error-Io = 파일을 읽거나 쓰지 못했습니다.
error-Unsafe = 일부 항목은 압축을 풀면 안전하지 않아 제외했습니다.
error-InvalidArgs = BeeZip이 할 수 없는 작업을 요청받았습니다.
error-Internal = BeeZip에서 문제가 발생했습니다.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = 손상된 항목 { $count }개({ $what })
error-already-exists = 이미 있습니다: `{ $path }`
# { $dest } is the folder the files went to.
error-unsafe-skipped = 안전하지 않은 항목 { $count }개를 건너뛰었습니다. { $dest }에 파일 { $files }개의 압축을 풀었습니다
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = `{ $entry }` 항목의 압축을 풀지 않았습니다: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. 이 압축 파일에는 복구 데이터가 있어 복구할 수 있을 수도 있습니다: { $command }
error-recovery-mends = { $error }. { $places }곳({ $size })이 손상되었으며, 복구 데이터로 복구할 수 있습니다: { $command }
error-recovery-mends-itself = { $error }. 복구 데이터 자체의 { $places }곳이 손상되었으며, 복구 데이터로 복구할 수 있습니다: { $command }
error-recovery-too-much = { $error }. { $places }곳({ $size })이 손상되었으며, 이는 복구 데이터로 복구할 수 있는 범위(최대 { $most }곳 또는 연속 { $run })를 넘으므로 복구할 수 없습니다
error-recovery-too-much-itself = { $error }. 복구 데이터 자체의 { $places }곳이 손상되었으며, 이는 복구 데이터로 복구할 수 있는 범위(최대 { $most }곳 또는 연속 { $run })를 넘으므로 복구할 수 없습니다
error-recovery-no-damage = { $error }. 복구 데이터의 보호 범위에서는 손상이 발견되지 않아 이 문제는 복구할 수 없습니다

## The welcome screen, shown with no archive open.

welcome-drop-here = 여기에 파일을 놓으세요
welcome-drop-to-open = 놓으면 열립니다
welcome-intro = 압축 파일을 놓으면 내용을 살펴볼 수 있고, 파일과 폴더를 놓으면 새 압축 파일로 압축할 수 있습니다. BeeZip은 zip, 7z, RAR, tar 및 압축된 파일을 읽으며, 분할 압축 파일도 읽습니다.
welcome-open = 압축 파일 열기…
welcome-open-as-folder = 폴더로 열기…
welcome-open-as-folder-title = 모든 프로그램에서 사용할 수 있는 폴더로 압축 파일 표시
welcome-new = 새 압축 파일…
welcome-settings = 설정
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K를 누르면 모든 명령이 표시됩니다.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = BeeZip으로 압축 파일을 여시겠습니까?
default-app-choose = BeeZip 선택…
default-app-not-now = 나중에
default-app-close = 닫기
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = 설정의 BeeZip 페이지에서 사용하는 파일 형식마다 BeeZip을 선택할 수 있습니다.
default-app-windows-settings = 설정 → 앱 → 기본 앱에서 사용하는 파일 형식마다 BeeZip을 선택할 수 있습니다.
default-app-other = BeeZip이 zip, 7z, tar 및 BeeZip이 읽는 다른 압축 파일을 여는 앱이 됩니다.
default-app-macos = BeeZip이 zip, 7z, tar 및 BeeZip이 읽는 다른 압축 파일을 여는 앱이 됩니다. macOS에서 확인을 요청할 수 있습니다.
default-app-choosing = BeeZip 선택
default-app-another = 다른 앱

opening-title = 압축 파일 열기
opening-description = { $platform ->
    [windows] 파일 탐색기에서 각 압축 파일 형식을 여는 앱입니다.
    [macos] Finder에서 각 압축 파일 형식을 여는 앱입니다.
   *[other] 파일 관리자에서 각 압축 파일 형식을 여는 앱입니다.
}
opening-now = 현재
opening-checking = 확인하는 중…
opening-check-failed = 확인할 수 없습니다: { $error }
opening-unknown = 각 형식을 여는 앱을 시스템에서 알려 주지 않습니다.
opening-windows-asks = Windows에서 물어봄
opening-no-app = 앱 없음
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = Microsoft Store의 BeeZip
opening-copy-in = BeeZip({ $folder })
opening-another-copy = BeeZip의 다른 사본
opening-no-types = 아직 형식 없음
opening-not-installed = 이 BeeZip은 설치되지 않은 사본이므로 파일 형식을 변경하지 않습니다.
opening-default-apps = 기본 앱
opening-default-apps-title = Windows 설정의 BeeZip 페이지: 여기에서 형식마다 BeeZip을 선택합니다
opening-with-beezip = BeeZip으로 압축 파일 열기

## Settings. A `$platform` is windows, macos or linux.

settings-title = 설정
settings-description = 변경 내용은 바로 저장됩니다.
settings-created-later = (설정을 변경하면 만들어짐)
settings-open-config = config.toml 열기
settings-opening-config = config.toml 여는 중
settings-show-in-folder = 폴더에 표시
settings-showing-config = config.toml 표시 중
settings-done = 완료
settings-load-failed = 설정을 읽을 수 없습니다: { $error }
settings-config-broken = config.toml 파일을 사용할 수 없으므로 수정될 때까지 BeeZip에서 기본값을 사용합니다. 파일이 아직 유효한 TOML이면 여기에서 설정을 변경할 때 파일이 수정됩니다.
settings-paths-none = 없음

settings-appearance = 모양
settings-theme = 테마
settings-theme-hint = { $platform ->
    [macos] '시스템'은 macOS의 라이트 모드 또는 다크 모드를 따릅니다.
    [linux] '시스템'은 시스템의 밝은 모드 또는 어두운 모드를 따릅니다.
   *[windows] '시스템'은 Windows의 밝은 모드 또는 어두운 모드를 따릅니다.
}
theme-system = 시스템
theme-light = 밝게
theme-dark = 어둡게

settings-language = 언어
settings-language-system = { $platform ->
    [macos] macOS와 같음({ $name })
    [linux] 시스템과 같음({ $name })
   *[windows] Windows와 같음({ $name })
}
settings-language-hint = { $platform ->
    [windows] 앱, 작업 창, 파일 탐색기 메뉴 및 미리 보기 창에 적용됩니다. 명령줄은 영어로 유지됩니다.
   *[other] 앱에 적용됩니다. 명령줄은 영어로 유지됩니다.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Claude(AI)가 번역했습니다.
settings-language-correct = 수정 제안
settings-language-pseudo = 의사 언어(테스트용)

settings-extracting = 압축 풀기
settings-extract-overwrite = 파일이 이미 있는 경우
overwrite-ask = 묻기
overwrite-always = 바꾸기
overwrite-newer = 압축 파일의 파일이 더 최신이면 바꾸기
overwrite-rename = 둘 다 유지(새 파일의 이름 바꾸기)
overwrite-never = 기존 파일 유지
settings-links = 링크
settings-links-hint = 끄면 압축 파일의 기호화된 링크와 하드 링크를 건너뜁니다.
settings-links-check = 압축 파일에 포함된 링크 만들기
settings-motw = 다운로드 표시
settings-motw-hint = { $platform ->
    [macos] macOS는 인터넷에서 다운로드한 것으로 표시된 앱을 처음 열기 전에 확인합니다.
   *[other] Windows는 인터넷에서 다운로드한 것으로 표시된 파일을 열기 전에 경고합니다.
}
settings-motw-all = { $platform ->
    [macos] 압축을 푼 파일에 유지(아카이브 유틸리티처럼)
   *[other] 압축을 푼 파일에 유지(파일 탐색기처럼)
}
settings-motw-none = 유지하지 않음
settings-names = 이름 인코딩
settings-names-hint = 압축 파일이 바이트로 저장하는 이름에 사용됩니다: UTF-8 플래그가 없는 zip 및 tar. 탭마다 따로 선택할 수 있습니다.
settings-threads = 스레드
settings-extract-threads-hint = zip 및 xz에 사용됩니다. 0은 코어당 하나, 1은 하나만 사용합니다.

settings-editing = 편집
settings-editing-description = 추가 대화 상자나 beezip add로 압축 파일에 파일을 추가할 때 적용됩니다.
settings-edit-overwrite = 항목이 이미 있는 경우

settings-creating = 만들기
settings-create-threads-hint = 0은 코어당 하나입니다.
settings-recovery = 복구 데이터
settings-recovery-hint = '새 압축 파일'과 명령줄에서 만드는 새 .bhive 압축 파일에 적용됩니다. 복구 기능으로 손상된 부분을 바이트 단위까지 그대로 재구성할 수 있습니다.
settings-codec = 단일 파일 코덱
settings-codec-hint = 코덱을 지정하지 않을 때 beezip compress에서 사용하는 코덱입니다.

settings-levels = 압축 수준
settings-levels-description = { $platform ->
    [windows] 파일 탐색기 메뉴나 명령줄에서처럼 수준을 선택하지 않을 때 BeeZip이 사용하는 압축 수준입니다. 새 압축 파일과 파일 추가도 이 수준에서 시작합니다. 낮을수록 빠르고, 높을수록 파일이 작아집니다. 슬라이더를 움직이기 전까지는 형식마다 자체 기본값을 사용합니다.
   *[other] 명령줄에서처럼 수준을 선택하지 않을 때 BeeZip이 사용하는 압축 수준입니다. 새 압축 파일과 파일 추가도 이 수준에서 시작합니다. 낮을수록 빠르고, 높을수록 파일이 작아집니다. 슬라이더를 움직이기 전까지는 형식마다 자체 기본값을 사용합니다.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = { $what }에 적용됩니다.
settings-levels-and = { $first }, { $second }
settings-levels-files = { $list } 파일
settings-levels-streams = { $name } 스트림
settings-levels-archives = { $list } 압축 파일
settings-levels-default-of = { $name }의 기본값은 { $level }입니다.
level-default = { $level }(기본값)
level-reset = { $name }의 수준을 기본값으로 되돌리기
level-reset-all-title = 기본값으로 되돌리기
level-reset-title = 기본값({ $level })으로 되돌리기

settings-limits = 제한
settings-limits-description = zip 폭탄과 비정상적으로 커지는 압축 파일을 막는 제한입니다. 비워 두면 기본값으로 돌아갑니다.
settings-expansion = 확장 비율
settings-expansion-hint = 압축 파일이 커질 수 있는 최대 비율: 압축을 푼 크기 ÷ 압축 크기.
settings-entries = 항목 수
settings-entries-hint = 압축 파일에 포함될 수 있는 최대 항목 수입니다.
settings-memory = 디코더 메모리
settings-memory-hint = 디코더마다 적용되며, MB 단위입니다.
settings-total = 전체 크기
settings-total-hint = 한 작업에서 압축을 풀 수 있는 최대 크기(바이트)입니다.
settings-unlimited = 무제한

settings-job-windows = 작업 창
settings-job-windows-description = 파일 탐색기 메뉴는 클릭할 때마다 작업 창을 하나씩 엽니다: 여기에 압축 풀기, 압축 파일 테스트, …에 추가.
settings-when-done = 완료되면
settings-close-when-done = 건너뛰거나 이름을 바꾼 항목 없이 성공하면 창 닫기

settings-store = Microsoft Store
settings-store-description = Microsoft Store에서 이 BeeZip을 최신 상태로 유지합니다.
settings-store-local-cache = 이 설정은 Store 패키지 자체 폴더에 있으며, BeeZip을 제거하면 Windows에서 이 폴더를 삭제합니다.
settings-updates = 업데이트
settings-updates-description = BeeZip은 GitHub에서 최신 릴리스를 확인합니다. 업데이트는 클릭할 때만 다운로드되고 설치됩니다.
settings-look-for-updates = 업데이트 확인
settings-updates-check = BeeZip을 시작할 때, 하루에 최대 한 번

settings-mcp = MCP 서버
settings-mcp-description = AI 도우미가 사용하는 beezip mcp에 적용됩니다. beezip mcp의 --root 및 --read-only 플래그가 이 설정보다 우선합니다.
settings-mcp-roots = 쓰기 허용 위치
settings-mcp-roots-hint = 한 줄에 폴더 하나씩 입력합니다. 폴더가 없으면 도우미가 압축 파일을 읽을 수만 있고 아무것도 쓸 수 없습니다.
settings-read-only = 읽기 전용
settings-read-only-check = 쓰지 않는 명령만 제공

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = 파일 탐색기 메뉴
explorer-description = 파일 탐색기의 오른쪽 클릭 메뉴에 있는 BeeZip 항목과 BeeZip 미리 보기 창이며, 현재 Windows 계정에 적용됩니다.
explorer-menu = 메뉴
explorer-checking = 확인하는 중…
explorer-only-windows = 파일 탐색기 메뉴는 Windows에만 있습니다.
explorer-check-failed = 메뉴를 확인할 수 없습니다: { $error }
explorer-installed-top = 설치됨: 최상위 항목
explorer-installed-submenu = 설치됨: "BeeZip" 하위 메뉴
explorer-installed-modern-dev = 설치됨: Windows 11 메뉴(개발 패키지)
explorer-installed-modern = 설치됨: Windows 11 메뉴
explorer-from-store = Microsoft Store 패키지에서 제공
explorer-not-installed = 설치되지 않음
explorer-other-store = Microsoft Store의 BeeZip도 설치되어 있어 파일 탐색기에 BeeZip 메뉴가 두 개 표시됩니다. 둘 중 하나를 제거하세요.
explorer-other-installer = 설치 프로그램으로 설치한 BeeZip이나 휴대용 사본에도 메뉴가 있어 파일 탐색기에 BeeZip 메뉴가 두 개 표시됩니다. 둘 중 하나를 제거하거나, 그 BeeZip의 설정에서 메뉴를 제거하세요.
explorer-install-question = 파일 탐색기의 오른쪽 클릭 메뉴에 BeeZip을 추가하시겠습니까?
explorer-install = 설치
explorer-repair-question = BeeZip의 파일 탐색기 메뉴를 다시 등록하시겠습니까? 작동하지 않는 메뉴가 고쳐집니다.
explorer-repair = 복구
explorer-remove-question = 파일 탐색기의 오른쪽 클릭 메뉴에서 BeeZip을 제거하시겠습니까? 다시 설치할 때를 위해 이 설정은 유지됩니다.
explorer-remove = 제거
explorer-cancel = 취소
explorer-layout = 레이아웃
explorer-layout-modern-hint = Windows 11 자체 메뉴에는 항상 하위 메뉴가 표시됩니다.
explorer-layout-hint = 끄면 각 항목이 메뉴의 최상위에 표시됩니다.
explorer-layout-check = "BeeZip" 하위 메뉴에 항목 표시
explorer-items = 항목
explorer-items-hint = 압축 파일 항목은 압축 파일에만 표시됩니다.
explorer-preview = 미리 보기 창
explorer-preview-store-hint = 파일 탐색기의 미리 보기 창(Alt+P)에 선택한 압축 파일의 내용이 표시됩니다. Microsoft Store 패키지에는 항상 미리 보기가 있으므로, 이 설정을 끄면 미리 보기가 꺼져 있다고 대신 표시됩니다.
explorer-preview-hint = 파일 탐색기의 미리 보기 창(Alt+P)에 선택한 압축 파일의 내용이 표시됩니다. 다른 앱이 그 형식을 여는 경우에도 표시됩니다.
explorer-preview-check = 미리 보기 창에 압축 파일 내용 표시
explorer-preview-skipped = { $count ->
   *[other] { $types } 형식은 다른 앱의 미리 보기를 유지합니다.
}
menu-item-open = BeeZip으로 열기
menu-item-open-folder = 폴더로 열기
menu-item-extract-here = 여기에 압축 풀기
menu-item-extract-folder = "a\"에 압축 풀기
menu-item-extract-to = 압축 풀기…
menu-item-test = 압축 파일 테스트
menu-item-close-folder = 닫기(열린 폴더에서)
menu-item-add-zip = "a.zip"에 추가
menu-item-add-bhive = "a.bhive"에 추가
menu-item-add-7z = "a.7z"에 추가
menu-item-add-tar-zst = "a.tar.zst"에 추가
menu-item-compress-to = 압축하기…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = 이 압축 파일을 암호로 열려면 메모리가 { $need }GB 필요하며, 이는 이 컴퓨터 메모리 { $total }GB의 절반이 넘습니다. 완료될 때까지 다른 프로그램이 느려질 수 있습니다.
memory-question-ask = 이만큼의 메모리를 사용하시겠습니까?
memory-use = 사용
memory-dont = 열지 않음
update-store = Microsoft Store에서 이 BeeZip을 최신 상태로 유지합니다.
update-not-built = 이 BeeZip 빌드는 업데이트를 확인하지 않습니다.
update-off = 설정에서 업데이트 확인이 꺼져 있습니다.
update-portable = 휴대용 BeeZip은 업데이트를 설치하지 않습니다. 배너에서 새 버전을 다운로드하세요.
update-none = 설치할 업데이트가 없습니다. 먼저 업데이트를 확인하세요.
# { $error } is the updater's own message, in English.
update-download-failed = { $version } 버전으로 업데이트를 다운로드할 수 없습니다: { $error }
update-install-failed = { $version } 버전으로 업데이트를 설치할 수 없습니다: { $error }

## Sizes, speeds and times (docs/M19.md §3.4). { $n } is already written your language's way.
## Use the unit symbols your language's Windows uses in Explorer (French: o, Ko, Mo).

size-b = { $n }바이트
size-kib = { $n }KB
size-mib = { $n }MB
size-gib = { $n }GB
size-tib = { $n }TB
size-pib = { $n }PB
# A speed: "36.4 MiB/s".
rate = { $size }/s
# How long a job has left, roughly.
duration-seconds = { $s }초
duration-minutes = { $m }분
duration-hours = { $h }시간 { $m }분

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = 테마: { $theme }
# Beside the theme in use now.
palette-current = 현재

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = 자동: UTF-8, 아니면 Windows 코드 페이지
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, 미국(437)
encoding-cp850 = DOS, 서유럽(850)
encoding-cp852 = DOS, 중앙 유럽(852)
encoding-cp866 = DOS, 키릴 자모(866)
encoding-cp932 = 일본어, Shift-JIS(932)
encoding-euc-jp = 일본어, EUC-JP
encoding-cp936 = 중국어 간체, GBK(936)
encoding-gb18030 = 중국어 간체, GB18030
encoding-cp950 = 중국어 번체, Big5(950)
encoding-cp949 = 한국어(949)
encoding-cp874 = 태국어(874)
encoding-cp1250 = Windows, 중앙 유럽(1250)
encoding-cp1251 = Windows, 키릴 자모(1251)
encoding-cp1252 = Windows, 서유럽(1252)
encoding-cp1253 = Windows, 그리스어(1253)
encoding-cp1254 = Windows, 터키어(1254)
encoding-cp1255 = Windows, 히브리어(1255)
encoding-cp1256 = Windows, 아랍어(1256)
encoding-cp1257 = Windows, 발트어(1257)
encoding-cp1258 = Windows, 베트남어(1258)
encoding-koi8-r = 키릴 자모, KOI8-R
encoding-koi8-u = 키릴 자모, KOI8-U
encoding-iso-8859-1 = 라틴 1(ISO 8859-1)
encoding-iso-8859-2 = 라틴 2(ISO 8859-2)
encoding-iso-8859-5 = 키릴 자모(ISO 8859-5)
encoding-iso-8859-7 = 그리스어(ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = { $name }을(를) 읽을 수 없습니다: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = 작업 { $count }개가 실행 중입니다. 취소하고 종료하시겠습니까?
close-guard-close-question = 작업 { $count }개가 실행 중입니다. 취소하고 닫으시겠습니까?
close-guard-quit = 취소 후 종료
close-guard-close = 취소 후 닫기
close-guard-keep-working = 계속 작업

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = { $name } 읽는 중
job-adding = { $name } 추가 중
job-deleting = { $name } 삭제 중
job-exporting = { $name } 내보내는 중
job-making = { $name } 만드는 중

## Buttons many dialogs share.

dialog-done = 완료
dialog-cancel = 취소
dialog-close = 닫기
dialog-browse = 찾아보기…
dialog-dismiss = 해제

## A tab's name encoding.

encoding-as-settings = 설정에 따름
encoding-hint = 압축 파일이 바이트로 저장하는 이름에 사용됩니다: UTF-8 플래그가 없는 zip 및 tar. 이름이 깨져 보이면 다른 인코딩을 선택하세요.
encoding-title = { $name }의 이름 인코딩
encoding-read-as = 이름을 읽을 인코딩

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = 사용 안 함
recovery-amount-suggested = { $amount }(권장)
# { $run } is a size: "31.2 MiB".
recovery-mends = 손상 최대 { $places }곳 또는 연속 { $run }까지 복구 가능
recovery-mends-each-part = { $parts }개 부분 각각에서 손상 최대 { $places }곳 또는 연속 { $run }까지 복구 가능
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = 마지막 편집은 보호 범위에 포함되지 않습니다: 복구 데이터를 지원하지 않는 BeeZip이 { $size } 분량을 썼습니다.
recovery-no-damage = 복구 데이터의 보호 범위에 손상이 없습니다.
recovery-damaged-own = 복구 데이터 자체의 { $count }곳이 손상되었습니다
recovery-damaged = { $count }곳({ $size })이 손상되었습니다
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }. 복구 데이터로 복구할 수 있습니다.
recovery-damage-too-much = { $where }. 복구 데이터로 복구할 수 있는 범위(최대 { $places }곳 또는 연속 { $run })를 넘습니다.

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = 복구 데이터 자체의 블록 { $count }개
repair-places = 손상 { $count }곳({ $size })
repair-places-and-own = { $places } 및 { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = { $name } 파일을 제자리에서 복구했습니다. 재구성: { $rebuilt }
repair-mended-into = { $name } 파일을 { $out } 파일로 복구했습니다. 재구성: { $rebuilt }
repair-couldnt-mend = { $name } 파일을 복구할 수 없었습니다
repair-unmendable-parts = 복구 데이터로 복구할 수 있는 것보다 손상이 많은 부분 { $count }개는 그대로 두었습니다
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = { $name } 파일을 버전 { $version } 상태로 되돌렸습니다; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = { $name } 파일을 버전 { $version } 상태로 되돌렸습니다; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = { $name } 파일은 복구할 필요가 없었습니다: 복구 데이터에서 손상을 찾지 못했습니다
repair-not-needed = { $name } 파일은 복구할 필요가 없었습니다

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = 암호
slot-recovery-key = 복구 키
slot-public-key = 공개 키
slot-post-quantum-key = 양자 내성 공개 키
slot-rsa-certificate = RSA 인증서
slot-ec-p256 = EC 인증서 또는 내 PC(P-256)
slot-ec-p384 = EC 인증서(P-384)
slot-security-key = 보안 키 또는 Windows Hello
way-windows-hello = Windows Hello
way-this-pc = 내 PC
way-security-key = 보안 키
way-ec-p256 = EC 인증서(P-256)

recipient-empty = 공개 키를 붙여 넣거나 연락처 이름을 입력하세요.
recipient-private-key = 개인 키입니다. 개인 키가 있으면 누구나 그 키로 열리는 것을 열 수 있습니다. 대신 공개 키(age1…)를 붙여 넣으세요.
recipient-signing-key = 서명 키(bzsig1…)입니다. 서명 키는 서명을 확인하는 데 쓰이며, 압축 파일을 이 키로 암호화할 수 없습니다.
recipient-unknown = 공개 키(age1… 또는 age1pq1…)나 연락처 이름이 아닙니다.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name }(내 키)

protection-only-here-this-pc = 내 PC로는 이 컴퓨터에서만 열 수 있습니다. 다른 곳에서도 열 수 있도록 암호, 복구 키, 보안 키 또는 다른 사람의 키도 추가하세요.
protection-only-here-hello = Windows Hello로는 이 컴퓨터에서만 열 수 있습니다. 다른 곳에서도 열 수 있도록 암호, 복구 키, 보안 키 또는 다른 사람의 키도 추가하세요.
protection-only-here-both = 내 PC와 Windows Hello로는 이 컴퓨터에서만 열 수 있습니다. 다른 곳에서도 열 수 있도록 암호, 복구 키, 보안 키 또는 다른 사람의 키도 추가하세요.
protection-others-could-forge = 이 압축 파일을 열 수 있는 사람은 누구나 내 암호로 열리는 압축 파일을 만들 수도 있습니다.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = 양자 컴퓨터에 대한 내성 있음: 모든 잠금 해제 방법이 양자 내성 방식입니다.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
   *[other] 양자 컴퓨터에 대한 내성 없음: { $names }에서 기존 방식의 키를 사용합니다.
}

recovery-key-length = 복구 키는 48자리입니다. 입력한 키는 { $count }자리입니다.
# { $digits } is the group as typed: "123456".
recovery-key-typo = { $group }번째 그룹({ $digits })에 오타가 있습니다.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = 약 { $bits }비트: 매우 약함, 금방 추측됩니다.
strength-weak = 약 { $bits }비트: 약함. 무작위 단어 4개 이상이 더 안전합니다.
strength-good = 약 { $bits }비트: 양호.
strength-strong = 약 { $bits }비트: 강함.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Windows Projected File System 확인 중
folders-turning-on-projfs = Windows Projected File System 켜는 중
folders-extracting-into = { $name }의 압축을 폴더에 푸는 중
folders-opening-as = { $name } 폴더로 여는 중
folders-opening = { $name } 여는 중
folders-closing = { $name } 닫는 중
folders-pick-title = 폴더로 열기
folders-left-out-links = 링크 { $count }개
folders-left-out-names = Windows에서 사용할 수 없는 이름 { $count }개
folders-left-out-unsafe = 안전하지 않은 경로 { $count }개
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
   *[other] { $list }는 표시되지 않습니다
}
folders-open-already = 이미 { $path }에 열려 있었습니다
folders-opened-copy = { $path }에 압축을 푼 사본이며, 닫으면 제거됩니다
folders-opened-in = { $path }에 열었습니다
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = { $name }: 사본으로 열림
folders-open-as-folder = { $name }: 폴더로 열림
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $whose ->
    [added] 추가한 파일 { $count }개
    [changed] 변경한 파일 { $count }개
   *[both] 추가하거나 변경한 파일 { $count }개
}
# { $subject } is the phrase above.
folders-added-put = { $subject }를 { $archive }에 넣었습니다
folders-added-moved = { $subject }를 { $folder } 폴더로 옮겼습니다
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = { $subject }를 { $archive }에 넣지 못하고 { $folder } 폴더로 옮겼습니다: { $why }
folders-added-deleted = { $subject }를 삭제했습니다
folders-closed = { $name } 폴더를 닫았습니다
# { $line } is what became of the files, from the phrases above.
folders-closed-line = { $name } 폴더를 닫았습니다. { $line }
folders-closed-unchanged = { $name } 폴더를 닫았지만 압축 파일은 변경되지 않았습니다
folders-added-question = { $whose ->
    [added] 이 폴더에 추가한 파일이 { $count }개 있습니다. 닫으면 폴더가 제거됩니다.
    [changed] 이 폴더에 변경한 파일이 { $count }개 있습니다. 닫으면 폴더가 제거됩니다.
   *[both] 이 폴더에 추가하거나 변경한 파일이 { $count }개 있습니다. 닫으면 폴더가 제거됩니다.
}
folders-item-changed = { $name }(변경됨)
folders-item-gone = { $name }(삭제됨)
folders-close-title = 폴더 닫기
folders-none-open = 폴더로 열린 압축 파일이 없습니다.
# { $where } is a folder, or a list of them.
folders-cleaned-named = { $name } 폴더는 BeeZip 또는 Windows가 마지막으로 중지될 때 열려 있었으며, 이제 닫혔습니다. 추가하거나 변경한 파일은 { $where }에 있습니다.
folders-cleaned-several = BeeZip 또는 Windows가 마지막으로 중지될 때 열려 있던 폴더 { $count }개가 이제 닫혔습니다. 추가하거나 변경한 파일은 { $where }에 있습니다.
folders-cleaned-one = BeeZip 또는 Windows가 마지막으로 중지될 때 열려 있던 폴더 하나가 이제 닫혔습니다. 추가하거나 변경한 파일은 { $where }에 있습니다.
folders-kept-title = 추가하거나 변경한 파일을 보관했습니다

job-extracting = { $name } 압축 푸는 중
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = { $name }에서 { $what } 압축 푸는 중
job-extracting-items-from = { $name }에서 항목 { $count }개 압축 푸는 중
job-measuring = { $name } 크기 측정 중

## Dragging files out of an archive into Explorer.

drag-failed = 끌어서 꺼내기
drag-changed-since-signed = 서명 후 변경되었으므로 파일을 끌어서 꺼낼 수 없습니다. 그래도 필요하면 여기에서 압축을 푸세요.
drag-too-big = 크기가 { $size }이며, 끌어서 꺼낼 수 있는 { $cap }보다 큽니다. 모두 압축을 풀 때까지 파일 탐색기가 응답하지 않게 됩니다. 대신 여기에서 압축을 푸세요.

## Unlocking an encrypted archive.

unlock-kept = BeeZip은 탭을 닫을 때까지 이 압축 파일의 잠금 해제 상태를 유지하며, 입력한 내용은 저장하지 않습니다.

job-opening = { $name } 여는 중
# { $what } is a file in the archive { $name }.
job-updating-in = { $name }에서 { $what } 업데이트 중

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = BeeZip 서명 키(ML-DSA-65 및 Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = BeeZip이 모르는 알고리즘
# Whom a signature is from, inside the lines below.
signer-you = { $name }(나)
signer-expired = { $name }(인증서 만료됨)
signer-revoked = { $name }(인증서 해지됨)
signer-unknown = 알 수 없는 서명자
signer-own-key = { $name }(내 서명 키)
signer-certificate = { $subject }(인증서)
signatures-changed = 서명 후 변경됨
signatures-unchecked = { $count ->
   *[other] 서명되어 있지만 서명을 확인할 수 없음
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = 서명자: { $signers }
signatures-signed-by-unchecked = 서명자: { $signers }. 나머지 서명 { $count }개는 확인할 수 없음
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = 서명 { $count }개도 제거됩니다. 그 후 BeeZip에서 내 키({ $keys })로 다시 서명하도록 제안합니다.
signatures-dropped = 서명 { $count }개도 제거됩니다. 서명자만 다시 서명할 수 있습니다.

keys-reading = 키 읽는 중
certificates-reading = 인증서 읽는 중
certificate-expired-warning = 인증서가 만료되었지만 압축 파일을 여는 데는 지장이 없습니다
certificate-untrusted-warning = 시스템이 이 인증서를 신뢰하지 않지만 압축 파일을 여는 데는 지장이 없습니다

## Changing an archive.

edit-earlier-version = 이전 버전은 읽기 전용입니다.
edit-reading = 압축 파일 읽는 중…
delete-question-one = { $archive }에서 { $name } 항목을 삭제하시겠습니까?
delete-question = { $archive }에서 항목 { $count }개를 삭제하시겠습니까?
rename-empty = 이름은 비워 둘 수 없습니다.
rename-separator = 이름에 / 또는 \ 문자를 사용할 수 없습니다.
rename-dots = 이름으로 사용할 수 없습니다: { $name }

## The Open dialog's file types.

filter-archives = 압축 파일
filter-all-files = 모든 파일

## The main window.

app-not-archive = { $name } 파일은 압축 파일이 아닙니다
app-not-archive-pack = BeeZip으로 새 압축 파일에 압축할 수 있습니다. 창에 끌어다 놓으세요.
app-open-title = 압축 파일 열기
app-opening = 여는 중
app-update-title = 폴더에서 업데이트
app-recovery-data-title = 복구 데이터 추가
app-recovery-data-not-now = 지금은 { $name }에 복구 데이터를 추가할 수 없습니다.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = 복구 데이터는 .bhive에만 있습니다. { $name }의 형식은 { $format }입니다.
app-still-reading = 아직 { $name } 읽는 중입니다.
app-protection-title = 열 수 있는 사람
app-protection-earlier = { $name }: 이전 버전입니다. 압축 파일을 열 수 있는 사람은 그 압축 파일 자체의 탭에서 변경하세요.
app-protection-not-encrypted = { $name }: 암호화된 .bhive가 아니므로 변경할 잠금 해제 방법이 없습니다.
app-sign-title = 서명
app-sign-not-now = 지금은 { $name }에 서명할 수 없습니다.
app-sign-only-bhive = .bhive만 서명할 수 있습니다. { $name }의 형식은 { $format }입니다.
app-drop-cant-edit = { $name }: 편집할 수 없습니다. 놓으면 파일을 새 압축 파일로 압축합니다
app-drop-add = 놓으면 { $name }에 추가합니다
app-drop-open = 압축 파일을 놓으면 열고, 파일을 놓으면 압축합니다

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = 압축 파일 열기…
palette-open-as-folder = 압축 파일을 폴더로 열기…
palette-new = 새 압축 파일…
palette-extract = { $name } 압축 풀기…
palette-test = { $name } 테스트
palette-open-folder = { $name } 폴더로 열기
palette-add-files = { $name }에 파일 추가…
palette-add-folder = { $name }에 폴더 추가…
palette-update = 폴더에서 { $name } 업데이트…
palette-rename = { $name }에서 이름 바꾸기
palette-delete = { $name }에서 선택 항목 삭제
palette-convert = { $name } 변환…
palette-info = { $name } 정보
palette-encoding = { $name }의 이름 인코딩…
palette-protection = { $name }: 열 수 있는 사람…
palette-sign = { $name } 서명…
palette-recovery-data = { $name }에 복구 데이터 추가…
palette-repair = { $name } 복구…
palette-close = { $name } 닫기
palette-bench = 코덱 벤치마크…
palette-settings = 설정…
palette-about = BeeZip 정보

job-testing = { $name } 테스트 중

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = { $name }에 파일 추가
browser-pick-folder-title = { $name }에 폴더 추가
browser-test-damaged = { $name } 파일이 손상되었습니다
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } 모든 항목은 여전히 읽을 수 있습니다.
browser-test-ok = { $name } 파일에 문제가 없습니다
browser-test-checked = 항목 { $count }개({ $size })를 확인했습니다.
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = 경로
browser-up = 상위 폴더로
browser-up-title = 상위 폴더로(Backspace)
browser-listing-cancelled = 목록 표시가 취소되었습니다.
browser-couldnt-open = { $name } 파일을 열 수 없습니다
browser-list-again = 목록 다시 표시
browser-open-left = 남은 부분 열기
browser-open-left-hint = 이 압축 파일의 끝부분이 없습니다. BeeZip은 남아 있는 부분의 파일을 나열하고 압축을 풀 수 있습니다.
browser-opening = { $name } 여는 중…
browser-extract-title = 압축 풀기(Ctrl+E)
browser-extract-selected = 항목 { $count }개 압축 풀기
browser-extract-all = 모두 압축 풀기
browser-test-title = 압축 파일의 무결성 테스트
browser-test = 테스트
browser-open-folder = 폴더로 열기
browser-open-folder-title = 폴더로 열기: 파일 탐색기에 압축 파일의 파일이 표시되며, 모든 프로그램에서 열 수 있습니다
browser-info = 압축 파일 정보
browser-add-files = 파일 추가…
browser-add-folder = 폴더 추가…
browser-update = 폴더에서 업데이트…
browser-rename = 이름 바꾸기
browser-rename-title = 이름 바꾸기(F2)
browser-delete = 삭제
browser-delete-title = 삭제(Del)
browser-convert = 변환…
browser-convert-title = 다른 형식으로 변환…
browser-sign = 서명…
browser-sign-title = 서명 또는 서명 제거…
browser-resize-tree = 폴더 트리 크기 조정
browser-resize-preview = 미리 보기 크기 조정
browser-items = { $count }개 항목
browser-selected = { $count }개 선택됨
browser-version-of = 버전 { $version }/{ $versions }, 읽기 전용
browser-version = 버전 { $version }, 읽기 전용
browser-cut-short = 마지막 편집이 중간에 중단되었습니다
browser-missing-volumes = 일부 볼륨이 없습니다
browser-short-volumes = 일부 볼륨이 잘려 있습니다
browser-incomplete = 불완전함: 남은 부분을 표시합니다
# { $reason } is BeeZip's reason, in English.
browser-not-editable = 편집할 수 없음: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size }(압축 시 { $packed }){ $encrypted ->
    [yes] , 암호화됨
   *[no] { "" }
}{ $solid ->
    [yes] , 솔리드
   *[no] { "" }
}

job-listing = { $name } 목록 가져오는 중
job-compacting = { $name } 정리 중
job-repairing = { $name } 복구 중
job-reading-versions = { $name }의 버전 읽는 중

## An archive's info.

info-reading = 읽는 중…
info-format = 형식
info-version = 버전
# After the version: "3 of 5, read-only".
info-read-only = , 읽기 전용
info-levels = 수준
info-entries = 항목
info-entries-value = { $entries }: 파일 { $files }개, 폴더 { $dirs }개, 링크 { $links }개
info-size = 크기
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size }, 압축 시 { $packed }({ $ratio })
info-methods = 방식
info-encryption = 암호화
# { $names } is yes when the names are encrypted too.
info-encryption-none = 없음
info-encryption-some = 일부 항목{ $names ->
    [yes] , 이름 포함
   *[no] { "" }
}
info-encryption-all = 모든 항목{ $names ->
    [yes] , 이름 포함
   *[no] { "" }
}
info-solid = 솔리드
info-solid-blocks = { $solid ->
    [yes] 예
   *[no] 아니요
}(블록 { $count }개)
info-yes = 예
info-no = 아니요
info-sfx = 자동 압축 풀림
info-volumes = 볼륨
info-missing-volumes = 없는 볼륨
info-missing-volumes-hint = 이 볼륨에 바이트가 하나라도 들어 있는 파일은 압축을 풀 수 없습니다. 나머지는 풀 수 있습니다.
info-short-volumes = 잘린 볼륨
info-short-volumes-hint = 이 볼륨의 끝 뒤에 바이트가 하나라도 있는 파일은 압축을 풀 수 없습니다. 나머지는 풀 수 있습니다.
info-locked = 잠김
info-locked-value = 예, 변경할 수 없음
info-recovery-record = 복구 레코드
info-comment = 주석
info-note = 참고

## A .bhive's versions, in its info.

versions-of = { $version }/{ $versions }
versions-repair-question = { $name } 파일을 복구하시겠습니까?
versions-repair-body = 이 파일의 편집이 중간에 중단되었습니다. BeeZip은 이 파일을 마지막으로 완료된 버전인 버전 { $version } 상태, 즉 그 편집 전 상태로 되돌립니다. 그 편집에서 쓴 내용은 손실됩니다.
versions-repair-body-size = 이 파일의 편집이 중간에 중단되었습니다. BeeZip은 이 파일을 마지막으로 완료된 버전인 버전 { $version } 상태, 즉 그 편집 전 상태로 되돌립니다. 그 편집에서 쓴 내용({ $size })은 손실됩니다.
versions-repair = 복구
versions-repair-button = 복구…
versions-cut-short = { $name }의 편집이 중간에 중단되었습니다.
versions-cut-short-shown = BeeZip에 표시된 것은 마지막으로 완료된 버전인 버전 { $version }입니다. 그 편집이 뒤에 남긴 { $size } 분량은 잘라 낼 수 있습니다.
versions-cut-short-shown-earlier = BeeZip에 표시된 것은 마지막으로 완료된 버전인 버전 { $version }입니다. 그 편집이 뒤에 남긴 { $size } 분량은 잘라 낼 수 있습니다. 복구하려면 압축 파일 자체의 탭을 여세요.
versions-title = 버전
versions-description = 편집할 때마다 파일에 내용이 덧붙고 이전 버전이 유지되며, 압축 파일을 정리하기 전까지 이전 버전을 읽기 전용으로 열 수 있습니다.
versions-written = 기록 시간
versions-signed = 서명
versions-open = 열기
versions-current = (현재)
versions-not-recorded = 기록되지 않음
versions-shown-here = 여기에 표시됨
versions-open-current = 현재 버전 열기
versions-open-version = 버전 { $version } 열기
versions-open-version-title = 버전 { $version } 열기(탭에서 읽기 전용으로)
versions-earlier-use = 이전 버전이 사용하는 공간
versions-compact = 정리…
compact-title = { $name } 파일을 정리하시겠습니까?
compact-description = BeeZip은 이전 버전에서만 사용하는 데이터를 빼고 파일을 다시 씁니다. 유지하지 않는 버전은 이후에 열 수 없습니다.
compact-description-size = BeeZip은 이전 버전에서만 사용하는 데이터를 빼고 파일을 다시 씁니다(아무 버전도 유지하지 않으면 { $size }). 유지하지 않는 버전은 이후에 열 수 없습니다.
compact = 정리
compact-keep = 유지할 이전 버전
compact-keep-none = 현재 버전만 유지됩니다.
compact-keep-some = 현재 버전과 그 이전 버전 { $count }개가 유지됩니다.
compact-recovery-own = 기존 복구 데이터 유지: { $amount }
compact-recovery-none = 없음(현재와 같음)
compact-recovery-off = 사용 안 함: 빼기
compact-recovery-off-hint = 정리된 압축 파일에는 복구 데이터가 없습니다.
compact-recovery-own-hint = 정리된 압축 파일 전체에 대해 기존과 같은 양으로 블록 하나를 만듭니다.

## The tab strip.

tabs-label = 열린 압축 파일
tabs-open = 열기
tabs-open-title = 압축 파일 열기(Ctrl+O)
tabs-new = 새 압축 파일
tabs-new-title = 새 압축 파일(Ctrl+N)
tabs-commands = 명령
tabs-commands-title = 모든 명령(Ctrl+K)

## The entry list's columns.

column-name = 이름
column-size = 크기
column-packed = 압축 크기
column-modified = 수정한 날짜
column-method = 방식
column-crc = CRC
column-encrypted = 암호화
column-name-sort = 이름 기준 정렬
column-size-sort = 크기 기준 정렬
column-packed-sort = 압축 크기 기준 정렬
column-modified-sort = 수정한 날짜 기준 정렬
column-method-sort = 방식 기준 정렬
column-crc-sort = CRC 기준 정렬
column-encrypted-sort = 암호화 기준 정렬
# { $share } is a percentage: "36%".
entries-packed-share = 원래 크기의 { $share }
entries-loading = 불러오는 중

## The folder tree.

tree-label = 폴더
tree-open = { $name } 펼치기
tree-close = { $name } 접기
tree-failed = 이 폴더의 목록을 표시할 수 없습니다.

job-planning = { $name } 작업 계획 중
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = 설정에 따름: { $value }

## The extract dialog.

extract-title = { $name } 압축 풀기
extract = 압축 풀기
extract-to-title = 압축을 풀 위치
extract-show-plan = 계획 보기
extract-changed-since-signed = { $name } 파일이 서명 후 변경되었습니다. 압축을 푸는 내용이 서명자가 만든 것과 다를 수 있습니다.
extract-anyway = 그래도 압축 풀기
extract-destination = 대상
extract-smart = 둘 이상의 항목이 있으면 압축 파일 이름으로 된 폴더에 풀기
extract-all-entries = 모든 항목
extract-selected-none = 선택한 항목(선택된 항목 없음)
extract-selected = 선택한 항목({ $count }개)
extract-existing = 기존 파일
extract-overwrite-ask = 매번 묻기
extract-overwrite-always = 바꾸기
extract-overwrite-newer = 압축 파일의 파일이 더 최신이면 바꾸기
extract-overwrite-rename = 둘 다 유지(새 파일의 이름 바꾸기)
extract-overwrite-never = 건너뛰기
extract-password-hint = 암호화된 항목에만 사용됩니다.
extract-strip = 상위 폴더 제거
extract-strip-hint = 모든 경로에서 앞쪽 폴더를 이 개수만큼 제거합니다.
extract-links = 대상 안에 머무는 기호화된 링크 만들기
extract-plan-empty = 압축을 풀 항목이 없습니다.
extract-plan = 항목 { $count }개를 쓸 예정입니다:
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path }(건너뜀: { $why })

job-converting = { $name } → { $output } 변환 중
job-creating = { $name } 만드는 중

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = 없음
level-name-fast = 빠름
level-name-balanced = 균형
level-name-high = 높음
level-name-max = 최대
level-note-none = 압축 안 함
level-note-fast = zstd 3: 가장 빠름
level-note-balanced = zstd 6: 빠르고 작음
level-note-high = LZMA2: 더 작음, 훨씬 느림
level-note-max = LZMA2: 가장 작음, 가장 느림
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min }: 가장 빠름, { $max }: 가장 작음
# { $value } is a level, or a level's name.
create-default = 기본값 { $value }.
create-default-configured = 기본값 { $value }(설정에서 지정).
create-recovery-hint = 복구 기능으로 압축 파일의 손상된 부분을 바이트 단위까지 그대로 재구성할 수 있습니다.
create-recovery-hint-off = 복구 기능으로 압축 파일의 손상된 부분을 바이트 단위까지 그대로 재구성할 수 있습니다. 기본값은 사용 안 함입니다.
create-recovery-hint-configured = 복구 기능으로 압축 파일의 손상된 부분을 바이트 단위까지 그대로 재구성할 수 있습니다. 기본값 { $amount }(설정에서 지정).
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (버전 { $version })
convert-keep-ways = 열 수 있는 사람 유지
convert-keep-ways-count = 열 수 있는 사람 유지: 잠금 해제 방법 { $count }개
create-no-inputs = 압축할 파일이나 폴더를 추가하세요.
create-no-output = 저장할 위치를 선택하세요.
convert-drops-encryption-password = { $name } 파일은 암호화되어 있습니다. 새 압축 파일에 암호를 지정하거나, 항목을 암호 없이 쓰세요.
convert-drops-encryption-way = { $name } 파일은 암호화되어 있습니다. 새 압축 파일에 잠금 해제 방법을 지정하거나, 항목을 암호화하지 않고 쓰세요.
convert-drops-encryption-format = { $name } 파일은 암호화되어 있지만 { $format } 형식은 암호화할 수 없습니다. 항목을 암호 없이 쓰거나 다른 형식을 선택하세요.
create-weaker-zip = Zip 암호화는 이름, 크기, 날짜를 읽을 수 있는 상태로 두며, 암호를 빠르게 추측해 볼 수 있습니다. .bhive는 모든 것을 숨기고 추측할 때마다 시간이 오래 걸리게 합니다.
create-weaker-7z = 7z 암호화는 바이트가 바뀌어도 알아차리지 못하며, 암호를 더 빠르게 추측해 볼 수 있습니다. .bhive는 모든 것을 숨기고 추측할 때마다 시간이 오래 걸리게 합니다.
create-use-bhive = .bhive 사용
inputs-add-files-title = 파일 추가
inputs-add-folders-title = 폴더 추가
inputs-label = 파일 및 폴더
inputs-list = 입력 항목
inputs-empty = 파일이나 폴더를 추가하거나 여기에 놓으세요.
inputs-remove = { $name } 제거
convert-title = { $name } 변환
convert = 변환
create = 만들기
create-instead = 대신 파일이 새 압축 파일에 들어갑니다.
convert-source = 원본
create-save-as = 저장 위치
create-level = 수준
create-solid = 파일을 함께 압축: 더 작지만 파일 하나를 읽을 때 더 느림
create-threads-hint = 비워 두면 구성 파일의 설정을 사용합니다. 0은 코어당 하나입니다.
create-password-hint = 암호화하지 않으려면 비워 두세요.
create-zipcrypto = ZipCrypto(약함, 오래된 도구용)
create-encrypt-names = 파일 이름도 암호화
convert-who-can-open = 열 수 있는 사람
convert-keeps-ways-hint = 새 압축 파일은 { $name } 파일과 같은 방법으로 열립니다. 나중에 '열 수 있는 사람'에서 변경할 수 있습니다.
convert-new-ways = 아래에서 선택한 새 잠금 해제 방법
convert-decrypt = { $name }의 암호화된 항목을 암호 없이 쓰기
convert-or-password = 또는 위에서 새 압축 파일에 암호를 지정하세요.
convert-or-way = 또는 위에서 새 압축 파일에 잠금 해제 방법을 지정하세요.
convert-cant-encrypt = { $format } 형식은 암호화할 수 없습니다.
create-volumes = 볼륨으로 분할
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = 100m, 4g, 700MB 같은 크기입니다. 비워 두면 파일 하나로 만듭니다.
create-volumes-none = 없음
create-exclude = 제외
create-exclude-hint = 한 줄에 패턴 하나씩 입력합니다(예: *.tmp, node_modules).

job-adding-to = { $name }에 추가 중
job-checking = { $name } 확인 중
job-updating = { $name } 업데이트 중

## Adding files to an archive.

edit-overwrite-ask = 매번 묻기
edit-overwrite-always = 압축 파일의 항목 바꾸기
edit-overwrite-newer = 파일이 더 최신이면 바꾸기
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = 둘 다 유지(새 파일을 “name (1)” 형식의 이름으로 추가)
edit-overwrite-never = 파일 건너뛰기
add-no-inputs = 넣을 파일이나 폴더를 추가하세요.
add-password-names = 압축 파일의 암호를 입력하세요. 이름이 암호화되어 있습니다.
add-password-new = 새 파일의 암호를 입력하거나, 새 파일을 암호화하지 마세요.
add-names-encrypted-hint = 압축 파일의 이름이 암호화되어 있으므로 새 파일에도 같은 암호가 사용됩니다.
add-unencrypted-hint = 새 파일은 암호화된 파일과 함께 암호화되지 않은 상태로 들어갑니다.
add-encrypt = 새 파일 암호화
add-title = { $name }에 추가
add = 추가
add-into = 대상 폴더
add-into-hint = 압축 파일 안의 폴더입니다. 비워 두면 최상위에 추가합니다. 폴더가 없으면 만들어집니다.
add-into-top = 압축 파일의 최상위
add-already-there = 이미 있는 경우
add-already-there-hint = 압축 파일에 파일 경로와 같은 항목이 있는 경우입니다.
add-method-hint = 새 파일에 적용됩니다.
add-level-whole = 압축 파일 전체가 이 수준으로 다시 압축됩니다.
add-level-own = 압축 파일 자체의 수준({ $level })입니다.
add-protection = 보호
add-protection-hint = 새 파일은 나머지 파일처럼 암호화되며, 같은 잠금 해제 방법으로 열립니다. 열 수 있는 사람을 변경하려면 '열 수 있는 사람'을 사용하세요.
add-drops-signatures = 추가하면 내용이 바뀌므로 서명 { $count }개가 제거됩니다. 여기에서 다시 서명하세요.
add-sign-hint = 파일을 추가한 후 압축 파일에 서명합니다.

## Updating an archive from a folder.

update-title = 폴더에서 { $name } 업데이트
update-no-folder = 업데이트에 사용할 폴더를 선택하세요.
update-nothing = 업데이트할 내용이 없습니다. 압축 파일이 폴더와 일치합니다.
update-new = 새 파일
update-changed = 변경됨
update-unchanged = 변경 안 됨
update-gone = 삭제됨
update-description = 새 파일은 추가되고 변경된 파일은 바뀝니다. 압축 파일의 나머지 부분은 그대로 둡니다.
update = 업데이트
update-folder = 폴더
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = 이 폴더의 파일은 '폴더 추가'로 저장할 때처럼 압축 파일의 { $path }/ 아래에 있습니다.
update-folder-placeholder = 디스크의 폴더
update-into-hint = 폴더가 추가된 압축 파일 안의 폴더입니다. 비워 두면 최상위입니다.
update-changes = 변경 내용
update-remove = 폴더에서 삭제된 파일 빼기
update-content = 내용 비교(더 느림)
update-content-hint = 바이트가 다른 파일을 변경된 것으로 봅니다.
update-time-hint = 크기나 수정한 날짜가 다른 파일을 변경된 것으로 봅니다.
update-protection-hint = 새 파일은 나머지 파일처럼 암호화되며, 같은 잠금 해제 방법으로 열립니다.
update-drops-signatures = 업데이트하면 내용이 바뀌므로 서명 { $count }개가 제거됩니다. 여기에서 다시 서명하세요.
update-sign-hint = 업데이트한 후 압축 파일에 서명합니다.
update-plan = 변경될 내용
update-checking = { $name } 확인 중…
update-more = 그 밖의 변경 { $count }개

job-deleting-from = { $name }에서 삭제 중
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = { $name }에서 { $what } 이름 바꾸는 중

sign-again-deleting = 삭제하여 서명이 제거되었습니다. 다시 서명하시겠습니까?
sign-again-renaming = 이름을 바꿔 서명이 제거되었습니다. 다시 서명하시겠습니까?
delete-cant-undo = 이 작업은 실행 취소할 수 없습니다.
rename-question = 이름을 바꾸시겠습니까? { $from } → { $to }
rename-new-name = { $name }의 새 이름

## A file opened from an archive and changed in its app.

changed-title = { $name } 파일이 변경되었습니다
changed-question = { $name }에 있는 파일을 업데이트하시겠습니까?

## A program opened from an archive.

run-title = { $archive }에서 { $name } 프로그램을 실행하시겠습니까?
run-description = 압축 파일에 든 프로그램은 컴퓨터에 해를 끼칠 수 있습니다. 다운로드한 파일처럼 Windows에서 먼저 확인합니다.
run = 실행

folders-list = 열린 폴더
folders-heading = 폴더로 열린 압축 파일
folders-copy-of = { $archive }의 사본
folders-open-name = { $name } 열기
folders-open-in-explorer = 파일 탐색기에서 { $path } 열기
folders-open = 열기
folders-close-name = { $name } 닫기
folders-close-hint = 닫기: 폴더가 사라집니다
folders-closing-busy = 닫는 중…
folders-offer-title = { $name } 폴더로 열기
folders-offer-description = Windows는 선택적 기능인 Projected File System을 사용하여 압축 파일을 폴더로 표시할 수 있습니다. 이 기능을 켜시겠습니까? (Windows에서 권한을 요청합니다.)
folders-extract-instead = 대신 압축 풀기
folders-turn-on = 켜기
folders-offer-note = '대신 압축 풀기'는 압축 파일의 사본을 폴더에 넣습니다. 사본은 디스크 공간을 차지하며, 닫으면 제거됩니다.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = 먼저 Windows를 다시 시작해야 합니다
folders-no-projfs-restart = Projected File System이 켜졌으며, Windows를 다시 시작하면 압축 파일을 폴더로 표시합니다. 대신 BeeZip에서 { $name }의 사본을 폴더에 압축 풀 수 있습니다.
folders-no-projfs-declined-title = Projected File System이 켜지지 않았습니다
folders-no-projfs-declined = Windows에서 이 기능을 켤 권한을 얻지 못했습니다. 대신 BeeZip에서 { $name }의 사본을 폴더에 압축 풀 수 있습니다.
folders-no-projfs-unsupported-title = 이 Windows에서는 압축 파일을 폴더로 표시할 수 없습니다
folders-no-projfs-unsupported = 여기에서는 Projected File System을 사용할 수 없습니다. 대신 BeeZip에서 { $name }의 사본을 폴더에 압축 풀 수 있습니다.
folders-no-projfs-failed-title = Projected File System을 사용할 수 없습니다
folders-no-projfs-failed = 대신 BeeZip에서 { $name }의 사본을 폴더에 압축 풀 수 있습니다.
folders-copy-note = 사본은 디스크 공간을 차지하며, 닫으면 제거됩니다.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = 압축 파일
folders-move-title = { $name }의 파일을 옮길 위치
folders-close-question = { $name } 폴더를 닫으시겠습니까?
folders-keep = 유지
folders-put = 압축 파일에 넣기
folders-move = 이동…
folders-your-files = 내 파일
folders-more = 외 { $count }개
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
   *[other] '유지'를 선택하면 폴더 옆의 “{ $folder }”에 넣습니다. '이동…'을 선택하면 지정한 폴더에 넣습니다.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
       *[other] '압축 파일에 넣기'를 선택하면 파일을 { $archive }에 넣고, 폴더에서 삭제된 파일은 압축 파일에서 뺍니다.
    }
   *[no] { $count ->
       *[other] '압축 파일에 넣기'를 선택하면 파일을 { $archive }에 넣습니다.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = 암호를 사용하지 않으려면 비워 두세요.
password-hide = 암호 숨기기
password-show = 암호 표시
password-suggest = 암호 제안
password-suggest-hint = 무작위 단어 6개: 약 77비트
password-cost = 추측 난이도
password-cost-standard = 표준: 여는 데 약 0.3초, 메모리 1GB 필요
password-cost-strong = 강력: 여는 데 약 1초, 메모리 2GB 필요
filter-certificates = 인증서
filter-certificates-with-keys = 키가 있는 인증서
recipients-pick-title = 인증서로 암호화
recipients-label = 사람 및 키
recipients-hint = 다른 사람의 공개 키나 인증서로 암호화합니다. 그 사람은 자신의 개인 키로 엽니다.
recipients-chips = 암호화 대상
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… 또는 age1pq1…, 또는 연락처 이름
recipients-input = 공개 키 또는 연락처
recipients-add-contact = 연락처 추가
recipients-add-contact-option = 연락처 추가…
recipients-add-certificate = 인증서 추가
recipients-add-certificate-option = 인증서 추가…
certificate-file = 인증서 파일…
protection-recovery-key = 복구 키 만들기: 다른 방법이 모두 실패할 때 압축 파일을 여는 48자리 숫자이며, 한 번만 표시됩니다
protection-this-pc = 내 PC에서 열 수 있게 하기: TPM 안에서 밖으로 나가지 않는 키 사용
protection-pin = 내 PC용 PIN
protection-pin-placeholder = PIN(선택 사항)
protection-pin-hint = TPM은 PIN을 추측으로부터 보호합니다. PIN이 없으면 이 PC에 내 계정으로 로그인한 사람은 누구나 열 수 있습니다.
protection-security-key = 보안 키로 열 수 있게 하기: Windows에서 터치를 요청합니다
protection-windows-hello = Windows Hello로 열 수 있게 하기: 얼굴, 지문 또는 PIN 사용, 이 PC에서만
sign-with-pick-title = 인증서 파일로 서명
sign-with = 서명에 사용
sign-with-hint = 서명은 누가 만들었는지, 그리고 그 후 아무것도 변경되지 않았음을 보여 줍니다.
sign-with-chips = 서명에 사용
sign-with-none = 서명 키 없음: 설정에서 만드세요
sign-with-dont = 서명 안 함
sign-with-add = 서명자 추가…

job-reading-who-can-open = { $name }: 열 수 있는 사람 읽는 중
job-removing-way = { $name }에서 잠금 해제 방법 제거 중
job-adding-ways = { $name }에 잠금 해제 방법 추가 중
job-new-key = { $name }의 새 키 만드는 중

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = 새 키 만들기
new-key-description = 모든 파일을 새 키로 다시 봉인하고 모든 잠금 해제 방법을 다시 만들므로, 이전 키를 보관해 둔 사람은 이후 버전을 열 수 없습니다.
new-key-recipients = 이 사람들의 잠금 해제 방법을 다시 만드시겠습니까? 압축 파일에 누구인지 기록되어 있지만, 압축 파일의 키를 가졌던 사람이라면 누구나 이를 변경했을 수 있습니다. 각 키나 인증서를 확인하세요.
new-key-recipients-list = 받는 사람
new-key-recipient-own = { $way }, 내 키 { $name }
new-key-recipient-contact = { $way }, 연락처 { $name }
new-key-certificate = 여기에서는 압축 파일에 기록된 인증서 주체만 알 수 있습니다. 다시 만들기 전에 소유자에게 확인하세요.
new-key-password-hint = { $count ->
    [1] 암호를 다시 입력하거나 새 암호를 입력하세요. 이전 암호는 다시 읽어 낼 수 없습니다. 암호를 제거하려면 비워 두세요.
   *[other] 암호를 다시 입력하거나 새 암호를 입력하세요. 이전 암호는 다시 읽어 낼 수 없습니다. 이 압축 파일에는 암호가 { $count }개 있지만 새 키에는 하나만 있습니다. 암호를 제거하려면 비워 두세요.
}
new-key-recovery-key = 복구 키는 한 번만 표시되는 새 복구 키로 바뀌며, 이전 키는 더 이상 작동하지 않습니다.
new-key-security-key = 보안 키마다 터치가 필요합니다.
new-key-windows-hello = Windows Hello에서 얼굴, 지문 또는 PIN을 요청합니다.
new-key-this-pc = 내 PC에서 PIN을 요청할 수 있습니다.
new-key-keep-portable = 다른 컴퓨터에서 작동하는 잠금 해제 방법을 하나 이상 유지하세요.
who-remove-question = { $name }에서 잠금 해제 방법({ $way })을 제거하시겠습니까?
who-remove-body = 이 방법으로는 더 이상 압축 파일을 열 수 없습니다. 이전에 압축 파일을 연 사람이 키를 보관해 두었을 수 있으며, 새 키를 만들면 이후 버전에서 그 사람을 차단할 수 있습니다.
remove = 제거
who-title = { $name }: 열 수 있는 사람
who-new-key-hint = 모든 것을 새 키로 봉인
who-new-key = 새 키…
who-add-to-archive = 압축 파일에 추가
who-add-way = 잠금 해제 방법 추가…
who-reading = 읽는 중…
who-ways = 잠금 해제 방법
who-your-key = (내 키 { $name })
who-contact = (연락처 { $name })
who-this-pc-only = 이 PC에서만.
who-post-quantum = 양자 내성.
who-classic = 기존 방식: 양자 컴퓨터로 열 수 있습니다.
who-last-stays = 다른 컴퓨터에서 작동하는 마지막 잠금 해제 방법은 유지됩니다
who-resists-quantum = 양자 컴퓨터에 대한 내성 있음: 모든 잠금 해제 방법이 양자 내성 방식입니다.
who-doesnt-resist-quantum = 양자 컴퓨터에 대한 내성 없음: 일부 잠금 해제 방법이 기존 방식의 키를 사용합니다.
who-removing-note = 잠금 해제 방법을 제거해도 이미 준 것을 되찾는 것은 아닙니다. 이전에 압축 파일을 연 사람이 키를 보관해 두었을 수 있습니다. 새 키를 만들면 이후 버전에서 그 사람을 차단할 수 있습니다.
who-add-password = 암호 추가
who-add-password-hint = 암호를 추가하지 않으려면 비워 두세요.

## Unlocking an encrypted .bhive.

unlock-use-security-key = 보안 키 또는 Windows Hello 사용
unlock-use-this-pc = 내 PC 또는 내 인증서 사용
unlock-use-certificate = 내 인증서 사용
unlock-use-key = 내 키 사용
unlock-use-password = 암호 사용
unlock-use-recovery-key = 복구 키 사용
unlock-note-security-key = Windows에서 터치, PIN 또는 얼굴 인식을 요청합니다.
unlock-note-pin = Windows에서 PIN을 요청할 수 있습니다.
unlock-with-this-pc = 내 PC로 잠금 해제
unlock-pin-warning = PIN을 여러 번 잘못 입력하면 Windows에서 몇 시간 동안 TPM을 차단합니다. 확실하지 않으면 다른 방법으로 여세요.
unlock = 잠금 해제
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: 압축 파일이 암호화되어 있습니다.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = 열리지 않았습니다: { $reason }
unlock-failed = 열리지 않았습니다. 다시 시도하거나 다른 잠금 해제 방법을 사용하세요.
unlock-recovery-key-hint = 6자리씩 8개 그룹으로 된 48자리 숫자입니다.
unlock-here = 이 컴퓨터에서
unlock-elsewhere = 다른 잠금 해제 방법
unlock-not-here = { $way }: 이 컴퓨터에서는 사용할 수 없음
unlock-this-job = BeeZip은 입력한 내용을 이 작업에만 사용하며 저장하지 않습니다.

job-signing = { $name } 서명 중
job-removing-signatures = { $name }에서 서명 제거 중

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = { $name }의 BeeZip 복구 키
recovery-key-sheet-opens = 이 키는 다른 모든 잠금 해제 방법이 실패할 때 { $path } 파일을 엽니다.
recovery-key-sheet-keep-away = 이 키가 있으면 누구나 압축 파일을 열 수 있습니다. 압축 파일과 떨어진 안전한 곳에 보관하세요.
recovery-key-sheet-keep = 이 키가 있으면 누구나 압축 파일을 열 수 있습니다. 안전한 곳에 보관하세요.
recovery-key-copied = 복사했습니다. 다른 것을 복사하기 전에 안전한 곳에 붙여 넣으세요.
recovery-key-no-clipboard = 클립보드에 액세스할 수 없습니다. 키를 선택하여 복사하세요.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } 복구 키.txt
recovery-key-saved = { $path }에 저장했습니다. 파일을 압축 파일 옆이 아닌 다른 곳에 보관하세요.
recovery-key-saving = 복구 키 저장
recovery-key-printed = 프린터로 보냈습니다. 인쇄한 페이지를 안전한 곳에 보관하세요.
recovery-key-title = 복구 키
recovery-key-description = 다른 모든 잠금 해제 방법이 실패할 때 { $name } 파일을 엽니다. BeeZip은 이 키를 이번 한 번만 표시하며 보관하지 않습니다.
recovery-key-copy = 복사
recovery-key-save = 저장…
recovery-key-print = 인쇄…
recovery-key-keep-hint = 이 키가 있으면 누구나 압축 파일을 열 수 있습니다. 종이나 암호 관리자 등 압축 파일과 떨어진 곳에 보관하세요.
recovery-key-noted = 기록해 두었습니다

## Signing a .bhive.

sign-title = { $name } 서명
sign-description = 서명은 누가 내용을 만들었는지, 그리고 그 후 아무것도 변경되지 않았음을 보여 줍니다. 열 수 있는 사람을 변경해도 서명은 유지되지만, 파일을 변경하면 서명이 제거됩니다.
sign = 서명
sign-its-signatures = 이 압축 파일의 서명
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = { $signer }의 서명 제거({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = 이미 서명한 내 키: { $names }.

job-adding-contact = 연락처에 { $name } 추가 중

## A .bhive's signatures.

signature-status-valid = 유효함
signature-status-changed = 일치하지 않음: 서명 후 압축 파일이 변경되었습니다
signature-status-unknown-algorithm = 확인할 수 없음: BeeZip이 모르는 알고리즘입니다
signature-status-not-checked = 확인할 수 없음
contact-added = { $name }: 연락처에 추가됨
contact-added-body = 이제부터 이 사람의 서명에 이름이 표시됩니다.
contact-adding = 연락처 추가
contact-name = 연락처 이름
contact-name-placeholder = 이름
contact-add = 연락처에 추가
signature-check-certificate = 시스템이 이 인증서를 신뢰하지 않습니다. 추가하기 전에 전화나 직접 만나서 서명자에게 지문({ $fingerprint })을 확인하세요.
signature-check-fingerprint = 추가하기 전에 전화나 직접 만나서 서명자에게 지문을 확인하세요.
signatures-title = { $name }의 서명
signature-signed-by = 서명자
signature-certificate-for = 인증서 대상
signature-as-certificate-says = { $subject }(인증서에 기재된 내용)
signature-status = 상태
signature-known = 알려진 서명자
signature-not-known = 아니요: 내 키, 연락처의 키 또는 시스템이 신뢰하는 인증서가 아닙니다
signature-fingerprint = 지문
signature-certificate-fingerprint = 인증서 지문
signature-issued-by = 발급자
signature-algorithm = 알고리즘
signature-algorithm-post-quantum = { $name }, 양자 내성
signature-signed-at = 서명 시간
signature-claimed = { $time }, 서명자의 주장일 뿐 증명되지 않음
signature-note = 참고
# { $note } comes from the engine, in English.
signature-cant-add = 연락처에 추가할 수 없습니다: { $note }.
signature-untrusted = 시스템이 이 인증서를 신뢰하지 않습니다. 서명된 내용을 신뢰하기 전에 서명자에게 지문을 확인하세요.
signature = 서명
signature-line-certificate-for = { $subject }의 인증서
signature-details = 세부 정보…

job-adding-recovery-data = { $name }에 복구 데이터 추가 중

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = { $name } 파일이 손상된 것 같습니다. 복구 데이터로 복구할 수 있을 수도 있습니다.
damage-looks-because = { $name } 파일이 손상된 것 같습니다: { $message }. 복구 데이터로 복구할 수 있을 수도 있습니다.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = 복구할 수 없는 부분은 손실됩니다: { $message }.
damage-reads-in-full = 모든 항목을 여전히 완전히 읽을 수 있습니다.
damage-uncovered = { $name } 파일이 복구 데이터의 보호 범위 밖에서 손상되었습니다.
damage-uncovered-because = { $name } 파일이 복구 데이터의 보호 범위 밖에서 손상되었습니다: { $message }.
damage = 손상
repair-button = 복구…
damage-has-recovery-data = 복구 데이터가 있어 복구할 수 있을 수도 있습니다.
recovery-remove-question = { $name }에서 복구 데이터를 제거하시겠습니까?
recovery-remove-body = BeeZip은 정리할 때처럼 복구 데이터 없이 압축 파일을 다시 씁니다. 이후에는 복구 기능으로 손상을 복구할 수 없습니다.
recovery-none = 없음
recovery-add-button = 복구 데이터 추가…
recovery-remove-hint = 복구 데이터 없이 압축 파일 다시 쓰기
recovery-remove-button = 제거…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = { $mends }; { $before } → { $after }.
recovery-added = { $name }에 복구 데이터를 추가했습니다
recovery-add-title = { $name }에 복구 데이터 추가
recovery-add-description = 복구 데이터가 있으면 복구 기능으로 압축 파일의 손상된 부분을 바이트 단위까지 그대로 재구성할 수 있습니다. 복구 데이터는 파일 끝에 추가되므로 암호가 필요 없고, 서명이 유지되며, 버전이 추가되지 않습니다.
recovery-adding = 추가하는 중…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = 현재 복구 데이터가 있습니다: { $line }. 새로 추가하는 복구 데이터는 압축 파일 전체를 보호하며, 기존 복구 데이터는 압축 파일을 정리할 때까지 유지됩니다.
recovery-amount = 양
recovery-amount-hint = 압축 파일 크기에 대한 비율입니다. 많을수록 더 많은 손상을 복구할 수 있으며, 그만큼 파일이 커집니다.

## Repairing a damaged .bhive.

repair-no-file = 쓸 파일을 선택하세요.
repair-same-file = 다른 파일을 선택하거나 제자리에서 복구하세요.
repair-lost = 부분 { $count }개는 복구 데이터로 복구할 수 있는 것보다 손상이 많아 그대로 두었습니다. 그 위치에 바이트가 있는 파일은 읽을 수 없습니다.
repair-cut-short = 이 파일의 편집이 중간에 중단되었습니다. 복구된 압축 파일은 마지막으로 완료된 버전인 버전 { $version } 상태로 되돌려졌습니다({ $before } → { $after }).
repair-nothing-mended = { $name }에서 복구할 수 있는 것이 없었습니다.
repair-nothing-needed = { $name }에는 복구가 필요한 것이 없었습니다.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = 바이트 단위까지 그대로 재구성했습니다: { $rebuilt }.
repair-mended-where-it-is = { $name } 파일을 제자리에서 복구했습니다.
repair-title = { $name } 복구
repair-showing = 복구된 압축 파일 표시
repair-open-it = 열기
repair-mended-archive-label = 복구된 압축 파일:
repair-description = BeeZip은 압축 파일을 복구 데이터와 대조하여 손상된 부분을 바이트 단위까지 그대로 재구성합니다.
repair-repairing = 복구하는 중…
repair = 복구
repair-mended-archive = 복구된 압축 파일
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = 원본 옆에 새 파일로: { $name }
repair-to-file = 다른 파일로
repair-the-mended-archive = 복구된 압축 파일
repair-in-place = { $name } 파일에 덮어쓰기(제자리)
repair-failing-disk = 고장 나고 있는 디스크에서는 다른 위치에 새 파일을 만드는 것이 더 안전합니다.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = 취소되었습니다. 쓰기 시작한 파일은 제거되었습니다.
job-cancelled = 취소되었습니다.
# A line in a job's copied log.
job-log-warning = 경고: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $name }에서 항목 { $count }개를 변경할 예정입니다
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = 파일 { $count }개 추가
edit-replaced = 항목 { $count }개 교체
edit-removed = 항목 { $count }개 제거
edit-renamed = 항목 { $count }개 이름 변경
# The last part was added files.
edit-done-to = { $name }: { $parts }
# The last part was replaced or renamed entries.
edit-done-in = { $name }: { $parts }
# The last part was removed entries.
edit-done-from = { $name }: { $parts }
edit-nothing = { $name }: 변경 내용 없음
edit-unchanged = 파일 { $count }개 변경 없음
edit-in-place = 제자리에 저장
edit-copied = 항목 { $count }개 그대로 복사
edit-recompressed = 항목 { $count }개 다시 압축
edit-skipped = 파일 { $count }개 건너뜀
edit-unencrypted = 새 파일 { $count }개 암호화 안 됨
summary-volumes = 볼륨 { $count }개
summary-extract-would = { $dest }에 항목 { $count }개의 압축을 풀 예정입니다
summary-skipped = { $count }개 건너뜀
summary-renamed = { $count }개 이름 바뀜
summary-extracted = { $dest }에 파일 { $count }개({ $size })의 압축을 풀었습니다
summary-create-would = 항목 { $count }개를 추가할 예정입니다
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = 파일 { $count }개를 { $what }에 썼습니다: { $before }에서 { $after }로 압축({ $ratio })
summary-tested = 항목 { $count }개에 문제가 없습니다({ $size } 읽음)
summary-versions = 버전 { $count }개
summary-versions-cut-short = 버전 { $count }개; 마지막 편집이 중간에 중단되었습니다
summary-compacted = { $name } 파일을 정리했습니다(버전 { $count }개 유지)
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = { $name }에 복구 데이터를 추가했습니다: { $mends }
summary-convert-would = 항목 { $count }개를 쓸 예정입니다
summary-converted = 파일 { $count }개를 { $what }에 썼습니다: { $before } → { $after }
summary-converted-left-out = { $text }; 새 형식에 담을 수 없는 항목 { $count }개는 제외했습니다
summary-opened = { $path } 파일을 열었습니다
summary-wrote = { $path }에 썼습니다
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] 잠금 해제 방법 { $count }개, 모두 양자 내성
    [some] 잠금 해제 방법 { $count }개, 일부는 기존 방식
   *[none] 잠금 해제 방법 { $count }개
}
summary-signatures = { $count ->
    [0] 현재 서명 없음
   *[other] 현재 서명 { $count }개
}
summary-folders = 열린 폴더 { $count }개
summary-projfs-on = Windows Projected File System: 켜짐
summary-projfs-off = Windows Projected File System: 꺼짐
summary-projfs-restart_needed = Windows Projected File System: Windows를 다시 시작하면 켜짐
summary-projfs-unsupported = Windows Projected File System: 여기에서는 사용할 수 없음
summary-enabled-on = Windows Projected File System을 켰습니다
summary-enabled-restart_needed = Windows Projected File System을 켰습니다: Windows를 다시 시작하면 작동합니다
summary-enabled-declined = Windows Projected File System을 켜지 않았습니다: Windows에서 권한을 얻지 못했습니다
summary-key-made = 만들었습니다: { $name }({ $fingerprint })
summary-key-added = 추가했습니다: { $name }({ $fingerprint })
summary-key-deleted = 삭제했습니다: { $name }
summary-key-exported = 키를 내보냈습니다
summary-keys = 키 { $count }개
summary-certificates = 인증서 { $count }개
job-no-clipboard = 클립보드에 액세스할 수 없습니다
job-no-clipboard-body = 대신 작업의 텍스트를 선택하여 복사하세요.
job-copy-hint = 작업의 제목, 결과 및 로그 복사
job-copied = 복사됨
job-progress-bytes = { $total } 중 { $done }
job-progress-entries = 항목 { $count }개 중 { $done }개
job-progress-entries-done = 항목 { $count }개
job-not-done = 완료되지 않음
job-hide-log = 로그 숨기기
job-log = 로그({ $count })
job-show-report = 보고서 표시
job-log-label = { $title }: 로그
job-log-more = { $count }줄이 더 있습니다. '복사'를 누르면 전체 로그가 복사됩니다.
jobs-none = 작업 없음
jobs-finished = 완료된 작업 { $count }개
jobs-running = 실행 중인 작업 { $count }개
jobs = 작업
jobs-resize = 작업 목록 크기 조정
jobs-clear = 완료된 작업 지우기
jobs-hide = 숨기기
jobs-show = 표시
jobs-list = 작업 목록

## The report of an extraction that met unsafe entries.

report-title = 저장된 그대로 압축을 풀지 않은 항목
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = 건너뜀({ $count })
report-renamed = 이름 바뀜({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = →
report-empty = 보고서가 비어 있습니다.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } 아무것도 쓰지 않았습니다. 복구할 수 없는 부분은 손실되지만, 압축을 풀면 손상이 미치지 않는 파일은 모두 꺼낼 수 있습니다.
job-window-not-extracted = 압축을 풀지 않음: 서명 후 변경되었습니다.
job-window-changed-title = { $name } 파일이 서명 후 변경되었습니다
job-window-dont-extract = 압축 풀지 않음
job-window-extract-anyway = 그래도 압축 풀기
job-window-changed-warning = 압축을 푸는 내용이 서명자가 만든 것과 다를 수 있습니다.
job-window-already-there = { $name } 파일이 이미 있습니다
job-window-skip = 건너뛰기
job-window-keep-both = 둘 다 유지
job-window-replace = 바꾸기
job-window-add-to-it = 기존 파일에 추가
job-window-add-to-it-hint = “기존 파일에 추가”는 기존 압축 파일에 파일을 추가하며, 압축 파일에 이미 있는 파일은 어떻게 할지 묻습니다.
job-window-keep-both-hint = “둘 다 유지”는 그 옆에 { $name } 파일을 씁니다.
# How long a job has left: "2 min left".
job-time-left = { $time } 남음
job-window-open-folder = 폴더 열기
job-window-skipped = 건너뜀: 압축 파일을 그대로 두었습니다.
job-window-done = 완료
job-window-cancelled = 취소됨
job-window-failed = { $title }: 실패
job-window-some-failed = 완료, { $count }개 중 { $failed }개 실패
# Which step runs: "2 of 3".
job-window-position = { $position }/{ $count }
job-window-results = 결과

## Password and overwrite prompts.

password-needed = 암호 필요
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: “{ $name }” 항목이 암호화되어 있습니다.
password-this-job = BeeZip은 이 암호를 이 작업에만 사용하며 저장하지 않습니다.
overwrite-Replace = 바꾸기
overwrite-ReplaceAll = 모두 바꾸기
overwrite-Skip = 건너뛰기
overwrite-SkipAll = 모두 건너뛰기
overwrite-Rename = 둘 다 유지
overwrite-already-in = { $archive }에 이미 { $name } 항목이 있습니다
overwrite-exists = 이 이름의 파일이 이미 있습니다
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = “바꾸기”는 새 파일을 기존 항목 자리에 넣고, “둘 다 유지”는 “name (1).txt” 같은 새 이름으로 추가합니다.
overwrite-extracting-hint = “둘 다 유지”는 “name (1).txt” 같은 새 이름으로 압축을 풉니다.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = 전체
bench-cell-all-threads = { $cell }, 모든 스레드
bench-cell-threads = { $cell }, 스레드 { $count }개
bench-mbps = { $speed }MB/s
bench-seconds = { $seconds }초
bench-speed-across = 표시할 속도
bench-compression-speed = 압축 속도
bench-decompression-speed = 압축 해제 속도
bench-codecs = 코덱
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 스레드 1개 · ■ 일부 스레드 · ◆ 모든 스레드
bench-empty = 각 셀이 끝나는 대로 여기에 표시됩니다.
bench-axis-compression = 압축 속도, MB/s(로그 눈금)
bench-axis-decompression = 압축 해제 속도, MB/s(로그 눈금)
bench-axis-size = 압축 후 크기(작을수록 위)
bench-tip-size = 원래 크기의 { $percent }({ $size })
bench-tip-compressing = 압축: { $speed }, 메모리 { $memory }
bench-tip-decompressing = 압축 해제: { $speed }, 메모리 { $memory }
bench-results = 벤치마크 결과
bench-codec = 코덱
bench-compressing = 압축
bench-decompressing = 압축 해제
bench-memory-compressing = 압축 시 메모리
bench-memory-decompressing = 압축 해제 시 메모리
bench-time = 시간
# { $error } comes from the engine, in English.
bench-cell-failed = 실패: { $error }
bench-grid-default = 일반적인 코덱 및 수준(약 10초)
bench-grid-full = 모든 코덱의 모든 수준(몇 분)
bench-grid-threads = 스레드 1개, 4개, 모든 스레드에서 zstd 및 xz(64MB, 약 1분)
bench = 벤치마크
bench-pick-title = 파일로 벤치마크
bench-description = 각 코덱이 메모리에서 샘플을 압축하고 압축 해제합니다. 아무것도 쓰지 않습니다.
bench-sample = 샘플
bench-sample-own = BeeZip 자체 샘플: 텍스트, JSON, 코드, 이진 테이블, 임의 바이트로 된 8MB
bench-sample-file = 파일 전체에서 16개 조각을 읽어 사용
bench-file = 파일
bench-cells-label = 셀
bench-cancelled = 셀 { $cells }개 후 취소되었습니다({ $secs }초).
bench-done = 셀 { $cells }개, { $secs }초, 논리 CPU { $cpus }개.
bench-failed = { $count }개 실패.
bench-cell-of = 셀 { $cell }/{ $count }: { $current }
bench-preparing = 샘플 준비 중…

## About BeeZip, and the update banner.

about-notices-failed = 고지 사항을 불러올 수 없습니다. THIRD_PARTY_NOTICES.md 파일은 BeeZip.exe와 같은 폴더에 있습니다.
about-loading = 불러오는 중…
about-checking = 확인하는 중…
about-up-to-date = BeeZip { $version }: 최신 버전입니다.
about-available-download = BeeZip { $version } 버전을 사용할 수 있습니다. 탭 아래의 배너에서 다운로드할 수 있습니다.
about-available-install = BeeZip { $version } 버전을 사용할 수 있습니다. 탭 아래의 배너에서 설치할 수 있습니다.
about-store = Microsoft Store에서 이 BeeZip을 최신 상태로 유지합니다.
about-check = 업데이트 확인
about-update-check = 업데이트 확인
about-title = BeeZip 정보
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, { $profile } 빌드.
about-version-commit = BeeZip { $version }, { $platform }, { $profile } 빌드, 커밋 { $commit }.
about-license = MIT 또는 Apache-2.0 중 원하는 라이선스에 따라 사용이 허가됩니다.
about-formats = 형식
about-read = 읽기
about-encrypt = 암호화
about-codecs = 코덱: { $codecs }. 모든 형식은 볼륨(“a.zip.001”…)으로 분할할 수 있으며, 분할 압축 파일은 어느 부분에서나 열 수 있습니다.
about-notices = 타사 고지 사항
update-downloading-share = 다운로드 중… { $share }
update-downloading = 다운로드 중…
update-waiting = 작업 { $count }개가 끝나기를 기다리는 중…
update-installing = 설치 중입니다. BeeZip이 다시 시작됩니다…
update-available = BeeZip { $version } 버전을 사용할 수 있습니다.
update-whats-new = 새로운 기능
update-download = 다운로드
update-when-jobs-finish = 작업이 끝나면 업데이트
update-and-restart = 업데이트 후 다시 시작

## Copy as CLI.

cli-no-clipboard = 클립보드에 액세스할 수 없습니다. 위의 줄을 선택하여 복사하세요.
cli-copy-hint = 같은 작업을 하는 beezip 명령 복사
cli-copy = CLI로 복사
cli-password-left-out = 암호는 포함되지 않습니다. 명령을 실행하면 암호를 묻습니다.

## The preview pane.

preview-too-big = 이 이미지는 16MB를 넘어 미리 볼 수 없습니다. 압축을 풀어서 여세요.
preview-cancelled = 미리 보기가 취소되었습니다.
preview-first-64k = 처음 64KB를 표시합니다.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = 일부 바이트가 UTF-8이 아니어서 � 문자로 표시됩니다.
preview-load-more = 더 불러오기
preview-sha256-no-clipboard = 대신 SHA-256 값을 선택하여 복사하세요.
preview-copy-sha256 = SHA-256 복사
preview-copy-sha256-hint = 파일의 SHA-256 복사
preview-select = 미리 볼 파일을 선택하세요.
preview-solid = 이 압축 파일은 솔리드 압축 파일입니다. 파일을 미리 보려면 블록에서 그 파일 앞에 저장된 모든 것을 디코딩해야 하므로 시간이 걸릴 수 있습니다.
preview-files = 파일 미리 보기

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = 명령
palette-placeholder = 명령 또는 작업 입력…
palette-no-match = 일치하는 명령이 없습니다.
# The list of what matches what was typed, for screen readers.
palette-matches = 제안
form-no-arguments = 이 명령에는 인수가 없습니다.
form-choose = 선택…
form-default = 기본값
form-one-per-line = 한 줄에 하나씩

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label }(두 번 클릭하면 기본 너비)
splitter-hint-height = { $label }(두 번 클릭하면 기본 높이)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = 압축 파일 열기, 양자 내성(age1pq1…)
key-kind-classic = 압축 파일 열기, 기존 방식(age1…), 이전 age 도구용
key-kind-signing = 압축 파일 서명(bzsig1…)
key-kind-short-post-quantum = 압축 파일 열기, 양자 내성
key-kind-short-classic = 압축 파일 열기, 기존 방식
key-kind-short-signing = 압축 파일 서명
key-kind-short-certificate = 인증서
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, 발급자: { $issuer }
contact-certificate-self = { $who }, 자체 서명
contact-certificate-until = { $text }, { $day }까지
contact-certificate-expired = { $text }, { $day }에 만료됨
keys-sealed-windows = 개인 키는 Windows가 현재 계정용으로 봉인하여 보관하며, 백업하지 않는 한 이 PC 밖으로 나가지 않습니다.
keys-sealed-macos = 개인 키는 로그인 키체인에 보관되며, 백업하지 않는 한 이 Mac 밖으로 나가지 않습니다.
keys-sealed-other = 개인 키는 age와 ssh가 키를 보관하듯이 본인만 읽을 수 있는 파일에 보관됩니다.
keys-no-clipboard-body = 창을 클릭한 후 다시 시도하세요.
keys-backup-title = { $name } 백업
keys-backup-description = 이것이 있으면 누구나 이 키로 열리는 것을 열거나 내 이름으로 서명할 수 있습니다. 오프라인의 안전한 곳에 보관하세요.
keys-private-copied = 개인 키를 복사했습니다
keys-certificate-copied = { $name }의 인증서를 복사했습니다
keys-public-copied = { $name }의 공개 키를 복사했습니다
keys-show-private-question = { $name }의 개인 키를 표시하시겠습니까?
keys-show-private-body = { $signing ->
    [yes] 이 키가 있으면 누구나 이 키로 열리는 것을 열거나 내 이름으로 서명할 수 있습니다.
   *[no] 이 키가 있으면 누구나 이 키로 열리는 것을 열 수 있습니다.
}
keys-show-it = 표시
keys-delete-own-signing = 이 키로 다시는 서명할 수 없게 됩니다.
keys-delete-own = 이 키로만 열리는 압축 파일은 더 이상 열 수 없게 됩니다.
keys-delete-contact = 새로 만드는 압축 파일에서 이 연락처를 더 이상 제안하지 않습니다.
keys-delete-question = { $name } 항목을 삭제하시겠습니까?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, { $date }에 추가됨
# { $reason } comes from the system, in English.
keys-refused = 이 사람의 서명은 알아볼 수 있지만, 압축 파일을 이 키로 암호화할 수는 없습니다: { $reason }
keys-copy-certificate = { $name }의 인증서 복사
keys-copy-public = { $name }의 공개 키 복사
keys-copy-certificate-hint = 인증서 복사(PEM)
keys-copy-public-hint = 공유할 공개 키 복사
keys-backup-hint = 백업용으로 개인 키 표시
keys-backup = 백업…
keys-delete-name = { $name } 삭제
keys-ready = { $name } 키가 준비되었습니다
keys-ready-signing = '서명에 사용'에서 선택하세요.
keys-ready-share = 다른 사람이 나에게 암호화할 수 있도록 공개 키를 공유하세요.
keys-make = 키 만들기
keys-name-placeholder = 이름(예: 업무)
keys-what-for = 용도
keys-make-button = 만들기
keys-add = 키 또는 인증서 추가
filter-keys-certificates = 키 및 인증서
keys-one-of-yours = { $name } 키는 이미 내 키입니다
keys-add-hint = 공개 키(age1…, age1pq1…, bzsig1…)나 다른 사람의 인증서(.cer, .crt, .der, .pem)는 연락처가 되고, 개인 키는 내 키가 됩니다.
keys-whose = 소유자
keys-paste-instead = 대신 붙여넣기
keys-key = 키
keys-paste-placeholder = 여기에 키 또는 인증서를 붙여 넣으세요
keys-from-file = 파일에서…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = 암호화 및 서명 가능
certificate-can-encrypt = 암호화 가능
certificate-can-sign = 서명 가능
certificate-cant = 사용할 수 없음
certificate-key-software = 개인 키가 여기에 있음
certificate-key-smart-card = 개인 키가 스마트 카드에 있음
certificate-key-tpm = 개인 키가 TPM에 있음
certificate-key-file = 개인 키가 파일에 있음
certificate-no-key = 여기에 개인 키 없음
certificate-untrusted = 시스템에서 신뢰하지 않음
certificate-expired = 만료됨
certificates-list-failed = 인증서 목록을 가져올 수 없습니다: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = '개인' 또는 '다른 사용자' 저장소에 암호화나 서명을 할 수 있는 인증서가 없습니다.
certificates-none-macos = 키체인에 암호화나 서명을 할 수 있는 인증서가 없습니다.
certificates-none-other = Linux에서는 인증서를 파일에서 가져옵니다. '사람 및 키'에서 선택하세요.
certificates-title = 인증서
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = 발급자: { $issuer }, { $algorithm }, { $date }까지
certificate-line-store = 발급자: { $issuer }, { $algorithm }, { $date }까지, { $store } 저장소
certificate-store-other-people = 다른 사용자
certificate-store-personal = 개인
certificate-cant-encrypt = 암호화할 수 없음: { $reason }
keys-yours = 내 키
# { $sealed } says where the private keys are kept.
keys-yours-description = 압축 파일을 암호화할 대상이 되는 키와 압축 파일에 서명하는 키입니다. { $sealed }
keys-list-failed = 키 목록을 가져올 수 없습니다: { $error }
keys-none = 아직 키가 없습니다.
keys-contacts = 연락처
keys-contacts-description = 다른 사람의 공개 키와 인증서를 이름별로 보관하여, 그 사람에게 암호화하고 그 사람의 서명을 알아볼 수 있습니다.
keys-no-contacts = 아직 연락처가 없습니다.
certificates-description = 시스템에 있는 인증서 중 압축 파일을 암호화하거나 서명할 수 있는 인증서입니다.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = 상위 폴더(..)로 벗어나는 경로
skip-reason-outside-dest = 대상 밖으로 나가는 경로
skip-reason-links-disabled = 링크 사용 안 함
skip-reason-link-outside = 대상 밖을 가리키는 링크
skip-reason-link-target-missing = 링크 대상 없음
skip-reason-invalid-path = 잘못된 경로
skip-reason-unsupported = 지원되지 않음
skip-reason-unreadable = 읽을 수 없음
skip-reason-exists = 이미 있음
skip-reason-not-newer = 더 최신이 아님
skip-reason-blocked = 차단됨
skip-reason-link-failed = 링크를 만들지 못함
