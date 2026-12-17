# BeeZip's app, in Japanese (ja).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (ja): the words this translation uses throughout.
# archive → アーカイブ
# entry → エントリ
# item (in Explorer's sense) → 項目
# file → ファイル
# folder → フォルダー
# extract → 展開 (Extract all → すべて展開)
# compress → 圧縮; decompress → 展開
# add → 追加
# open → 開く
# test → テスト
# convert → 変換
# repair → 修復
# mend → 修復 (the same word as repair); rebuild → 再構築
# recovery data → 回復データ (a RAR's recovery record → リカバリ レコード)
# recovery key → 回復キー (as BitLocker's)
# password → パスワード
# key → キー
# public key → 公開キー; private key → 秘密キー; signing key → 署名キー
# contact → 連絡先
# certificate → 証明書
# signature / sign → 署名 / 署名する; signer → 署名者; fingerprint → フィンガープリント
# encrypt / encrypted → 暗号化する / 暗号化された; encrypt to someone → (相手) 宛てに暗号化する
# unlock → ロック解除
# way in → ロック解除方法
# who can open (the dialog) → 開けるユーザー
# overwrite → 上書き; replace → 置き換える; keep both → 両方を保持
# skip → スキップ
# job → ジョブ
# version → バージョン
# damaged → 破損した
# dropped (signatures) → 破棄される
# compact → 最適化 (as Access and Hyper-V name it)
# expand / collapse (a folder in the tree) → サブフォルダーを表示 / 非表示 (not 展開, which is extract)
# seal (under a key) → 暗号化する
# solid → ソリッド
# volume (of a split archive) → ボリューム; part → パート
# settings → 設定
# preview → プレビュー
# preview pane → プレビュー ウィンドウ
# right-click menu → 右クリック メニュー
# Explorer → エクスプローラー
# open as a folder → フォルダーとして開く
# mark of the web → Web のマーク (Settings' "Downloaded mark" → ダウンロードのマーク)
# Default apps → 既定のアプリ
# This PC → この PC
# security key → セキュリティ キー
# post-quantum → 耐量子; classic → 従来型
# command line → コマンド ライン
# Sizes → バイト, KB, MB, GB, TB, PB, as Explorer shows them
# Counters: 個 for files, folders, entries, items, keys and the like; 件 for jobs, changes and
# signatures; か所 for damaged places.

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = 見つかりませんでした。
error-UnsupportedFormat = BeeZip はこの種類のファイルを開けません。
error-UnsupportedOperation = このアーカイブでは、BeeZip はその操作を実行できません。
error-PasswordRequired = パスワードが必要です。
error-WrongPassword = パスワードが正しくありません。
error-Corrupt = アーカイブが破損しています。
error-OutsideSandbox = ここで BeeZip が書き込みを許可されているフォルダーの外です。
error-KeyRequired = 暗号化されていて、ここにあるものでは開けません。
error-SignatureRequired = 必要な署名者による署名がありません。
error-Conflict = その場所には既に何かがあります。
error-LimitExceeded = BeeZip の制限のいずれかを超えています。
error-Cancelled = キャンセルされました。
error-BackendUnavailable = この操作に必要なものを利用できません。
error-Io = ファイルの読み取りまたは書き込みに失敗しました。
error-Unsafe = 展開すると安全でないため、一部のエントリを除外しました。
error-InvalidArgs = BeeZip にはできない操作が要求されました。
error-Internal = BeeZip で問題が発生しました。

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count } 個の破損したエントリ ({ $what })
error-already-exists = `{ $path }` は既に存在します
# { $dest } is the folder the files went to.
error-unsafe-skipped = 安全でない { $count } 個のエントリをスキップしました。{ $files } 個のファイルを { $dest } に展開しました
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = `{ $entry }` は展開されませんでした: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }。このアーカイブには回復データがあり、修復できる可能性があります: { $command }
error-recovery-mends = { $error }。{ $places } か所 ({ $size }) が破損していますが、回復データで修復できます: { $command }
error-recovery-mends-itself = { $error }。回復データ自体の { $places } か所が破損していますが、回復データで修復できます: { $command }
error-recovery-too-much = { $error }。{ $places } か所 ({ $size }) が破損しており、回復データで修復できる範囲 (最大 { $most } か所、または連続した { $run }) を超えているため、修復できません
error-recovery-too-much-itself = { $error }。回復データ自体の { $places } か所が破損しており、回復データで修復できる範囲 (最大 { $most } か所、または連続した { $run }) を超えているため、修復できません
error-recovery-no-damage = { $error }。回復データの対象範囲に破損が見つからないため、これは修復できません

## The welcome screen, shown with no archive open.

welcome-drop-here = ここにファイルをドロップ
welcome-drop-to-open = ドロップして開く
welcome-intro = アーカイブをドロップすると中身を参照でき、ファイルやフォルダーをドロップすると新しいアーカイブにまとめることができます。BeeZip は zip、7z、RAR、tar、圧縮ファイルを読み取れます。分割アーカイブにも対応しています。
welcome-open = アーカイブを開く…
welcome-open-as-folder = フォルダーとして開く…
welcome-open-as-folder-title = アーカイブを、どのプログラムからも使えるフォルダーとして表示します
welcome-new = 新しいアーカイブ…
welcome-settings = 設定
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K を押すと、すべてのコマンドが表示されます。

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = アーカイブを BeeZip で開きますか?
default-app-choose = BeeZip を選択…
default-app-not-now = 今はしない
default-app-close = 閉じる
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Windows では、設定の BeeZip のページで、使用するファイルの種類ごとに BeeZip を選択できます。
default-app-windows-settings = Windows では、「設定」→「アプリ」→「既定のアプリ」で、使用するファイルの種類ごとに BeeZip を選択できます。
default-app-other = zip、7z、tar など、BeeZip が読み取れるアーカイブを BeeZip で開くようになります。
default-app-macos = zip、7z、tar など、BeeZip が読み取れるアーカイブを BeeZip で開くようになります。macOS から確認を求められる場合があります。
default-app-choosing = BeeZip を選択しています
default-app-another = 別のアプリ

opening-title = アーカイブを開くアプリ
opening-description = { $platform ->
    [windows] エクスプローラーがアーカイブの種類ごとに使用するアプリです。
    [macos] Finder がアーカイブの種類ごとに使用するアプリです。
   *[other] ファイル マネージャーがアーカイブの種類ごとに使用するアプリです。
}
opening-now = 現在
opening-checking = 確認中…
opening-check-failed = 確認できませんでした: { $error }
opening-unknown = 種類ごとにどのアプリで開くかは、システムから取得できません。
opening-windows-asks = Windows が確認
opening-no-app = アプリなし
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = Microsoft Store の BeeZip
opening-copy-in = { $folder } の BeeZip
opening-another-copy = BeeZip の別のコピー
opening-no-types = 種類はまだありません
opening-not-installed = この BeeZip はインストールされていないため、ファイルの種類の関連付けを変更しません。
opening-default-apps = 既定のアプリ
opening-default-apps-title = Windows の設定にある BeeZip のページ。ここで種類ごとに BeeZip を選択します
opening-with-beezip = アーカイブを BeeZip で開く

## Settings. A `$platform` is windows, macos or linux.

settings-title = 設定
settings-description = 変更はすぐに保存されます。
settings-created-later = (設定を変更すると作成されます)
settings-open-config = config.toml を開く
settings-opening-config = config.toml を開いています
settings-show-in-folder = フォルダーに表示
settings-showing-config = config.toml を表示しています
settings-done = 完了
settings-load-failed = 設定を読み取れませんでした: { $error }
settings-config-broken = config.toml を使用できないため、修正されるまで BeeZip は既定値を使用します。ファイルが有効な TOML のままであれば、ここで設定を変更するとファイルが修正されます。
settings-paths-none = なし

settings-appearance = 外観
settings-theme = テーマ
settings-theme-hint = { $platform ->
    [macos] 「システム」は macOS のライト モードまたはダーク モードに従います。
    [linux] 「システム」はシステムのライト モードまたはダーク モードに従います。
   *[windows] 「システム」は Windows のライト モードまたはダーク モードに従います。
}
theme-system = システム
theme-light = ライト
theme-dark = ダーク

settings-language = 言語
settings-language-system = { $platform ->
    [macos] macOS と同じ ({ $name })
    [linux] システムと同じ ({ $name })
   *[windows] Windows と同じ ({ $name })
}
settings-language-hint = { $platform ->
    [windows] アプリ、ジョブ ウィンドウ、エクスプローラーのメニュー、プレビュー ウィンドウの言語です。コマンド ラインは英語のままです。
   *[other] アプリの言語です。コマンド ラインは英語のままです。
}
# Shown under the Language setting in every language but English.
settings-language-ai = Claude (AI) が翻訳しました。
settings-language-correct = 修正を提案
settings-language-pseudo = 疑似言語 (テスト用)

settings-extracting = 展開
settings-extract-overwrite = 既にファイルがある場合
overwrite-ask = 確認する
overwrite-always = 置き換える
overwrite-newer = アーカイブ内のファイルの方が新しい場合は置き換える
overwrite-rename = 両方を保持し、新しいファイルの名前を変更する
overwrite-never = 既存のファイルを保持する
settings-links = リンク
settings-links-hint = オフの場合、アーカイブ内のシンボリック リンクとハード リンクはスキップされます。
settings-links-check = アーカイブ内のリンクを作成する
settings-motw = ダウンロードのマーク
settings-motw-hint = { $platform ->
    [macos] インターネットからダウンロードされたことを示すマークが付いたアプリは、初めて開く前に macOS によってチェックされます。
   *[other] インターネットからダウンロードされたことを示すマークが付いたファイルを開く前に、Windows が警告します。
}
settings-motw-all = { $platform ->
    [macos] アーカイブ ユーティリティと同様に、展開したファイルにもマークを引き継ぐ
   *[other] エクスプローラーと同様に、展開したファイルにもマークを引き継ぐ
}
settings-motw-none = マークを付けない
settings-names = 名前のエンコード
settings-names-hint = アーカイブが名前をバイト列として保存している場合 (UTF-8 フラグのない zip や tar) に使用します。タブごとに個別に選択できます。
settings-threads = スレッド数
settings-extract-threads-hint = zip と xz で使用します。0 はコアごとに 1 つ、1 は 1 つだけ使用します。

settings-editing = 編集
settings-editing-description = 追加ダイアログや beezip add でアーカイブにファイルを追加するときの設定です。
settings-edit-overwrite = 既にエントリがある場合

settings-creating = 作成
settings-create-threads-hint = 0 はコアごとに 1 つです。
settings-recovery = 回復データ
settings-recovery-hint = 「新しいアーカイブ」やコマンド ラインで作成する新しい .bhive アーカイブに使用します。破損した部分を「修復」でバイト単位まで正確に再構築できるようになります。
settings-codec = 単一ファイルのコーデック
settings-codec-hint = コーデックを指定しないときに beezip compress が使用するコーデックです。

settings-levels = 圧縮レベル
settings-levels-description = { $platform ->
    [windows] エクスプローラーのメニューやコマンド ラインなど、レベルを選ばないときに BeeZip が使用する圧縮レベルです。「新しいアーカイブ」と「ファイルの追加」も、このレベルから始まります。低いほど高速で、高いほどファイルが小さくなります。スライダーを動かすまでは、各形式の既定値が使用されます。
   *[other] コマンド ラインなど、レベルを選ばないときに BeeZip が使用する圧縮レベルです。「新しいアーカイブ」と「ファイルの追加」も、このレベルから始まります。低いほど高速で、高いほどファイルが小さくなります。スライダーを動かすまでは、各形式の既定値が使用されます。
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = { $what }に適用されます。
settings-levels-and = { $first }、および { $second }
settings-levels-files = { $list } ファイル
settings-levels-streams = { $name } ストリーム
settings-levels-archives = { $list } アーカイブ
settings-levels-default-of = { $name } の既定値は { $level } です。
level-default = { $level } (既定)
level-reset = { $name } を既定値に戻す
level-reset-all-title = 既定値に戻す
level-reset-title = 既定値 ({ $level }) に戻す

settings-limits = 制限
settings-limits-description = zip 爆弾や際限なく膨らむアーカイブを防ぐための制限です。空にすると既定値に戻ります。
settings-expansion = 膨張率
settings-expansion-hint = アーカイブが膨らんでもよい上限です (展開後のサイズ ÷ 圧縮サイズ)。
settings-entries = エントリ数
settings-entries-hint = 1 つのアーカイブに含めることができるエントリの最大数です。
settings-memory = デコーダーのメモリ
settings-memory-hint = デコーダーごとの上限 (MB) です。
settings-total = 合計サイズ
settings-total-hint = 1 つのジョブで展開できる最大バイト数です。
settings-unlimited = 無制限

settings-job-windows = ジョブ ウィンドウ
settings-job-windows-description = エクスプローラーのメニューで「ここに展開」「アーカイブをテスト」「…に追加」などをクリックするたびに、1 つ開きます。
settings-when-done = 完了したとき
settings-close-when-done = 成功し、スキップや名前の変更がなかった場合はウィンドウを閉じる

settings-store = Microsoft Store
settings-store-description = この BeeZip は Microsoft Store によって最新の状態に保たれます。
settings-store-local-cache = これらの設定は Store パッケージ専用のフォルダーにあり、BeeZip をアンインストールすると Windows によって削除されます。
settings-updates = 更新
settings-updates-description = BeeZip は GitHub に最新のリリースを問い合わせます。更新プログラムは、クリックしたときにだけダウンロードしてインストールされます。
settings-look-for-updates = 更新を確認する
settings-updates-check = BeeZip の起動時 (1 日 1 回まで)

settings-mcp = MCP サーバー
settings-mcp-description = AI アシスタントが使用する beezip mcp の設定です。--root と --read-only フラグは、これらの設定より優先されます。
settings-mcp-roots = 書き込みを許可するフォルダー
settings-mcp-roots-hint = 1 行に 1 つのフォルダーを指定します。指定がない場合、アシスタントはアーカイブを読み取れますが、何も書き込めません。
settings-read-only = 読み取り専用
settings-read-only-check = 書き込みを行わないコマンドだけを提供する

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = エクスプローラーのメニュー
explorer-description = この Windows アカウントでの、エクスプローラーの右クリック メニューにある BeeZip の項目と、BeeZip のプレビュー ウィンドウです。
explorer-menu = メニュー
explorer-checking = 確認中…
explorer-only-windows = エクスプローラーのメニューは Windows でのみ使用できます。
explorer-check-failed = メニューを確認できませんでした: { $error }
explorer-installed-top = インストール済み: 項目を最上位に表示
explorer-installed-submenu = インストール済み: 「BeeZip」サブメニュー
explorer-installed-modern-dev = インストール済み: Windows 11 のメニュー (開発用パッケージ)
explorer-installed-modern = インストール済み: Windows 11 のメニュー
explorer-from-store = Microsoft Store パッケージによって提供
explorer-not-installed = インストールされていません
explorer-other-store = Microsoft Store 版の BeeZip もインストールされているため、エクスプローラーに BeeZip のメニューが 2 つ表示されます。どちらかをアンインストールしてください。
explorer-other-installer = インストーラー版またはポータブル版の BeeZip にもメニューがあるため、エクスプローラーに BeeZip のメニューが 2 つ表示されます。どちらかをアンインストールするか、その BeeZip の設定でメニューを削除してください。
explorer-install-question = BeeZip をエクスプローラーの右クリック メニューに追加しますか?
explorer-install = インストール
explorer-repair-question = BeeZip のエクスプローラー メニューを登録し直しますか? 動作しなくなったメニューが直ります。
explorer-repair = 修復
explorer-remove-question = BeeZip をエクスプローラーの右クリック メニューから削除しますか? これらの設定は、再インストールするときのために残ります。
explorer-remove = 削除
explorer-cancel = キャンセル
explorer-layout = レイアウト
explorer-layout-modern-hint = Windows 11 のメニューでは、常にサブメニューが表示されます。
explorer-layout-hint = オフの場合、各項目はメニューの最上位に表示されます。
explorer-layout-check = 項目を「BeeZip」サブメニューに表示する
explorer-items = 項目
explorer-items-hint = アーカイブ用の項目は、アーカイブにのみ表示されます。
explorer-preview = プレビュー ウィンドウ
explorer-preview-store-hint = エクスプローラーのプレビュー ウィンドウ (Alt+P) に、選択したアーカイブの中身が一覧表示されます。Microsoft Store パッケージでは常にプレビューが提供されるため、これをオフにすると、プレビュー ウィンドウには「プレビューがオフになっています」と表示されます。
explorer-preview-hint = エクスプローラーのプレビュー ウィンドウ (Alt+P) に、選択したアーカイブの中身が一覧表示されます。その種類を別のアプリで開く場合も同様です。
explorer-preview-check = プレビュー ウィンドウにアーカイブの中身を表示する
explorer-preview-skipped = { $count ->
   *[other] { $types } は、別のアプリのプレビューを引き続き使用します。
}
menu-item-open = BeeZip で開く
menu-item-open-folder = フォルダーとして開く
menu-item-extract-here = ここに展開
menu-item-extract-folder = 「a\」に展開
menu-item-extract-to = 展開先を指定…
menu-item-test = アーカイブをテスト
menu-item-close-folder = 閉じる (開いているフォルダー上で)
menu-item-add-zip = 「a.zip」に追加
menu-item-add-bhive = 「a.bhive」に追加
menu-item-add-7z = 「a.7z」に追加
menu-item-add-tar-zst = 「a.tar.zst」に追加
menu-item-compress-to = 圧縮先を指定…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = このアーカイブをパスワードで開くには { $need } GB のメモリが必要です。これは、このコンピューターのメモリ { $total } GB の半分を超えています。完了するまで、他のプログラムの動作が遅くなる場合があります。
memory-question-ask = これだけのメモリを使用しますか?
memory-use = 使用する
memory-dont = 開かない
update-store = この BeeZip は Microsoft Store によって最新の状態に保たれます。
update-not-built = このビルドの BeeZip は更新を確認しません。
update-off = 設定で、更新の確認がオフになっています。
update-portable = ポータブル版の BeeZip は更新をインストールしません。バナーから新しいバージョンをダウンロードしてください。
update-none = インストールする更新はありません。先に更新を確認してください。
# { $error } is the updater's own message, in English.
update-download-failed = { $version } への更新をダウンロードできませんでした: { $error }
update-install-failed = { $version } への更新をインストールできませんでした: { $error }

## Sizes, speeds and times (docs/M19.md §3.4). { $n } is already written your language's way.
## Use the unit symbols your language's Windows uses in Explorer (French: o, Ko, Mo).

size-b = { $n } バイト
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB
# A speed: "36.4 MiB/s".
rate = { $size }/秒
# How long a job has left, roughly.
duration-seconds = { $s } 秒
duration-minutes = { $m } 分
duration-hours = { $h } 時間 { $m } 分

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = テーマ: { $theme }
# Beside the theme in use now.
palette-current = 現在

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = 自動: UTF-8、それ以外は Windows のコード ページ
encoding-utf-8 = UTF-8
encoding-cp437 = DOS、米国 (437)
encoding-cp850 = DOS、西ヨーロッパ言語 (850)
encoding-cp852 = DOS、中央ヨーロッパ言語 (852)
encoding-cp866 = DOS、キリル言語 (866)
encoding-cp932 = 日本語、シフト JIS (932)
encoding-euc-jp = 日本語、EUC-JP
encoding-cp936 = 簡体字中国語、GBK (936)
encoding-gb18030 = 簡体字中国語、GB18030
encoding-cp950 = 繁体字中国語、Big5 (950)
encoding-cp949 = 韓国語 (949)
encoding-cp874 = タイ語 (874)
encoding-cp1250 = Windows、中央ヨーロッパ言語 (1250)
encoding-cp1251 = Windows、キリル言語 (1251)
encoding-cp1252 = Windows、西ヨーロッパ言語 (1252)
encoding-cp1253 = Windows、ギリシャ語 (1253)
encoding-cp1254 = Windows、トルコ語 (1254)
encoding-cp1255 = Windows、ヘブライ語 (1255)
encoding-cp1256 = Windows、アラビア語 (1256)
encoding-cp1257 = Windows、バルト言語 (1257)
encoding-cp1258 = Windows、ベトナム語 (1258)
encoding-koi8-r = キリル言語、KOI8-R
encoding-koi8-u = キリル言語、KOI8-U
encoding-iso-8859-1 = ラテン 1 (ISO 8859-1)
encoding-iso-8859-2 = ラテン 2 (ISO 8859-2)
encoding-iso-8859-5 = キリル言語 (ISO 8859-5)
encoding-iso-8859-7 = ギリシャ語 (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = { $name } を読み取れません: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count } 件のジョブが実行中です。キャンセルして終了しますか?
close-guard-close-question = { $count } 件のジョブが実行中です。キャンセルして閉じますか?
close-guard-quit = キャンセルして終了
close-guard-close = キャンセルして閉じる
close-guard-keep-working = 作業を続ける

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = { $name } を読み取り中
job-adding = { $name } を追加中
job-deleting = { $name } を削除中
job-exporting = { $name } をエクスポート中
job-making = { $name } を作成中

## Buttons many dialogs share.

dialog-done = 完了
dialog-cancel = キャンセル
dialog-close = 閉じる
dialog-browse = 参照…
dialog-dismiss = 閉じる

## A tab's name encoding.

encoding-as-settings = 設定どおり
encoding-hint = アーカイブが名前をバイト列として保存している場合 (UTF-8 フラグのない zip や tar) に使用します。名前が正しく表示されない場合は、別のエンコードを選択してください。
encoding-title = { $name } の名前のエンコード
encoding-read-as = 名前の読み取りに使うエンコード

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = オフ
recovery-amount-suggested = { $amount } (推奨)
# { $run } is a size: "31.2 MiB".
recovery-mends = 最大 { $places } か所の破損、または連続した { $run } を修復可能
recovery-mends-each-part = { $parts } 個のパートそれぞれで、最大 { $places } か所の破損、または連続した { $run } を修復可能
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = 最後の編集は対象外です: 回復データに対応していない BeeZip で { $size } が書き込まれました。
recovery-no-damage = 回復データの対象範囲に破損はありません。
recovery-damaged-own = 回復データ自体の { $count } か所が破損しています
recovery-damaged = { $count } か所 ({ $size }) が破損しています
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }。回復データで修復できます。
recovery-damage-too-much = { $where }。回復データで修復できる範囲 (最大 { $places } か所、または連続した { $run }) を超えています。

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = 回復データ自体の { $count } ブロック
repair-places = 破損した { $count } か所 ({ $size })
repair-places-and-own = { $places } と{ $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = { $name } をその場で修復し、{ $rebuilt } を再構築しました
repair-mended-into = { $name } を修復して { $out } に保存し、{ $rebuilt } を再構築しました
repair-couldnt-mend = { $name } を修復できませんでした
repair-unmendable-parts = 回復データで修復できる以上に破損した { $count } 個のパートは、そのままにしました
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = { $name } をバージョン { $version } まで切り詰めました: { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = { $name } をバージョン { $version } まで切り詰めました: { $before } → { $after }
repair-join = { $first }。{ $second }
repair-not-needed-checked = { $name } に修復は不要でした: 回復データで破損は見つかりません
repair-not-needed = { $name } に修復は不要でした

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = パスワード
slot-recovery-key = 回復キー
slot-public-key = 公開キー
slot-post-quantum-key = 耐量子公開キー
slot-rsa-certificate = RSA 証明書
slot-ec-p256 = EC 証明書またはこの PC (P-256)
slot-ec-p384 = EC 証明書 (P-384)
slot-security-key = セキュリティ キーまたは Windows Hello
way-windows-hello = Windows Hello
way-this-pc = この PC
way-security-key = セキュリティ キー
way-ec-p256 = EC 証明書 (P-256)

recipient-empty = 公開キーを貼り付けるか、連絡先の名前を入力してください。
recipient-private-key = これは秘密キーです。これを持っている人は誰でも、このキーで開けるものを開けます。代わりに公開キー (age1…) を貼り付けてください。
recipient-signing-key = これは署名キー (bzsig1…) です。署名の確認に使うもので、このキー宛てにアーカイブを暗号化することはできません。
recipient-unknown = 公開キー (age1… または age1pq1…) でも、連絡先の名前でもありません。
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (自分)

protection-only-here-this-pc = 「この PC」で開けるのは、このコンピューター上だけです。他の場所でも開けるように、パスワード、回復キー、セキュリティ キー、または他の人のキーも追加してください。
protection-only-here-hello = Windows Hello で開けるのは、このコンピューター上だけです。他の場所でも開けるように、パスワード、回復キー、セキュリティ キー、または他の人のキーも追加してください。
protection-only-here-both = 「この PC」と Windows Hello で開けるのは、このコンピューター上だけです。他の場所でも開けるように、パスワード、回復キー、セキュリティ キー、または他の人のキーも追加してください。
protection-others-could-forge = これを開ける人は誰でも、このパスワードで開けるアーカイブを作成することもできます。
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = 量子コンピューターに耐性があります: すべてのロック解除方法が耐量子です。
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
   *[other] 量子コンピューターに耐性がありません: { $names } は従来型のキーを使用しています。
}

recovery-key-length = 回復キーは 48 桁ですが、入力されたのは { $count } 桁です。
# { $digits } is the group as typed: "123456".
recovery-key-typo = グループ { $group } ({ $digits }) に入力ミスがあります。

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = 約 { $bits } ビット: 非常に弱く、すぐに推測されます。
strength-weak = 約 { $bits } ビット: 弱いです。ランダムな単語を 4 つ以上使う方が安全です。
strength-good = 約 { $bits } ビット: 良好です。
strength-strong = 約 { $bits } ビット: 強力です。

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }。

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Windows Projected File System を確認中
folders-turning-on-projfs = Windows Projected File System を有効化中
folders-extracting-into = { $name } をフォルダーに展開中
folders-opening-as = { $name } をフォルダーとして開いています
folders-opening = { $name } を開いています
folders-closing = { $name } を閉じています
folders-pick-title = フォルダーとして開く
folders-left-out-links = { $count } 個のリンク
folders-left-out-names = Windows で扱えない { $count } 個の名前
folders-left-out-unsafe = 安全でない { $count } 個のパス
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
   *[other] { $list } は表示されません
}
folders-open-already = 既に { $path } で開いています
folders-opened-copy = { $path } に展開したコピーです。「閉じる」で削除されます
folders-opened-in = 場所: { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }。{ $left }。
folders-open-as-copy = { $name } をコピーとして開いています
folders-open-as-folder = { $name } をフォルダーとして開いています
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $whose ->
    [added] 追加した { $count } 個のファイルを
    [changed] 変更した { $count } 個のファイルを
   *[both] 追加または変更した { $count } 個のファイルを
}
# { $subject } is the phrase above.
folders-added-put = { $subject } { $archive } に入れました
folders-added-moved = { $subject } { $folder } に移動しました
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = { $archive } に入れられなかったため、{ $subject } { $folder } に移動しました: { $why }
folders-added-deleted = { $subject }削除しました
folders-closed = { $name } を閉じました
# { $line } is what became of the files, from the phrases above.
folders-closed-line = { $name } を閉じました。{ $line }
folders-closed-unchanged = { $name } を閉じましたが、アーカイブは変更されませんでした
folders-added-question = { $whose ->
    [added] このフォルダーには、追加したファイルが { $count } 個あります。閉じると、フォルダーは削除されます。
    [changed] このフォルダーには、変更したファイルが { $count } 個あります。閉じると、フォルダーは削除されます。
   *[both] このフォルダーには、追加または変更したファイルが { $count } 個あります。閉じると、フォルダーは削除されます。
}
folders-item-changed = { $name } (変更済み)
folders-item-gone = { $name } (削除済み)
folders-close-title = フォルダーを閉じる
folders-none-open = フォルダーとして開いているアーカイブはありません。
# { $where } is a folder, or a list of them.
folders-cleaned-named = BeeZip または Windows が前回停止したときに { $name } が開いたままだったため、閉じました。追加または変更したファイルは { $where } にあります。
folders-cleaned-several = BeeZip または Windows が前回停止したときに { $count } 個のフォルダーが開いたままだったため、閉じました。追加または変更したファイルは { $where } にあります。
folders-cleaned-one = BeeZip または Windows が前回停止したときにフォルダーが開いたままだったため、閉じました。追加または変更したファイルは { $where } にあります。
folders-kept-title = 追加または変更したファイルを保持しました

job-extracting = { $name } を展開中
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = { $name } から { $what } を展開中
job-extracting-items-from = { $name } から { $count } 個の項目を展開中
job-measuring = { $name } を計測中

## Dragging files out of an archive into Explorer.

drag-failed = ドラッグでの取り出し
drag-changed-since-signed = 署名後に変更されているため、ファイルはドラッグで取り出せません。必要な場合は、ここから展開してください。
drag-too-big = サイズが { $size } あり、ドラッグで扱える { $cap } を超えています。すべて展開されるまでエクスプローラーが応答しなくなるため、代わりにここから展開してください。

## Unlocking an encrypted archive.

unlock-kept = BeeZip は、タブを閉じるまでこのアーカイブのロックを解除したままにします。入力した内容は保存しません。

job-opening = { $name } を開いています
# { $what } is a file in the archive { $name }.
job-updating-in = { $name } 内の { $what } を更新中

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = BeeZip 署名キー (ML-DSA-65 と Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = BeeZip が認識できないアルゴリズム
# Whom a signature is from, inside the lines below.
signer-you = { $name } (自分)
signer-expired = { $name } (証明書の有効期限切れ)
signer-revoked = { $name } (証明書は失効済み)
signer-unknown = 不明な署名者
signer-own-key = { $name } (自分の署名キー)
signer-certificate = { $subject } (証明書)
signatures-changed = 署名後に変更されています
signatures-unchecked = { $count ->
   *[other] 署名されていますが、署名を確認できませんでした
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = 署名者: { $signers }
signatures-signed-by-unchecked = 署名者: { $signers }。他の { $count } 件は確認できませんでした
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count } 件の署名も破棄されます。その後、自分のキー { $keys } で署名し直すよう BeeZip から提案されます。
signatures-dropped = { $count } 件の署名も破棄されます。署名し直せるのは署名者だけです。

keys-reading = キーを読み取り中
certificates-reading = 証明書を読み取り中
certificate-expired-warning = 証明書の有効期限が切れていますが、アーカイブを開くことはできます
certificate-untrusted-warning = システムはこの証明書を信頼していませんが、アーカイブを開くことはできます

## Changing an archive.

edit-earlier-version = 以前のバージョンは読み取り専用です。
edit-reading = アーカイブを読み取り中…
delete-question-one = { $archive } から { $name } を削除しますか?
delete-question = { $archive } から { $count } 個の項目を削除しますか?
rename-empty = 名前を空にすることはできません。
rename-separator = 名前に / や \ は使用できません。
rename-dots = 名前を { $name } にすることはできません。

## The Open dialog's file types.

filter-archives = アーカイブ
filter-all-files = すべてのファイル

## The main window.

app-not-archive = { $name } はアーカイブではありません
app-not-archive-pack = BeeZip で新しいアーカイブにまとめることができます。ウィンドウにドロップしてください。
app-open-title = アーカイブを開く
app-opening = 開いています
app-update-title = フォルダーから更新
app-recovery-data-title = 回復データの追加
app-recovery-data-not-now = 現在、{ $name } に回復データを追加することはできません。
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = 回復データを追加できるのは .bhive だけです。{ $name } は { $format } です。
app-still-reading = { $name } はまだ読み取り中です。
app-protection-title = 開けるユーザー
app-protection-earlier = { $name } は以前のバージョンです。アーカイブを開けるユーザーは、そのアーカイブ自体のタブで変更してください。
app-protection-not-encrypted = { $name } は暗号化された .bhive ではないため、変更するロック解除方法がありません。
app-sign-title = 署名
app-sign-not-now = 現在、{ $name } に署名することはできません。
app-sign-only-bhive = 署名できるのは .bhive だけです。{ $name } は { $format } です。
app-drop-cant-edit = { $name } は編集できません。ドロップすると、ファイルを新しいアーカイブにまとめます
app-drop-add = ドロップして { $name } に追加
app-drop-open = アーカイブをドロップすると開き、ファイルをドロップするとまとめます

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = アーカイブを開く…
palette-open-as-folder = アーカイブをフォルダーとして開く…
palette-new = 新しいアーカイブ…
palette-extract = { $name } を展開…
palette-test = { $name } をテスト
palette-open-folder = { $name } をフォルダーとして開く
palette-add-files = { $name } にファイルを追加…
palette-add-folder = { $name } にフォルダーを追加…
palette-update = フォルダーから { $name } を更新…
palette-rename = { $name } 内の名前を変更
palette-delete = 選択した項目を { $name } から削除
palette-convert = { $name } を変換…
palette-info = { $name } の情報
palette-encoding = { $name } の名前のエンコード…
palette-protection = { $name } を開けるユーザー…
palette-sign = { $name } に署名…
palette-recovery-data = { $name } に回復データを追加…
palette-repair = { $name } を修復…
palette-close = { $name } を閉じる
palette-bench = コーデックのベンチマーク…
palette-settings = 設定…
palette-about = BeeZip のバージョン情報

job-testing = { $name } をテスト中

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = { $name } にファイルを追加
browser-pick-folder-title = { $name } にフォルダーを追加
browser-test-damaged = { $name } は破損しています
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage }すべてのエントリは引き続き読み取れます。
browser-test-ok = { $name } は正常です
browser-test-checked = { $count } 個のエントリ、{ $size } を確認しました。
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = パス
browser-up = 1 つ上のフォルダー
browser-up-title = 1 つ上のフォルダー (Backspace)
browser-listing-cancelled = 一覧の取得はキャンセルされました。
browser-couldnt-open = { $name } を開けませんでした
browser-list-again = もう一度一覧を取得
browser-open-left = 残っている部分を開く
browser-open-left-hint = このアーカイブの末尾がありません。BeeZip は残っている部分のファイルを一覧表示して展開できます。
browser-opening = { $name } を開いています…
browser-extract-title = 展開 (Ctrl+E)
browser-extract-selected = { $count } 個の項目を展開
browser-extract-all = すべて展開
browser-test-title = アーカイブの整合性をテスト
browser-test = テスト
browser-open-folder = フォルダーとして開く
browser-open-folder-title = フォルダーとして開く: アーカイブのファイルがエクスプローラーに表示され、どのプログラムからも開けます
browser-info = アーカイブの情報
browser-add-files = ファイルの追加…
browser-add-folder = フォルダーの追加…
browser-update = フォルダーから更新…
browser-rename = 名前の変更
browser-rename-title = 名前の変更 (F2)
browser-delete = 削除
browser-delete-title = 削除 (Del)
browser-convert = 変換…
browser-convert-title = 別の形式に変換…
browser-sign = 署名…
browser-sign-title = 署名、または署名の削除…
browser-resize-tree = フォルダー ツリーのサイズを変更
browser-resize-preview = プレビューのサイズを変更
browser-items = { $count } 個の項目
browser-selected = { $count } 個の項目を選択
browser-version-of = バージョン { $version } / { $versions } (読み取り専用)
browser-version = バージョン { $version } (読み取り専用)
browser-cut-short = 最後の編集は途中で中断されました
browser-missing-volumes = 一部のボリュームがありません
browser-short-volumes = 一部のボリュームが途中で切れています
browser-incomplete = 不完全: 残っている部分を表示しています
# { $reason } is BeeZip's reason, in English.
browser-not-editable = 編集できません: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }、{ $size } (圧縮後 { $packed }){ $encrypted ->
    [yes] 、暗号化
   *[no] { "" }
}{ $solid ->
    [yes] 、ソリッド
   *[no] { "" }
}

job-listing = { $name } の一覧を取得中
job-compacting = { $name } を最適化中
job-repairing = { $name } を修復中
job-reading-versions = { $name } のバージョンを読み取り中

## An archive's info.

info-reading = 読み取り中…
info-format = 形式
info-version = バージョン
# After the version: "3 of 5, read-only".
info-read-only = 、読み取り専用
info-levels = レベル
info-entries = エントリ
info-entries-value = { $entries }: { $files } 個のファイル、{ $dirs } 個のフォルダー、{ $links } 個のリンク
info-size = サイズ
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size } (圧縮後 { $packed }、{ $ratio })
info-methods = 圧縮方式
info-encryption = 暗号化
# { $names } is yes when the names are encrypted too.
info-encryption-none = なし
info-encryption-some = 一部のエントリ{ $names ->
    [yes] 、名前も含む
   *[no] { "" }
}
info-encryption-all = すべてのエントリ{ $names ->
    [yes] 、名前も含む
   *[no] { "" }
}
info-solid = ソリッド
info-solid-blocks = { $solid ->
    [yes] はい
   *[no] いいえ
} ({ $count } ブロック)
info-yes = はい
info-no = いいえ
info-sfx = 自己解凍形式
info-volumes = ボリューム
info-missing-volumes = 見つからないボリューム
info-missing-volumes-hint = これらにバイトが一部でも含まれるファイルは展開できません。それ以外は展開できます。
info-short-volumes = 途中で切れたボリューム
info-short-volumes-hint = これらの末尾より後にバイトが一部でも含まれるファイルは展開できません。それ以外は展開できます。
info-locked = ロック
info-locked-value = はい (変更不可)
info-recovery-record = リカバリ レコード
info-comment = コメント
info-note = 注記

## A .bhive's versions, in its info.

versions-of = { $version } / { $versions }
versions-repair-question = { $name } を修復しますか?
versions-repair-body = このアーカイブの編集が途中で中断されました。BeeZip は、その編集前の状態である最後の完全なバージョン { $version } まで切り詰めます。その編集で書き込まれた内容は失われます。
versions-repair-body-size = このアーカイブの編集が途中で中断されました。BeeZip は、その編集前の状態である最後の完全なバージョン { $version } まで切り詰めます。その編集で書き込まれた内容 ({ $size }) は失われます。
versions-repair = 修復
versions-repair-button = 修復…
versions-cut-short = { $name } の編集が途中で中断されました。
versions-cut-short-shown = BeeZip は最後の完全なバージョン { $version } を表示しています。その後ろに編集が残した { $size } は切り捨てることができます。
versions-cut-short-shown-earlier = BeeZip は最後の完全なバージョン { $version } を表示しています。その後ろに編集が残した { $size } は切り捨てることができます。修復するには、アーカイブ自体のタブを開いてください。
versions-title = バージョン
versions-description = 編集するたびにファイルに追記され、その前のバージョンが保持されます。以前のバージョンは、アーカイブを最適化するまで読み取り専用で開けます。
versions-written = 書き込み日時
versions-signed = 署名
versions-open = 開く
versions-current = (現在)
versions-not-recorded = 記録なし
versions-shown-here = ここに表示中
versions-open-current = 現在のバージョンを開く
versions-open-version = バージョン { $version } を開く
versions-open-version-title = バージョン { $version } を読み取り専用でタブに開く
versions-earlier-use = 以前のバージョンの使用量
versions-compact = 最適化…
compact-title = { $name } を最適化しますか?
compact-description = BeeZip は、以前のバージョンだけが使用しているデータを除いて、アーカイブを書き直します。保持しないバージョンは、その後は開けなくなります。
compact-description-size = BeeZip は、以前のバージョンだけが使用しているデータ (1 つも保持しない場合は { $size }) を除いて、アーカイブを書き直します。保持しないバージョンは、その後は開けなくなります。
compact = 最適化
compact-keep = 保持する以前のバージョン
compact-keep-none = 現在のバージョンだけが残ります。
compact-keep-some = 現在のバージョンと、その前の { $count } 個のバージョンが残ります。
compact-recovery-own = 現在の回復データを保持: { $amount }
compact-recovery-none = なし (現在と同じ)
compact-recovery-off = オフ: 含めない
compact-recovery-off-hint = 最適化後のアーカイブには回復データがありません。
compact-recovery-own-hint = 最適化後のアーカイブ全体に対し、同じ量で 1 つのブロックを作成します。

## The tab strip.

tabs-label = 開いているアーカイブ
tabs-open = 開く
tabs-open-title = アーカイブを開く (Ctrl+O)
tabs-new = 新しいアーカイブ
tabs-new-title = 新しいアーカイブ (Ctrl+N)
tabs-commands = コマンド
tabs-commands-title = すべてのコマンド (Ctrl+K)

## The entry list's columns.

column-name = 名前
column-size = サイズ
column-packed = 圧縮サイズ
column-modified = 更新日時
column-method = 圧縮方式
column-crc = CRC
column-encrypted = 暗号化
column-name-sort = 名前で並べ替え
column-size-sort = サイズで並べ替え
column-packed-sort = 圧縮サイズで並べ替え
column-modified-sort = 更新日時で並べ替え
column-method-sort = 圧縮方式で並べ替え
column-crc-sort = CRC で並べ替え
column-encrypted-sort = 暗号化で並べ替え
# { $share } is a percentage: "36%".
entries-packed-share = 元のサイズの { $share }
entries-loading = 読み込み中

## The folder tree.

tree-label = フォルダー
tree-open = { $name } のサブフォルダーを表示
tree-close = { $name } のサブフォルダーを非表示
tree-failed = このフォルダーの一覧を取得できませんでした。

job-planning = { $name } の処理を計画中
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = 設定どおり: { $value }

## The extract dialog.

extract-title = { $name } を展開
extract = 展開
extract-to-title = 展開先
extract-show-plan = 計画を表示
extract-changed-since-signed = { $name } は署名後に変更されています。展開する内容は、署名者が作成したものと異なる可能性があります。
extract-anyway = それでも展開する
extract-destination = 展開先
extract-smart = 複数の項目が含まれている場合は、アーカイブと同じ名前のフォルダーに展開する
extract-all-entries = すべてのエントリ
extract-selected-none = 選択したエントリ (選択なし)
extract-selected = 選択したエントリ ({ $count })
extract-existing = 既存のファイル
extract-overwrite-ask = 毎回確認する
extract-overwrite-always = 置き換える
extract-overwrite-newer = アーカイブ内のファイルの方が新しい場合は置き換える
extract-overwrite-rename = 両方を保持する (新しいファイルの名前を変更)
extract-overwrite-never = スキップする
extract-password-hint = 暗号化されたエントリにのみ使用します。
extract-strip = 先頭のフォルダーを除去
extract-strip-hint = すべてのパスから、先頭のフォルダーをこの数だけ取り除きます。
extract-links = 展開先の内側にとどまるシンボリック リンクを作成する
extract-plan-empty = 展開されるものはありません。
extract-plan = { $count } 個のエントリが書き込まれます:
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (スキップ: { $why })

job-converting = { $name } を { $output } に変換中
job-creating = { $name } を作成中

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = なし
level-name-fast = 高速
level-name-balanced = バランス
level-name-high = 高
level-name-max = 最大
level-note-none = 圧縮なし
level-note-fast = zstd 3: 最も速い
level-note-balanced = zstd 6: 速くて小さい
level-note-high = LZMA2: より小さく、かなり遅い
level-note-max = LZMA2: 最も小さく、最も遅い
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } が最も速く、{ $max } が最も小さい
# { $value } is a level, or a level's name.
create-default = 既定値は { $value } です。
create-default-configured = 既定値は { $value } です (設定から)。
create-recovery-hint = アーカイブの破損した部分を「修復」でバイト単位まで正確に再構築できるようにします。
create-recovery-hint-off = アーカイブの破損した部分を「修復」でバイト単位まで正確に再構築できるようにします。既定はオフです。
create-recovery-hint-configured = アーカイブの破損した部分を「修復」でバイト単位まで正確に再構築できるようにします。既定値は { $amount } です (設定から)。
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (バージョン { $version })
convert-keep-ways = 開けるユーザーを維持する
convert-keep-ways-count = 開けるユーザーを維持する: { $count } 個のロック解除方法
create-no-inputs = まとめるファイルやフォルダーを追加してください。
create-no-output = 保存先を選択してください。
convert-drops-encryption-password = { $name } は暗号化されています。新しいアーカイブにパスワードを設定するか、エントリをパスワードなしで書き込んでください。
convert-drops-encryption-way = { $name } は暗号化されています。新しいアーカイブにロック解除方法を設定するか、エントリを暗号化せずに書き込んでください。
convert-drops-encryption-format = { $name } は暗号化されていますが、{ $format } は暗号化できません。エントリをパスワードなしで書き込むか、別の形式を選択してください。
create-weaker-zip = zip の暗号化では名前、サイズ、日付が読み取れるままになり、パスワードの推測も短時間で試せます。.bhive はすべてを隠し、推測 1 回ごとに時間がかかるようにします。
create-weaker-7z = 7z の暗号化では変更されたバイトを検出できず、パスワードの推測も比較的短時間で試せます。.bhive はすべてを隠し、推測 1 回ごとに時間がかかるようにします。
create-use-bhive = .bhive を使用
inputs-add-files-title = ファイルの追加
inputs-add-folders-title = フォルダーの追加
inputs-label = ファイルとフォルダー
inputs-list = 入力
inputs-empty = ファイルやフォルダーを追加するか、ここにドロップしてください。
inputs-remove = { $name } を一覧から削除
convert-title = { $name } を変換
convert = 変換
create = 作成
create-instead = ファイルは代わりに新しいアーカイブに入ります。
convert-source = 変換元
create-save-as = 保存先
create-level = レベル
create-solid = ファイルをまとめて圧縮する (小さくなりますが、1 つのファイルの読み取りが遅くなります)
create-threads-hint = 空の場合は構成ファイルの設定を使用します。0 はコアごとに 1 つです。
create-password-hint = 暗号化しない場合は空のままにします。
create-zipcrypto = ZipCrypto (弱い暗号化、古いツール用)
create-encrypt-names = ファイル名も暗号化する
convert-who-can-open = 開けるユーザー
convert-keeps-ways-hint = 新しいアーカイブは { $name } と同じ方法で開けます。後から「開けるユーザー」で変更できます。
convert-new-ways = 以下で選択する新しいロック解除方法
convert-decrypt = { $name } の暗号化されたエントリをパスワードなしで書き込む
convert-or-password = または、上で新しいアーカイブにパスワードを設定してください。
convert-or-way = または、上で新しいアーカイブにロック解除方法を設定してください。
convert-cant-encrypt = { $format } は暗号化できません。
create-volumes = ボリュームに分割
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = 100m、4g、700MB などのサイズです。1 つのファイルにする場合は空にします。
create-volumes-none = なし
create-exclude = 除外
create-exclude-hint = 1 行に 1 つのパターンを指定します (*.tmp、node_modules など)。

job-adding-to = { $name } に追加中
job-checking = { $name } を確認中
job-updating = { $name } を更新中

## Adding files to an archive.

edit-overwrite-ask = 毎回確認する
edit-overwrite-always = アーカイブ内のエントリを置き換える
edit-overwrite-newer = ファイルの方が新しい場合は置き換える
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = 両方を保持し、新しいファイルを「名前 (1)」として追加する
edit-overwrite-never = ファイルをスキップする
add-no-inputs = 追加するファイルやフォルダーを指定してください。
add-password-names = アーカイブのパスワードを入力してください。名前が暗号化されています。
add-password-new = 新しいファイルのパスワードを入力するか、暗号化しないようにしてください。
add-names-encrypted-hint = アーカイブの名前が暗号化されているため、新しいファイルにはアーカイブのパスワードが使用されます。
add-unencrypted-hint = 新しいファイルは、暗号化されたファイルと並んで、暗号化されずに追加されます。
add-encrypt = 新しいファイルを暗号化する
add-title = { $name } に追加
add = 追加
add-into = 追加先のフォルダー
add-into-hint = アーカイブ内のフォルダーです。空にすると最上位になります。存在しない場合は作成されます。
add-into-top = アーカイブの最上位
add-already-there = 既にある場合
add-already-there-hint = ファイルと同じパスのエントリがアーカイブにある場合です。
add-method-hint = 新しいファイルに使用します。
add-level-whole = アーカイブ全体がこのレベルで再圧縮されます。
add-level-own = アーカイブ自体のレベル ({ $level }) です。
add-protection = 保護
add-protection-hint = 新しいファイルも他のファイルと同様に暗号化され、同じロック解除方法で開けます。開けるユーザーを変更するには、「開けるユーザー」を使用します。
add-drops-signatures = 追加すると内容が変わるため、{ $count } 件の署名は破棄されます。ここで署名し直してください。
add-sign-hint = ファイルを追加した後で、アーカイブに署名します。

## Updating an archive from a folder.

update-title = フォルダーから { $name } を更新
update-no-folder = 更新元のフォルダーを選択してください。
update-nothing = 更新するものはありません。アーカイブはフォルダーと一致しています。
update-new = 新規
update-changed = 変更あり
update-unchanged = 変更なし
update-gone = 削除済み
update-description = 新しいファイルは追加され、変更されたファイルは置き換えられます。アーカイブのその他の部分は変更されません。
update = 更新
update-folder = フォルダー
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = このフォルダーのファイルは、「フォルダーの追加」と同じように、アーカイブ内の { $path }/ に格納されています。
update-folder-placeholder = ディスク上のフォルダー
update-into-hint = フォルダーの追加先だった、アーカイブ内のフォルダーです。空にすると最上位になります。
update-changes = 変更
update-remove = なくなったファイルをアーカイブから取り除く
update-content = 内容を比較する (低速)
update-content-hint = バイトが異なるファイルを、変更ありとみなします。
update-time-hint = サイズまたは更新日時が異なるファイルを、変更ありとみなします。
update-protection-hint = 新しいファイルも他のファイルと同様に暗号化され、同じロック解除方法で開けます。
update-drops-signatures = 更新すると内容が変わるため、{ $count } 件の署名は破棄されます。ここで署名し直してください。
update-sign-hint = 更新した後で、アーカイブに署名します。
update-plan = 変更される内容
update-checking = { $name } を確認中…
update-more = 他に { $count } 件の変更

job-deleting-from = { $name } から削除中
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = { $name } 内の { $what } の名前を変更中

sign-again-deleting = 削除したため、署名が破棄されました。署名し直しますか?
sign-again-renaming = 名前を変更したため、署名が破棄されました。署名し直しますか?
delete-cant-undo = この操作は元に戻せません。
rename-question = { $from } の名前を { $to } に変更しますか?
rename-new-name = { $name } の新しい名前

## A file opened from an archive and changed in its app.

changed-title = { $name } が変更されました
changed-question = { $name } 内のファイルを更新しますか?

## A program opened from an archive.

run-title = { $archive } の { $name } を実行しますか?
run-description = アーカイブ内のプログラムは、コンピューターに害を及ぼす可能性があります。ダウンロードしたファイルと同様に、Windows が事前にチェックします。
run = 実行

folders-list = 開いているフォルダー
folders-heading = フォルダーとして開いているアーカイブ
folders-copy-of = { $archive } のコピー
folders-open-name = { $name } を開く
folders-open-in-explorer = { $path } をエクスプローラーで開く
folders-open = 開く
folders-close-name = { $name } を閉じる
folders-close-hint = 閉じる: フォルダーは削除されます
folders-closing-busy = 閉じています…
folders-offer-title = { $name } をフォルダーとして開く
folders-offer-description = Windows では、オプション機能の Projected File System を使用して、アーカイブをフォルダーとして表示できます。有効にしますか? (Windows から許可を求められます。)
folders-extract-instead = 代わりに展開する
folders-turn-on = 有効にする
folders-offer-note = 「代わりに展開する」を選ぶと、アーカイブのコピーをフォルダーに作成します。ディスク領域を使用し、「閉じる」で削除されます。
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = 先に Windows を再起動する必要があります
folders-no-projfs-restart = Projected File System は有効になっており、Windows の再起動後にアーカイブをフォルダーとして表示できるようになります。代わりに、BeeZip で { $name } のコピーをフォルダーに展開することもできます。
folders-no-projfs-declined-title = Projected File System は有効になりませんでした
folders-no-projfs-declined = 有効にするための許可を Windows が得られませんでした。代わりに、BeeZip で { $name } のコピーをフォルダーに展開することもできます。
folders-no-projfs-unsupported-title = この Windows ではアーカイブをフォルダーとして表示できません
folders-no-projfs-unsupported = ここでは Projected File System を利用できません。代わりに、BeeZip で { $name } のコピーをフォルダーに展開することもできます。
folders-no-projfs-failed-title = Projected File System を使用できませんでした
folders-no-projfs-failed = 代わりに、BeeZip で { $name } のコピーをフォルダーに展開することもできます。
folders-copy-note = コピーはディスク領域を使用し、「閉じる」で削除されます。
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = アーカイブ
folders-move-title = { $name } のファイルの移動先
folders-close-question = { $name } を閉じますか?
folders-keep = 保持
folders-put = アーカイブに入れる
folders-move = 移動…
folders-your-files = 自分のファイル
folders-more = 他 { $count } 個
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
   *[other] 「保持」を選ぶと、フォルダーの隣にある「{ $folder }」に置かれます。「移動…」を選ぶと、指定したフォルダーに置かれます。
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
       *[other] 「アーカイブに入れる」を選ぶと、ファイルを { $archive } に入れ、フォルダーからなくなったものをアーカイブから取り除きます。
    }
   *[no] { $count ->
       *[other] 「アーカイブに入れる」を選ぶと、ファイルを { $archive } に入れます。
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = パスワードを設定しない場合は空のままにします。
password-hide = パスワードを非表示
password-show = パスワードを表示
password-suggest = パスワードを提案
password-suggest-hint = ランダムな 6 つの単語: 約 77 ビット
password-cost = 推測のコスト
password-cost-standard = 標準: 開くのに約 0.3 秒、1 GB のメモリが必要
password-cost-strong = 強力: 開くのに約 1 秒、2 GB のメモリが必要
filter-certificates = 証明書
filter-certificates-with-keys = キー付きの証明書
recipients-pick-title = 証明書宛てに暗号化
recipients-label = ユーザーとキー
recipients-hint = 他の人の公開キーまたは証明書宛てに暗号化します。相手は自分の秘密キーで開きます。
recipients-chips = 暗号化の宛先
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… または age1pq1…、または連絡先の名前
recipients-input = 公開キーまたは連絡先
recipients-add-contact = 連絡先を追加
recipients-add-contact-option = 連絡先を追加…
recipients-add-certificate = 証明書を追加
recipients-add-certificate-option = 証明書を追加…
certificate-file = 証明書ファイル…
protection-recovery-key = 回復キーを作成する: 他のすべての方法が使えないときに開ける 48 桁の数字で、表示されるのは 1 回だけです
protection-this-pc = この PC で開けるようにする: TPM 内のキーを使用し、キーが PC の外に出ることはありません
protection-pin = 「この PC」の PIN
protection-pin-placeholder = PIN (省略可能)
protection-pin-hint = TPM は PIN を推測から保護します。PIN がない場合、あなたのアカウントでこの PC にサインインしている人なら誰でも開けます。
protection-security-key = セキュリティ キーで開けるようにする: Windows からタッチを求められます
protection-windows-hello = Windows Hello で開けるようにする: 顔、指紋、または PIN を使用します (この PC のみ)
sign-with-pick-title = 証明書ファイルで署名
sign-with = 署名に使用
sign-with-hint = 署名は、作成者と、それ以降に内容が変更されていないことを示します。
sign-with-chips = 署名者
sign-with-none = 署名キーがありません。設定で作成してください
sign-with-dont = 署名しない
sign-with-add = 署名者を追加…

job-reading-who-can-open = { $name } を開けるユーザーを読み取り中
job-removing-way = { $name } のロック解除方法を削除中
job-adding-ways = { $name } にロック解除方法を追加中
job-new-key = { $name } の新しいキーを作成中

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = 新しいキーの作成
new-key-description = すべてのファイルが新しいキーで暗号化し直され、すべてのロック解除方法が再構築されます。古いキーを保持している人は、以降のバージョンを開けなくなります。
new-key-recipients = これらのユーザーのロック解除方法を再構築しますか? アーカイブには相手が誰かが記録されていますが、アーカイブのキーを持っていた人なら誰でも、その記録を変更できた可能性があります。各キーまたは証明書を確認してください。
new-key-recipients-list = 宛先
new-key-recipient-own = { $way }、自分のキー { $name }
new-key-recipient-contact = { $way }、連絡先 { $name }
new-key-certificate = ここでわかるのは、アーカイブに記録されている証明書のサブジェクトだけです。再構築する前に、証明書の所有者に確認してください。
new-key-password-hint = { $count ->
    [1] パスワードをもう一度入力するか、新しいパスワードを入力してください。古いパスワードは読み戻せません。空のままにすると、パスワードは削除されます。
   *[other] パスワードをもう一度入力するか、新しいパスワードを入力してください。古いパスワードは読み戻せません。現在のパスワードは { $count } 個ですが、新しいキーのパスワードは 1 つだけです。空のままにすると、パスワードは削除されます。
}
new-key-recovery-key = 回復キーは新しいものに置き換えられ、1 回だけ表示されます。古い回復キーは使えなくなります。
new-key-security-key = セキュリティ キーごとにタッチが必要です。
new-key-windows-hello = Windows Hello で、顔、指紋、または PIN が求められます。
new-key-this-pc = 「この PC」で PIN が求められる場合があります。
new-key-keep-portable = 別のコンピューターでも使えるロック解除方法を、少なくとも 1 つ残してください。
who-remove-question = { $name } から { $way } を削除しますか?
who-remove-body = この方法ではアーカイブを開けなくなります。ただし、以前にアーカイブを開いた人がキーを保持している可能性があります。新しいキーを作成すると、以降のバージョンからその人を締め出せます。
remove = 削除
who-title = { $name } を開けるユーザー
who-new-key-hint = すべてを新しいキーで暗号化し直す
who-new-key = 新しいキー…
who-add-to-archive = アーカイブに追加
who-add-way = ロック解除方法を追加…
who-reading = 読み取り中…
who-ways = ロック解除方法
who-your-key = (自分のキー { $name })
who-contact = (連絡先 { $name })
who-this-pc-only = この PC のみ。
who-post-quantum = 耐量子。
who-classic = 従来型: 量子コンピューターで開かれる可能性があります。
who-last-stays = 別のコンピューターで使える最後のロック解除方法は残ります
who-resists-quantum = 量子コンピューターに耐性があります: すべてのロック解除方法が耐量子です。
who-doesnt-resist-quantum = 量子コンピューターに耐性がありません: 一部のロック解除方法が従来型のキーを使用しています。
who-removing-note = ロック解除方法を削除しても、アクセス権を取り消したことにはなりません。以前にアーカイブを開いた人がキーを保持している可能性があります。新しいキーを作成すると、以降のバージョンからその人を締め出せます。
who-add-password = パスワードを追加
who-add-password-hint = パスワードを追加しない場合は空のままにします。

## Unlocking an encrypted .bhive.

unlock-use-security-key = セキュリティ キーまたは Windows Hello を使用
unlock-use-this-pc = この PC または証明書を使用
unlock-use-certificate = 証明書を使用
unlock-use-key = 自分のキーを使用
unlock-use-password = パスワードを使用
unlock-use-recovery-key = 回復キーを使用
unlock-note-security-key = Windows から、タッチ、PIN、または顔認証を求められます。
unlock-note-pin = Windows から PIN を求められる場合があります。
unlock-with-this-pc = この PC でロック解除
unlock-pin-warning = PIN を何度か間違えると、Windows は TPM を数時間ブロックします。確かでない場合は、別の方法で開いてください。
unlock = ロック解除
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: アーカイブは暗号化されています。
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = 開けませんでした: { $reason }
unlock-failed = 開けませんでした。もう一度試すか、別のロック解除方法を使用してください。
unlock-recovery-key-hint = 6 桁ずつ 8 グループ、合計 48 桁です。
unlock-here = このコンピューター上
unlock-elsewhere = その他のロック解除方法
unlock-not-here = { $way }: このコンピューター上にはありません
unlock-this-job = BeeZip は入力した内容をこのジョブにだけ使用し、保存することはありません。

job-signing = { $name } に署名中
job-removing-signatures = { $name } から署名を削除中

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = { $name } の BeeZip 回復キー
recovery-key-sheet-opens = 他のすべてのロック解除方法が使えないときに、{ $path } を開けます。
recovery-key-sheet-keep-away = これを持っている人は誰でもアーカイブを開けます。アーカイブとは別の、安全な場所に保管してください。
recovery-key-sheet-keep = これを持っている人は誰でもアーカイブを開けます。安全な場所に保管してください。
recovery-key-copied = コピーしました。他のものをコピーする前に、安全な場所に貼り付けてください。
recovery-key-no-clipboard = クリップボードにアクセスできませんでした。キーを選択してコピーしてください。
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } の回復キー.txt
recovery-key-saved = { $path } に保存しました。このファイルは、アーカイブの隣以外の場所に保管してください。
recovery-key-saving = 回復キーを保存中
recovery-key-printed = プリンターに送信しました。印刷したページは安全な場所に保管してください。
recovery-key-title = 回復キー
recovery-key-description = 他のすべてのロック解除方法が使えないときに、{ $name } を開けます。BeeZip はこれを今回だけ表示し、保存しません。
recovery-key-copy = コピー
recovery-key-save = 保存…
recovery-key-print = 印刷…
recovery-key-keep-hint = これを持っている人は誰でもアーカイブを開けます。紙に書き留めるか、パスワード マネージャーに入れて、アーカイブとは別に保管してください。
recovery-key-noted = 書き留めました

## Signing a .bhive.

sign-title = { $name } に署名
sign-description = 署名は、内容の作成者と、それ以降に何も変更されていないことを示します。開けるユーザーを変更しても署名は保持されますが、ファイルを変更すると署名は破棄されます。
sign = 署名
sign-its-signatures = このアーカイブの署名
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = { $signer } の署名を削除 ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = 既に署名に使われた自分のキー: { $names }。

job-adding-contact = { $name } を連絡先に追加中

## A .bhive's signatures.

signature-status-valid = 有効
signature-status-changed = 一致しません: 署名後にアーカイブが変更されています
signature-status-unknown-algorithm = 確認できませんでした: BeeZip が認識できないアルゴリズムです
signature-status-not-checked = 確認できませんでした
contact-added = { $name } が連絡先になりました
contact-added-body = 今後、この人の署名には名前が表示されます。
contact-adding = 連絡先を追加中
contact-name = 連絡先の名前
contact-name-placeholder = 名前
contact-add = 連絡先に追加
signature-check-certificate = システムはこの証明書を信頼していません。追加する前に、証明書のフィンガープリント { $fingerprint } を、電話や対面で署名者に確認してください。
signature-check-fingerprint = 追加する前に、フィンガープリントを電話や対面で署名者に確認してください。
signatures-title = { $name } の署名
signature-signed-by = 署名者
signature-certificate-for = 証明書の対象
signature-as-certificate-says = { $subject } (証明書の記載による)
signature-status = 状態
signature-known = 既知
signature-not-known = いいえ: 自分のキー、連絡先のキー、システムが信頼する証明書のいずれでもありません
signature-fingerprint = フィンガープリント
signature-certificate-fingerprint = 証明書のフィンガープリント
signature-issued-by = 発行者
signature-algorithm = アルゴリズム
signature-algorithm-post-quantum = { $name } (耐量子)
signature-signed-at = 署名日時
signature-claimed = { $time } (署名者の申告によるもので、証明されていません)
signature-note = 注記
# { $note } comes from the engine, in English.
signature-cant-add = 連絡先に追加できません: { $note }。
signature-untrusted = システムはこの証明書を信頼していません。署名された内容を信頼する前に、フィンガープリントを署名者に確認してください。
signature = 署名
signature-line-certificate-for = { $subject } の証明書
signature-details = 詳細…

job-adding-recovery-data = { $name } に回復データを追加中

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = { $name } は破損しているようです。回復データで修復できる可能性があります。
damage-looks-because = { $name } は破損しているようです: { $message }。回復データで修復できる可能性があります。
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line }{ $more }
damage-lost = 修復できない部分は失われます: { $message }。
damage-reads-in-full = すべてのエントリは、引き続き完全に読み取れます。
damage-uncovered = { $name } は、回復データの対象外の部分が破損しています。
damage-uncovered-because = { $name } は、回復データの対象外の部分が破損しています: { $message }。
damage = 破損
repair-button = 修復…
damage-has-recovery-data = 回復データがあるため、修復できる可能性があります。
recovery-remove-question = { $name } から回復データを削除しますか?
recovery-remove-body = BeeZip は、最適化と同じように、回復データを含めずにアーカイブを書き直します。その後は、アーカイブの破損を「修復」で修復できなくなります。
recovery-none = なし
recovery-add-button = 回復データを追加…
recovery-remove-hint = 回復データを含めずにアーカイブを書き直す
recovery-remove-button = 削除…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = { $mends }。{ $before } → { $after }。
recovery-added = { $name } に回復データを追加しました
recovery-add-title = { $name } に回復データを追加
recovery-add-description = 回復データがあると、アーカイブの破損した部分を「修復」でバイト単位まで正確に再構築できます。回復データはファイルの末尾に追加されるため、パスワードは不要で、署名は保持され、バージョンも増えません。
recovery-adding = 追加中…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = 現在、回復データがあります: { $line }。追加する回復データはアーカイブ全体を対象とします。既存の回復データは、アーカイブを最適化するまで残ります。
recovery-amount = 量
recovery-amount-hint = アーカイブのサイズに対する割合です。多いほど多くの破損を修復でき、その分だけファイルが大きくなります。

## Repairing a damaged .bhive.

repair-no-file = 書き込むファイルを選択してください。
repair-same-file = 別のファイルを選択するか、その場で修復してください。
repair-lost = 回復データで修復できる以上に破損した { $count } 個のパートは、そのままにしました。その部分にデータがあるファイルは読み取れません。
repair-cut-short = 編集が途中で中断されていたため、修復したアーカイブは最後の完全なバージョン { $version } まで切り詰めました ({ $before } → { $after })。
repair-nothing-mended = { $name } には修復できるものがありませんでした。
repair-nothing-needed = { $name } には修復が必要なものはありませんでした。
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = { $rebuilt } をバイト単位まで正確に再構築しました。
repair-mended-where-it-is = { $name } をその場で修復しました。
repair-title = { $name } を修復
repair-showing = 修復したアーカイブを表示しています
repair-open-it = 開く
repair-mended-archive-label = 修復したアーカイブ:
repair-description = BeeZip は回復データと照合してアーカイブをチェックし、破損した部分をバイト単位まで正確に再構築します。
repair-repairing = 修復中…
repair = 修復
repair-mended-archive = 修復したアーカイブ
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = 隣に { $name } として保存
repair-to-file = 別のファイルに保存
repair-the-mended-archive = 修復したアーカイブ
repair-in-place = { $name } をその場で上書き
repair-failing-disk = ディスクに障害がある場合は、別の場所に新しいファイルを作成する方が安全です。

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = キャンセルしました。書き込み途中のファイルは削除されました。
job-cancelled = キャンセルしました。
# A line in a job's copied log.
job-log-warning = 警告: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }。{ $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }。{ $more }
edit-would-change = { $name } の { $count } 個のエントリが変更されます
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {"、"}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"、"}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count } 個のファイルを追加
edit-replaced = { $count } 個のエントリを置換
edit-removed = { $count } 個のエントリを削除
edit-renamed = { $count } 個のエントリの名前を変更
# The last part was added files.
edit-done-to = { $name } に { $parts }
# The last part was replaced or renamed entries.
edit-done-in = { $name } で { $parts }
# The last part was removed entries.
edit-done-from = { $name } で { $parts }
edit-nothing = { $name } は何も変更されませんでした
edit-unchanged = { $count } 個のファイルは変更なし
edit-in-place = その場で保存
edit-copied = { $count } 個のエントリをそのままコピー
edit-recompressed = { $count } 個のエントリを再圧縮
edit-skipped = { $count } 個のファイルをスキップ
edit-unencrypted = { $count } 個の新しいファイルは暗号化なし
summary-volumes = { $count } 個のボリューム
summary-extract-would = { $count } 個のエントリが { $dest } に展開されます
summary-skipped = { $count } 個をスキップ
summary-renamed = { $count } 個の名前を変更
summary-extracted = { $count } 個のファイル ({ $size }) を { $dest } に展開しました
summary-create-would = { $count } 個のエントリが追加されます
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $what } を書き込みました: { $count } 個のファイル、{ $before } を { $after } に圧縮 ({ $ratio })
summary-tested = { $count ->
    [1] { $count } 個のエントリは正常です ({ $size } を読み取り)
   *[other] 全 { $count } 個のエントリが正常です ({ $size } を読み取り)
}
summary-versions = { $count } 個のバージョン
summary-versions-cut-short = { $count } 個のバージョン。最後の編集は途中で中断されました
summary-compacted = { $name } を最適化しました ({ $count } 個のバージョンを保持)
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = { $name } に回復データを追加しました: { $mends }
summary-convert-would = { $count } 個のエントリが書き込まれます
summary-converted = { $what } を書き込みました: { $count } 個のファイル、{ $before } → { $after }
summary-converted-left-out = { $text }。形式が保持できない { $count } 個のエントリは除外されました
summary-opened = { $path } を開きました
summary-wrote = { $path } を書き込みました
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count } 個のロック解除方法 (すべて耐量子)
    [some] { $count } 個のロック解除方法 (一部は従来型)
   *[none] { $count } 個のロック解除方法
}
summary-signatures = { $count ->
    [0] 現在、署名はありません
   *[other] 現在の署名: { $count } 件
}
summary-folders = { $count } 個のフォルダーが開いています
summary-projfs-on = Windows Projected File System: オン
summary-projfs-off = Windows Projected File System: オフ
summary-projfs-restart_needed = Windows Projected File System: Windows の再起動後にオン
summary-projfs-unsupported = Windows Projected File System: ここでは利用できません
summary-enabled-on = Windows Projected File System を有効にしました
summary-enabled-restart_needed = Windows Projected File System を有効にしました: Windows の再起動後に機能します
summary-enabled-declined = Windows Projected File System は有効になりませんでした: Windows が許可を得られませんでした
summary-key-made = { $name } ({ $fingerprint }) を作成しました
summary-key-added = { $name } ({ $fingerprint }) を追加しました
summary-key-deleted = { $name } を削除しました
summary-key-exported = キーをエクスポートしました
summary-keys = { $count } 個のキー
summary-certificates = { $count } 個の証明書
job-no-clipboard = クリップボードにアクセスできませんでした
job-no-clipboard-body = 代わりに、ジョブのテキストを選択してコピーしてください。
job-copy-hint = ジョブのタイトル、結果、ログをコピー
job-copied = コピーしました
job-progress-bytes = { $done } / { $total }
job-progress-entries = { $done } / { $count } 個のエントリ
job-progress-entries-done = { $count } 個のエントリ
job-not-done = 未完了
job-hide-log = ログを非表示
job-log = ログ ({ $count })
job-show-report = レポートを表示
job-log-label = { $title }: ログ
job-log-more = 他に { $count } 行あります。「コピー」でログ全体をコピーできます。
jobs-none = ジョブはありません
jobs-finished = { $count } 件の完了したジョブ
jobs-running = { $count } 件のジョブを実行中
jobs = ジョブ
jobs-resize = ジョブのサイズを変更
jobs-clear = 完了したジョブをクリア
jobs-hide = 非表示
jobs-show = 表示
jobs-list = ジョブの一覧

## The report of an extraction that met unsafe entries.

report-title = 格納されたとおりに展開されなかったエントリ
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = スキップ ({ $count })
report-renamed = 名前を変更 ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = →
report-empty = レポートは空です。

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line }何も書き込まれませんでした。修復できない部分は失われますが、展開すれば、破損の影響を受けないファイルはすべて取り出せます。
job-window-not-extracted = 展開されませんでした: 署名後に変更されています。
job-window-changed-title = { $name } は署名後に変更されています
job-window-dont-extract = 展開しない
job-window-extract-anyway = それでも展開する
job-window-changed-warning = 展開する内容は、署名者が作成したものと異なる可能性があります。
job-window-already-there = { $name } は既に存在します
job-window-skip = スキップ
job-window-keep-both = 両方を保持
job-window-replace = 置き換える
job-window-add-to-it = このアーカイブに追加
job-window-add-to-it-hint = 「このアーカイブに追加」を選ぶと、そのアーカイブにファイルを追加します。既に含まれているファイルについては確認します。
job-window-keep-both-hint = 「両方を保持」を選ぶと、その隣に { $name } を書き込みます。
# How long a job has left: "2 min left".
job-time-left = 残り { $time }
job-window-open-folder = フォルダーを開く
job-window-skipped = スキップしました: アーカイブは変更されていません。
job-window-done = 完了
job-window-cancelled = キャンセルしました
job-window-failed = { $title }: 失敗しました
job-window-some-failed = 完了しましたが、{ $count } 件中 { $failed } 件が失敗しました
# Which step runs: "2 of 3".
job-window-position = { $position } / { $count }
job-window-results = 結果

## Password and overwrite prompts.

password-needed = パスワードが必要です
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: 「{ $name }」は暗号化されています。
password-this-job = BeeZip はこのパスワードをこのジョブにだけ使用し、保存することはありません。
overwrite-Replace = 置き換える
overwrite-ReplaceAll = すべて置き換える
overwrite-Skip = スキップ
overwrite-SkipAll = すべてスキップ
overwrite-Rename = 両方を保持
overwrite-already-in = { $name } は既に { $archive } 内にあります
overwrite-exists = この名前のファイルは既に存在します
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = 「置き換える」は新しいファイルで置き換えます。「両方を保持」は「名前 (1).txt」のような新しい名前で追加します。
overwrite-extracting-hint = 「両方を保持」は「名前 (1).txt」のような新しい名前で展開します。

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = すべて
bench-cell-all-threads = { $cell }、全スレッド
bench-cell-threads = { $cell }、{ $count } スレッド
bench-mbps = { $speed } MB/秒
bench-seconds = { $seconds } 秒
bench-speed-across = 表示する速度
bench-compression-speed = 圧縮速度
bench-decompression-speed = 展開速度
bench-codecs = コーデック
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 スレッド · ■ 複数スレッド · ◆ 全スレッド
bench-empty = 各セルは、完了するとここに表示されます。
bench-axis-compression = 圧縮速度、MB/秒 (対数目盛)
bench-axis-decompression = 展開速度、MB/秒 (対数目盛)
bench-axis-size = 圧縮後のサイズ (小さいほど上)
bench-tip-size = サイズの { $percent } ({ $size })
bench-tip-compressing = 圧縮: { $speed }、メモリ { $memory }
bench-tip-decompressing = 展開: { $speed }、メモリ { $memory }
bench-results = ベンチマークの結果
bench-codec = コーデック
bench-compressing = 圧縮
bench-decompressing = 展開
bench-memory-compressing = 圧縮時のメモリ
bench-memory-decompressing = 展開時のメモリ
bench-time = 時間
# { $error } comes from the engine, in English.
bench-cell-failed = 失敗: { $error }
bench-grid-default = 一般的なコーデックとレベル (約 10 秒)
bench-grid-full = すべてのコーデックのすべてのレベル (数分)
bench-grid-threads = 1、4、全スレッドでの zstd と xz (64 MB、約 1 分)
bench = ベンチマーク
bench-pick-title = ファイルでベンチマーク
bench-description = 各コーデックが、メモリ内でサンプルを圧縮および展開します。何も書き込まれません。
bench-sample = サンプル
bench-sample-own = BeeZip 独自: テキスト、JSON、コード、バイナリ テーブル、ランダムなバイトからなる 8 MB
bench-sample-file = ファイル (全体から 16 個のスライスを読み取り)
bench-file = ファイル
bench-cells-label = セル
bench-cancelled = { $cells } セル、{ $secs } 秒の時点でキャンセルしました。
bench-done = { $cpus } 個の論理 CPU で、{ $cells } セルを { $secs } 秒で実行しました。
bench-failed = { $count } 件が失敗しました。
bench-cell-of = セル { $cell } / { $count }: { $current }
bench-preparing = サンプルを準備中…

## About BeeZip, and the update banner.

about-notices-failed = 通知を読み込めませんでした。THIRD_PARTY_NOTICES.md は BeeZip.exe と同じ場所にあります。
about-loading = 読み込み中…
about-checking = 確認中…
about-up-to-date = BeeZip { $version } は最新バージョンです。
about-available-download = BeeZip { $version } を利用できます。タブの下のバナーからダウンロードできます。
about-available-install = BeeZip { $version } を利用できます。タブの下のバナーからインストールできます。
about-store = この BeeZip は Microsoft Store によって最新の状態に保たれます。
about-check = 更新を確認
about-update-check = 更新の確認
about-title = BeeZip のバージョン情報
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }、{ $platform }、{ $profile } ビルド。
about-version-commit = BeeZip { $version }、{ $platform }、{ $profile } ビルド、コミット { $commit }。
about-license = MIT または Apache-2.0 (いずれかを選択) の下でライセンスされています。
about-formats = 形式
about-read = 読み取り
about-encrypt = 暗号化
about-codecs = コーデック: { $codecs }。どの形式もボリュームに分割でき (「a.zip.001」…)、分割アーカイブはどのパートからでも開けます。
about-notices = サードパーティの通知
update-downloading-share = ダウンロード中… { $share }
update-downloading = ダウンロード中…
update-waiting = { $count } 件のジョブの完了を待っています…
update-installing = インストール中です。BeeZip は再起動します…
update-available = BeeZip { $version } を利用できます。
update-whats-new = 新機能
update-download = ダウンロード
update-when-jobs-finish = ジョブの完了後に更新
update-and-restart = 更新して再起動

## Copy as CLI.

cli-no-clipboard = クリップボードにアクセスできませんでした。上の行を選択してコピーしてください。
cli-copy-hint = 同じ処理を行う beezip コマンドをコピー
cli-copy = CLI としてコピー
cli-password-left-out = パスワードは含まれていません。コマンドの実行時に入力を求められます。

## The preview pane.

preview-too-big = この画像は 16 MB を超えているため、プレビューできません。展開してから開いてください。
preview-cancelled = プレビューはキャンセルされました。
preview-first-64k = 最初の 64 KB を表示しています。
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = UTF-8 ではないバイトがあり、� と表示されています。
preview-load-more = さらに読み込む
preview-sha256-no-clipboard = 代わりに、SHA-256 を選択してコピーしてください。
preview-copy-sha256 = SHA-256 をコピー
preview-copy-sha256-hint = ファイルの SHA-256 をコピー
preview-select = プレビューするファイルを選択してください。
preview-solid = このアーカイブはソリッドです。ファイルをプレビューするには、同じブロック内でそのファイルより前に格納されているものをすべてデコードするため、時間がかかる場合があります。
preview-files = ファイルをプレビュー

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = コマンド
palette-placeholder = コマンドまたは操作を入力…
palette-no-match = 一致するコマンドはありません。
# The list of what matches what was typed, for screen readers.
palette-matches = 候補
form-no-arguments = このコマンドには引数がありません。
form-choose = 選択…
form-default = 既定
form-one-per-line = 1 行に 1 つ

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (ダブルクリックで既定の幅に戻ります)
splitter-hint-height = { $label } (ダブルクリックで既定の高さに戻ります)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = アーカイブを開く (耐量子、age1pq1…)
key-kind-classic = アーカイブを開く (従来型、age1…、古い age ツール用)
key-kind-signing = アーカイブに署名する (bzsig1…)
key-kind-short-post-quantum = アーカイブを開く (耐量子)
key-kind-short-classic = アーカイブを開く (従来型)
key-kind-short-signing = アーカイブに署名する
key-kind-short-certificate = 証明書
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }、発行者: { $issuer }
contact-certificate-self = { $who }、自己署名
contact-certificate-until = { $text }、有効期限 { $day }
contact-certificate-expired = { $text }、{ $day } に期限切れ
keys-sealed-windows = 秘密キーは Windows によってこのアカウント用に暗号化して保管され、バックアップしない限り、この PC の外に出ることはありません。
keys-sealed-macos = 秘密キーはログインキーチェーンに保管され、バックアップしない限り、この Mac の外に出ることはありません。
keys-sealed-other = 秘密キーは、age や ssh と同じように、自分だけが読み取れるファイルに保管されます。
keys-no-clipboard-body = ウィンドウをクリックして、もう一度お試しください。
keys-backup-title = { $name } のバックアップ
keys-backup-description = これを持っている人は誰でも、このキーで開けるものを開いたり、あなたとして署名したりできます。オフラインの安全な場所に保管してください。
keys-private-copied = 秘密キーをコピーしました
keys-certificate-copied = { $name } の証明書をコピーしました
keys-public-copied = { $name } の公開キーをコピーしました
keys-show-private-question = { $name } の秘密キーを表示しますか?
keys-show-private-body = { $signing ->
    [yes] これを持っている人は誰でも、このキーで開けるものを開いたり、あなたとして署名したりできます。
   *[no] これを持っている人は誰でも、このキーで開けるものを開けます。
}
keys-show-it = 表示する
keys-delete-own-signing = このキーで署名できなくなります。
keys-delete-own = このキーでしか開けないアーカイブは、開けなくなります。
keys-delete-contact = アーカイブを作成するときに、このキーは候補に表示されなくなります。
keys-delete-question = { $name } を削除しますか?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }、{ $date } に追加
# { $reason } comes from the system, in English.
keys-refused = 署名は識別できますが、このキー宛てにアーカイブを暗号化することはできません: { $reason }
keys-copy-certificate = { $name } の証明書をコピー
keys-copy-public = { $name } の公開キーをコピー
keys-copy-certificate-hint = 証明書をコピー (PEM)
keys-copy-public-hint = 共有用に公開キーをコピー
keys-backup-hint = バックアップ用に秘密キーを表示
keys-backup = バックアップ…
keys-delete-name = { $name } を削除
keys-ready = { $name } の準備ができました
keys-ready-signing = 「署名に使用」で選択してください。
keys-ready-share = 公開キーを共有すると、他の人があなた宛てに暗号化できるようになります。
keys-make = キーを作成
keys-name-placeholder = 名前 (例: 仕事用)
keys-what-for = 用途
keys-make-button = 作成
keys-add = キーまたは証明書を追加
filter-keys-certificates = キーと証明書
keys-one-of-yours = { $name } は自分のキーです
keys-add-hint = 公開キー (age1…、age1pq1…、bzsig1…) または他の人の証明書 (.cer、.crt、.der、.pem) は連絡先になります。秘密キーは自分のキーになります。
keys-whose = 所有者
keys-paste-instead = 代わりに貼り付ける
keys-key = キー
keys-paste-placeholder = ここにキーまたは証明書を貼り付けます
keys-from-file = ファイルから…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = 暗号化の宛先と署名に使用可能
certificate-can-encrypt = 暗号化の宛先に使用可能
certificate-can-sign = 署名に使用可能
certificate-cant = 使用不可
certificate-key-software = 秘密キーはここにあります
certificate-key-smart-card = 秘密キーはスマート カードにあります
certificate-key-tpm = 秘密キーは TPM にあります
certificate-key-file = 秘密キーはファイルにあります
certificate-no-key = ここに秘密キーはありません
certificate-untrusted = システムに信頼されていません
certificate-expired = 期限切れ
certificates-list-failed = 証明書を一覧表示できませんでした: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = 「個人」と「ほかの人」に、暗号化や署名に使える証明書はありません。
certificates-none-macos = キーチェーンに、暗号化や署名に使える証明書はありません。
certificates-none-other = Linux では、証明書はファイルから読み込みます。「ユーザーとキー」で選択してください。
certificates-title = 証明書
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = 発行者: { $issuer }、{ $algorithm }、有効期限 { $date }
certificate-line-store = 発行者: { $issuer }、{ $algorithm }、有効期限 { $date }、ストア: { $store }
certificate-store-other-people = ほかの人
certificate-store-personal = 個人
certificate-cant-encrypt = 暗号化できません: { $reason }
keys-yours = 自分のキー
# { $sealed } says where the private keys are kept.
keys-yours-description = アーカイブの暗号化の宛先にできるキーと、アーカイブに署名するキーです。{ $sealed }
keys-list-failed = キーを一覧表示できませんでした: { $error }
keys-none = キーはまだありません。
keys-contacts = 連絡先
keys-contacts-description = 他の人の公開キーと証明書を名前付きで保存し、暗号化の宛先にしたり、署名した人を識別したりします。
keys-no-contacts = 連絡先はまだありません。
certificates-description = システムにある証明書のうち、アーカイブの暗号化や署名に使えるものです。

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = 「..」で上の階層に出るパス
skip-reason-outside-dest = 展開先の外を指すパス
skip-reason-links-disabled = リンクの作成がオフ
skip-reason-link-outside = 展開先の外を指すリンク
skip-reason-link-target-missing = リンク先が存在しない
skip-reason-invalid-path = 無効なパス
skip-reason-unsupported = 未対応
skip-reason-unreadable = 読み取り不可
skip-reason-exists = 既に存在する
skip-reason-not-newer = 既存のファイルが同じか新しい
skip-reason-blocked = ブロックされた
skip-reason-link-failed = リンクの作成に失敗
