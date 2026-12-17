# BeeZip's app, in Turkish (tr).
# Translated by Claude (AI). Corrections welcome: edit this file and open a pull request (CONTRIBUTING.md, Translations).
#
# Each phrase is `id = text`. A `{ $name }` is a value BeeZip fills in: keep it, and write the
# words around it. Plurals are `{ $count -> … }`, with a variant for each of your language's
# plural categories (one, few, many, other) and `*` on the one used otherwise.
# Ids are grouped by where they show: `welcome-`, `settings-`, `error-`. When a phrase's
# meaning changes, it gets a new id, so no translation keeps an old meaning.

## Glossary (tr): the words this translation uses throughout.
# archive → arşiv
# entry → öğe (a file, folder or link in an archive)
# item (a file or folder, as Explorer counts them) → öğe
# file → dosya
# folder → klasör
# extract → ayıklamak (as Explorer's "Tümünü ayıkla"); extracting → ayıklanıyor
# compress → sıkıştırmak; packed (size) → sıkıştırılmış
# decompress → açmak (decompression → açma)
# add → eklemek
# open → açmak
# test → test etmek
# check → denetlemek (as Windows' "Güncelleştirmeleri denetle")
# convert → dönüştürmek
# repair → onarmak (the command: Onar)
# mend → onarmak; mended → onarılmış, onarılan
# rebuild (damaged parts) → yeniden oluşturmak
# recovery data → kurtarma verileri
# recovery key → kurtarma anahtarı (as BitLocker's)
# password → parola
# key → anahtar
# public key → ortak anahtar
# private key → özel anahtar
# signing key → imzalama anahtarı
# contact → kişi (contacts → kişiler)
# certificate → sertifika
# certificate's subject → konu
# fingerprint → parmak izi
# issued by → veren
# signature / sign → imza / imzalamak
# signer → imzalayan
# encrypt / encrypted → şifrelemek / şifrelenmiş
# unlock → kilidini açmak (button: Kilidi aç)
# way in → açma yöntemi (ways in → açma yöntemleri)
# post-quantum / classic → kuantum sonrası / klasik
# overwrite → üzerine yazmak; replace → değiştirmek
# skip → atlamak
# keep (a file, both files) → tutmak ("İkisini de tut")
# job → iş (job window → iş penceresi; jobs panel → İşler)
# version → sürüm ("Sürüm 3", "3. sürüm")
# compact → küçültmek
# cut short (an edit) → yarıda kesilmek
# cut back (to a version) → geri almak ("3. sürüme geri alındı")
# in place → yerinde
# damaged / damage → hasarlı / hasar
# settings → ayarlar (Windows' Settings → Ayarlar)
# preview → önizleme
# preview pane → önizleme bölmesi
# right-click menu → sağ tıklama menüsü
# Explorer → Dosya Gezgini
# open as a folder → klasör olarak açmak
# put in archive → arşive koymak
# mark of the web → indirme işareti (Mark of the Web)
# volume, part (of a split archive) → parça
# compression level → sıkıştırma düzeyi, düzey
# solid → katı
# thread → iş parçacığı
# tab → sekme
# benchmark → kıyaslama
# update (an archive, BeeZip) → güncelleştirmek
# This PC → Bu bilgisayar
# security key → güvenlik anahtarı
# Projected File System → Windows Projected File System (kept as Windows' feature name)
# sizes → bayt, KB, MB, GB, TB, PB, as Turkish Explorer shows them; seconds → sn, minutes → dk
# Ctrl, Del, Backspace → Ctrl, Del, Backspace (as Turkish keyboards label them)
# Address: "siz", as Windows 11 in Turkish ("Seçin", "dosyalarınız"); buttons and commands in
# the bare imperative ("Ayıkla", "Aç"). A suffix never follows a `{ $name }` or a number:
# "{ $name } arşivine", "{ $version }. sürüm". Numbers take the singular: "3 dosya".

## Errors (docs/M19.md §3.3). In a language other than English, an error without a phrase of
## its own shows its code's sentence, with BeeZip's English message as the detail.

error-with-detail = { $text } ({ $detail })
error-NotFound = BeeZip bunu bulamadı.
error-UnsupportedFormat = BeeZip bu dosya türünü açamıyor.
error-UnsupportedOperation = BeeZip bu arşivle bunu yapamıyor.
error-PasswordRequired = Parola gerekiyor.
error-WrongPassword = Parola yanlış.
error-Corrupt = Arşiv hasarlı.
error-OutsideSandbox = Bu, BeeZip'in burada yazabileceği klasörlerin dışında.
error-KeyRequired = Şifrelenmiş ve burada onu açabilecek hiçbir şey yok.
error-SignatureRequired = Olması gereken imzalayan tarafından imzalanmamış.
error-Conflict = Orada zaten bir şey var.
error-LimitExceeded = BeeZip'in sınırlarından birini aşıyor.
error-Cancelled = İptal edildi.
error-BackendUnavailable = BeeZip'in bunun için ihtiyaç duyduğu bir şey kullanılamıyor.
error-Io = Bir dosya okunamadı veya yazılamadı.
error-Unsafe = Bazı öğeler dışarıda bırakıldı: bunları ayıklamak güvenli değildi.
error-InvalidArgs = BeeZip'ten yapamayacağı bir şey istendi.
error-Internal = BeeZip'te bir sorun oluştu.

## Errors with phrases of their own, which BeeZip's commands give. Values in English come
## from BeeZip as they are: what's wrong with an entry, a reason, a path.

# { $what } is the first damaged entry and what's wrong with it, in English.
error-test-damaged = { $count ->
    [one] { $count } hasarlı öğe ({ $what })
   *[other] { $count } hasarlı öğe ({ $what })
}
error-already-exists = `{ $path }` zaten var
# { $dest } is the folder the files went to.
error-unsafe-skipped = { $count ->
    [one] { $count } güvenli olmayan öğe atlandı
   *[other] { $count } güvenli olmayan öğe atlandı
}; { $files ->
    [one] { $files } dosya { $dest } konumuna ayıklandı
   *[other] { $files } dosya { $dest } konumuna ayıklandı
}
# { $why } is BeeZip's name for the reason, in English: traversal, link-outside, exists…
error-not-extracted = `{ $entry }` ayıklanmadı: { $why }

## What a .bhive's recovery data adds to an error about damage. { $error } is what the error
## said before, without a full stop; { $command } is the command that repairs the archive, as
## typed (keep it as it is); { $size } and { $run } are sizes ("480.0 KiB"); { $places } is how
## many places are damaged, and { $most } how many the recovery data mends.

error-recovery-may-mend = { $error }. Arşivde kurtarma verileri var; bunlar arşivi onarabilir: { $command }
error-recovery-mends = { $error }. Arşiv { $places ->
    [one] { $places } yerde
   *[other] { $places } yerde
} hasarlı ({ $size }) ve kurtarma verileri onu onarabilir: { $command }
error-recovery-mends-itself = { $error }. Kurtarma verilerinin kendisi { $places ->
    [one] { $places } yerde
   *[other] { $places } yerde
} hasarlı ve kurtarma verileri bunu onarabilir: { $command }
error-recovery-too-much = { $error }. Arşiv { $places ->
    [one] { $places } yerde
   *[other] { $places } yerde
} hasarlı ({ $size }); bu, kurtarma verilerinin onarabileceğinden fazla (en çok { $most } yer veya art arda { $run }), bu yüzden onaramaz
error-recovery-too-much-itself = { $error }. Kurtarma verilerinin kendisi { $places ->
    [one] { $places } yerde
   *[other] { $places } yerde
} hasarlı; bu, kurtarma verilerinin onarabileceğinden fazla (en çok { $most } yer veya art arda { $run }), bu yüzden onaramaz
error-recovery-no-damage = { $error }. Kurtarma verileri, kapsadığı kısımda hasar bulmuyor; bu yüzden bunu onaramaz

## The welcome screen, shown with no archive open.

welcome-drop-here = Dosyaları buraya bırakın
welcome-drop-to-open = Açmak için bırakın
welcome-intro = Göz atmak için bir arşivi, yeni bir arşive paketlemek için dosya ve klasörleri bırakın. BeeZip; zip, 7z, RAR, tar ve sıkıştırılmış dosyaları, bölünmüş arşivler dahil okur.
welcome-open = Arşiv aç…
welcome-open-as-folder = Klasör olarak aç…
welcome-open-as-folder-title = Bir arşivi, her programın kullanabileceği bir klasör olarak göster
welcome-new = Yeni arşiv…
welcome-settings = Ayarlar
# Name the keys as keyboards in your language label them (German: Strg+K).
welcome-palette = Ctrl+K tüm komutları listeler.

## The welcome screen's card, once, and Settings' Opening archives: which app opens archives.

default-app-title = Arşivler BeeZip ile açılsın mı?
default-app-choose = BeeZip'i seç…
default-app-not-now = Şimdi değil
default-app-close = Kapat
# Windows' own names for its Settings pages, as Windows shows them in your language.
default-app-windows-page = Windows, kullandığınız her tür için BeeZip'i Ayarlar'daki BeeZip sayfasında seçmenize olanak tanır.
default-app-windows-settings = Windows, kullandığınız her tür için BeeZip'i Ayarlar → Uygulamalar → Varsayılan uygulamalar bölümünde seçmenize olanak tanır.
default-app-other = BeeZip; zip, 7z, tar ve okuyabildiği diğer arşivler için kullanılan uygulama olur.
default-app-macos = BeeZip; zip, 7z, tar ve okuyabildiği diğer arşivler için kullanılan uygulama olur. macOS sizden onay isteyebilir.
default-app-choosing = BeeZip seçiliyor
default-app-another = Başka bir uygulama

opening-title = Arşivleri açma
opening-description = { $platform ->
    [windows] Dosya Gezgini'nin her arşiv türünü açarken kullandığı uygulama.
    [macos] Finder'ın her arşiv türünü açarken kullandığı uygulama.
   *[other] Dosya yöneticinizin her arşiv türünü açarken kullandığı uygulama.
}
opening-now = Şu anda
opening-checking = Denetleniyor…
opening-check-failed = Denetlenemedi: { $error }
opening-unknown = Sistem, her türü hangi uygulamanın açtığını belirtmiyor.
opening-windows-asks = Windows sorar
opening-no-app = Uygulama yok
# Names BeeZip gives another copy of itself that opens a type, in place of the system's: the
# Store's BeeZip, or another copy (with the folder it's in, on Windows and macOS).
opening-store-copy = Microsoft Store'dan BeeZip
opening-copy-in = BeeZip (konum: { $folder })
opening-another-copy = BeeZip'in başka bir kopyası
opening-no-types = Henüz tür yok
opening-not-installed = BeeZip'in bu kopyası yüklü değil, bu yüzden dosya türlerine dokunmuyor.
opening-default-apps = Varsayılan uygulamalar
opening-default-apps-title = BeeZip'in Windows Ayarları'ndaki sayfası; her tür için onu burada seçersiniz
opening-with-beezip = Arşivleri BeeZip ile aç

## Settings. A `$platform` is windows, macos or linux.

settings-title = Ayarlar
settings-description = Değişiklikler, siz yaptıkça kaydedilir.
settings-created-later = (bir ayarı değiştirdiğinizde oluşturulur)
settings-open-config = config.toml dosyasını aç
settings-opening-config = config.toml açılıyor
settings-show-in-folder = Klasörde göster
settings-showing-config = config.toml gösteriliyor
settings-done = Bitti
settings-load-failed = Ayarlar okunamadı: { $error }
settings-config-broken = config.toml kullanılamıyor; bu yüzden BeeZip, dosya düzeltilene kadar varsayılanları kullanıyor. Dosya hâlâ geçerli bir TOML ise burada bir ayarı değiştirmek dosyayı düzeltir.
settings-paths-none = Yok

settings-appearance = Görünüm
settings-theme = Tema
settings-theme-hint = { $platform ->
    [macos] Sistem, açık veya koyu mod için macOS ayarını izler.
    [linux] Sistem, açık veya koyu mod için sistemin ayarını izler.
   *[windows] Sistem, açık veya koyu mod için Windows ayarını izler.
}
theme-system = Sistem
theme-light = Açık
theme-dark = Koyu

settings-language = Dil
settings-language-system = { $platform ->
    [macos] macOS ile aynı ({ $name })
    [linux] Sistemle aynı ({ $name })
   *[windows] Windows ile aynı ({ $name })
}
settings-language-hint = { $platform ->
    [windows] Uygulama, iş pencereleri, Dosya Gezgini'nin menüsü ve önizleme bölmesi. Komut satırı İngilizce kalır.
   *[other] Uygulama. Komut satırı İngilizce kalır.
}
# Shown under the Language setting in every language but English.
settings-language-ai = Claude (yapay zekâ) tarafından çevrildi.
settings-language-correct = Düzeltme öner
settings-language-pseudo = Sözde dil, test için

settings-extracting = Ayıklama
settings-extract-overwrite = Bir dosya zaten varsa
overwrite-ask = Sor
overwrite-always = Değiştir
overwrite-newer = Arşivdeki kopya daha yeniyse değiştir
overwrite-rename = İkisini de tut, yenisini yeniden adlandır
overwrite-never = Var olan dosyayı tut
settings-links = Bağlantılar
settings-links-hint = Kapalıyken arşivdeki sembolik ve sabit bağlantılar atlanır.
settings-links-check = Arşivdeki bağlantıları oluştur
settings-motw = İndirme işareti
settings-motw-hint = { $platform ->
    [macos] macOS, internetten indirilmiş olarak işaretlenen bir uygulamayı ilk açılışından önce denetler.
   *[other] Windows, internetten indirilmiş olarak işaretlenen dosyaları açmadan önce uyarır.
}
settings-motw-all = { $platform ->
    [macos] Arşiv İzlencesi'nin yaptığı gibi ayıklanan dosyalarda tut
   *[other] Dosya Gezgini'nin yaptığı gibi ayıklanan dosyalarda tut
}
settings-motw-none = Ayıklanan dosyalarda tutma
settings-names = Ad kodlaması
settings-names-hint = Arşivin bayt olarak sakladığı adlar için: UTF-8 bayrağı olmayan zip dosyaları ve tar dosyaları. Her sekme kendi kodlamasını seçebilir.
settings-threads = İş parçacıkları
settings-extract-threads-hint = zip ve xz için. 0, çekirdek başına bir iş parçacığı kullanır; 1, tek bir iş parçacığı kullanır.

settings-editing = Düzenleme
settings-editing-description = Bir arşive, ekleme iletişim kutusundan veya beezip add komutuyla dosya ekleme.
settings-edit-overwrite = Bir öğe zaten varsa

settings-creating = Oluşturma
settings-create-threads-hint = 0, çekirdek başına bir iş parçacığı demektir.
settings-recovery = Kurtarma verileri
settings-recovery-hint = Yeni arşiv komutuyla ve komut satırından oluşturulan yeni .bhive arşivleri için: Onar komutunun hasarlı kısımları bayt bayt yeniden oluşturmasını sağlar.
settings-codec = Tek dosya codec'i
settings-codec-hint = Codec belirtilmediğinde beezip compress komutunun kullandığı codec.

settings-levels = Sıkıştırma düzeyleri
settings-levels-description = { $platform ->
    [windows] Siz bir düzey seçmediğinizde (örneğin Dosya Gezgini'nin menüsünden veya komut satırından sıkıştırırken) BeeZip'in kullandığı düzey. Yeni arşiv ve Dosya ekle de bu düzeyle başlar. Düşük düzey daha hızlıdır; yüksek düzey daha küçük dosyalar oluşturur. Bir kaydırıcıyı oynatana kadar her biçim kendi varsayılanını korur.
   *[other] Siz bir düzey seçmediğinizde (örneğin komut satırından sıkıştırırken) BeeZip'in kullandığı düzey. Yeni arşiv ve Dosya ekle de bu düzeyle başlar. Düşük düzey daha hızlıdır; yüksek düzey daha küçük dosyalar oluşturur. Bir kaydırıcıyı oynatana kadar her biçim kendi varsayılanını korur.
}
# What a level applies to: "For .zst and .tar.zst files, and zip and SquashFS archives."
settings-levels-for = { $what } için.
settings-levels-and = { $first } ile { $second }
settings-levels-files = { $list } dosyaları
settings-levels-streams = { $name } akışları
settings-levels-archives = { $list } arşivleri
settings-levels-default-of = { $name } için varsayılan: { $level }.
level-default = { $level } (varsayılan)
level-reset = { $name } için varsayılana döndür
level-reset-all-title = Varsayılanlara döndür
level-reset-title = Varsayılana ({ $level }) döndür

settings-limits = Sınırlar
settings-limits-description = Zip bombalarını ve kontrolden çıkan arşivleri durduran sınırlar. Boş bırakılan bir sınır varsayılanına döner.
settings-expansion = Genişleme
settings-expansion-hint = Bir arşivin en çok ne kadar büyüyebileceği: açılmış boyutun sıkıştırılmış boyuta oranı.
settings-entries = Öğeler
settings-entries-hint = Bir arşivin içerebileceği en fazla öğe sayısı.
settings-memory = Kod çözücü belleği
settings-memory-hint = MB cinsinden, her kod çözücü için.
settings-total = Toplam boyut
settings-total-hint = Tek bir işin açabileceği en fazla veri, bayt cinsinden.
settings-unlimited = Sınırsız

settings-job-windows = İş pencereleri
settings-job-windows-description = Dosya Gezgini'nin menüsü her tıklama için bir tane açar: Buraya ayıkla, Arşivi test et, "a.zip" arşivine ekle…
settings-when-done = Bittiğinde
settings-close-when-done = Hiçbir şey atlanmadan veya yeniden adlandırılmadan başarıyla bittiğinde pencereyi kapat

settings-store = Microsoft Store
settings-store-description = BeeZip'in bu kopyasını Microsoft Store güncel tutar.
settings-store-local-cache = Bu ayarlar Store paketinin kendi klasöründedir; BeeZip kaldırıldığında Windows bu klasörü siler.
settings-updates = Güncelleştirmeler
settings-updates-description = BeeZip en yeni sürümünü GitHub'a sorar. Bir güncelleştirme yalnızca siz tıkladığınızda indirilir ve yüklenir.
settings-look-for-updates = Güncelleştirmeleri ara
settings-updates-check = BeeZip başladığında, günde en fazla bir kez

settings-mcp = MCP sunucusu
settings-mcp-description = Yapay zekâ asistanlarının kullandığı beezip mcp için. Komutun --root ve --read-only bayrakları bu ayarları geçersiz kılar.
settings-mcp-roots = Şu klasörlere yazabilir
settings-mcp-roots-hint = Her satıra bir klasör. Hiç klasör yoksa asistanlar arşivleri okuyabilir ama hiçbir şey yazamaz.
settings-read-only = Salt okunur
settings-read-only-check = Yalnızca yazma yapmayan komutları sun

## Settings' Explorer menu section (Windows). The item names are Explorer's menu's, for an
## archive named a.zip.

explorer-title = Dosya Gezgini menüsü
explorer-description = BeeZip'in, Windows hesabınız için Dosya Gezgini'nin sağ tıklama menüsündeki öğeleri ve önizleme bölmesi.
explorer-menu = Menü
explorer-checking = Denetleniyor…
explorer-only-windows = Dosya Gezgini menüsü yalnızca Windows'ta vardır.
explorer-check-failed = Menü denetlenemedi: { $error }
explorer-installed-top = Yüklü: öğeler en üst düzeyde
explorer-installed-submenu = Yüklü: bir "BeeZip" alt menüsü
explorer-installed-modern-dev = Yüklü: Windows 11'in menüsü, geliştirme paketi olarak
explorer-installed-modern = Yüklü: Windows 11'in menüsü
explorer-from-store = Microsoft Store paketi tarafından sağlanıyor
explorer-not-installed = Yüklü değil
explorer-other-store = Microsoft Store'dan yüklenen BeeZip de var, bu yüzden Dosya Gezgini iki BeeZip menüsü gösteriyor. Bunlardan birini kaldırın.
explorer-other-installer = Yükleyiciyle yüklenen veya taşınabilir bir BeeZip kopyasının da menüsü var, bu yüzden Dosya Gezgini iki BeeZip menüsü gösteriyor. Bunlardan birini kaldırın veya onun menüsünü kendi Ayarlar sayfasından kaldırın.
explorer-install-question = BeeZip, Dosya Gezgini'nin sağ tıklama menüsüne eklensin mi?
explorer-install = Yükle
explorer-repair-question = BeeZip'in Dosya Gezgini menüsü yeniden kaydedilsin mi? Bu, çalışmayı durdurmuş bir menüyü düzeltir.
explorer-repair = Onar
explorer-remove-question = BeeZip, Dosya Gezgini'nin sağ tıklama menüsünden kaldırılsın mı? Bu ayarlar, yeniden yüklediğinizde kullanılmak üzere kalır.
explorer-remove = Kaldır
explorer-cancel = İptal
explorer-layout = Düzen
explorer-layout-modern-hint = Windows 11'in kendi menüsü her zaman bir alt menü gösterir.
explorer-layout-hint = Kapalıyken her öğe menünün en üst düzeyinde yer alır.
explorer-layout-check = Öğeleri bir "BeeZip" alt menüsünde göster
explorer-items = Öğeler
explorer-items-hint = Arşiv öğeleri yalnızca arşivlerde gösterilir.
explorer-preview = Önizleme bölmesi
explorer-preview-store-hint = Dosya Gezgini'nin önizleme bölmesi (Alt+P), seçtiğiniz arşivin içindekileri listeler. Microsoft Store paketinde önizleme her zaman vardır; bu yüzden bu ayar kapalıyken bölme, önizlemelerin kapalı olduğunu söyler.
explorer-preview-hint = Dosya Gezgini'nin önizleme bölmesi (Alt+P), seçtiğiniz arşivin içindekileri, o türü başka bir uygulama açsa bile listeler.
explorer-preview-check = Arşivlerin içeriğini önizleme bölmesinde göster
explorer-preview-skipped = { $count ->
    [one] { $types } için önizlemeyi hâlâ başka bir uygulama sağlıyor.
   *[other] { $types } için önizlemeleri hâlâ başka uygulamalar sağlıyor.
}
menu-item-open = BeeZip ile aç
menu-item-open-folder = Klasör olarak aç
menu-item-extract-here = Buraya ayıkla
menu-item-extract-folder = "a\" klasörüne ayıkla
menu-item-extract-to = Şuraya ayıkla…
menu-item-test = Arşivi test et
menu-item-close-folder = Kapat (açık bir klasörde)
menu-item-add-zip = "a.zip" arşivine ekle
menu-item-add-bhive = "a.bhive" arşivine ekle
menu-item-add-7z = "a.7z" arşivine ekle
menu-item-add-tar-zst = "a.tar.zst" arşivine ekle
menu-item-compress-to = Sıkıştır…

## What the app's own process says, outside its pages: a message box, and the updater's
## answers, which the app shows.

# A password whose key takes a lot of memory to work out. { $need } and { $total } are numbers
# of GiB, already written as your language writes numbers.
memory-question = Bu arşivi parolasıyla açmak { $need } GB bellek gerektiriyor; bu, bilgisayarın { $total } GB belleğinin yarısından fazla. İşlem bitene kadar diğer programlar yavaşlayabilir.
memory-question-ask = Bu kadar bellek kullanılsın mı?
memory-use = Kullan
memory-dont = Açma
update-store = BeeZip'in bu kopyasını Microsoft Store güncel tutar.
update-not-built = BeeZip'in bu derlemesi güncelleştirme aramaz.
update-off = Güncelleştirme arama, Ayarlar'da kapalı.
update-portable = BeeZip'in taşınabilir kopyası güncelleştirme yüklemez: yeni sürümü şeritteki bağlantıdan indirin.
update-none = Yüklenecek güncelleştirme yok: önce güncelleştirmeleri denetleyin.
# { $error } is the updater's own message, in English.
update-download-failed = { $version } sürümüne güncelleştirme indirilemedi: { $error }
update-install-failed = { $version } sürümüne güncelleştirme yüklenemedi: { $error }

## Sizes, speeds and times (docs/M19.md §3.4). { $n } is already written your language's way.
## Use the unit symbols your language's Windows uses in Explorer (French: o, Ko, Mo).

size-b = { $n } bayt
size-kib = { $n } KB
size-mib = { $n } MB
size-gib = { $n } GB
size-tib = { $n } TB
size-pib = { $n } PB
# A speed: "36.4 MiB/s".
rate = { $size }/sn
# How long a job has left, roughly.
duration-seconds = { $s } sn
duration-minutes = { $m } dk
duration-hours = { $h } sa { $m } dk

## The command palette (Ctrl+K).

# { $theme } is a theme's name: System, Light or Dark.
palette-theme = Tema: { $theme }
# Beside the theme in use now.
palette-current = geçerli

## Name encodings: how an archive's names stored as bytes are read. The code page numbers stay.

encoding-auto = Otomatik: UTF-8, değilse Windows kod sayfası
encoding-utf-8 = UTF-8
encoding-cp437 = DOS, ABD (437)
encoding-cp850 = DOS, Batı Avrupa (850)
encoding-cp852 = DOS, Orta Avrupa (852)
encoding-cp866 = DOS, Kiril (866)
encoding-cp932 = Japonca, Shift-JIS (932)
encoding-euc-jp = Japonca, EUC-JP
encoding-cp936 = Basitleştirilmiş Çince, GBK (936)
encoding-gb18030 = Basitleştirilmiş Çince, GB18030
encoding-cp950 = Geleneksel Çince, Big5 (950)
encoding-cp949 = Korece (949)
encoding-cp874 = Tayca (874)
encoding-cp1250 = Windows, Orta Avrupa (1250)
encoding-cp1251 = Windows, Kiril (1251)
encoding-cp1252 = Windows, Batı Avrupa (1252)
encoding-cp1253 = Windows, Yunanca (1253)
encoding-cp1254 = Windows, Türkçe (1254)
encoding-cp1255 = Windows, İbranice (1255)
encoding-cp1256 = Windows, Arapça (1256)
encoding-cp1257 = Windows, Baltık (1257)
encoding-cp1258 = Windows, Vietnamca (1258)
encoding-koi8-r = Kiril, KOI8-R
encoding-koi8-u = Kiril, KOI8-U
encoding-iso-8859-1 = Latin-1 (ISO 8859-1)
encoding-iso-8859-2 = Latin-2 (ISO 8859-2)
encoding-iso-8859-5 = Kiril (ISO 8859-5)
encoding-iso-8859-7 = Yunanca (ISO 8859-7)

## Dropping files on the window.

# { $error } is why it can't be read.
drop-cant-read = { $name } okunamıyor: { $error }

## Closing a window while jobs run. The main window quits; a job window closes.

close-guard-quit-question = { $count ->
    [one] { $count } iş çalışıyor. İş iptal edilip çıkılsın mı?
   *[other] { $count } iş çalışıyor. İşler iptal edilip çıkılsın mı?
}
close-guard-close-question = { $count ->
    [one] { $count } iş çalışıyor. İş iptal edilip pencere kapatılsın mı?
   *[other] { $count } iş çalışıyor. İşler iptal edilip pencere kapatılsın mı?
}
close-guard-quit = İptal et ve çık
close-guard-close = İptal et ve kapat
close-guard-keep-working = Çalışmaya devam et

## Jobs' titles, in the jobs panel and job windows. { $name } is an archive's or a file's name in
## job-reading, and a key's name in the other four (Settings' own keys).

job-reading = { $name } okunuyor
job-adding = { $name } ekleniyor
job-deleting = { $name } siliniyor
job-exporting = { $name } dışarı aktarılıyor
job-making = { $name } oluşturuluyor

## Buttons many dialogs share.

dialog-done = Bitti
dialog-cancel = İptal
dialog-close = Kapat
dialog-browse = Gözat…
dialog-dismiss = Kapat

## A tab's name encoding.

encoding-as-settings = Ayarlardaki gibi
encoding-hint = Arşivin bayt olarak sakladığı adlar için: UTF-8 bayrağı olmayan zip dosyaları ve tar dosyaları. Adlar yanlış görünüyorsa başka bir kodlama seçin.
encoding-title = { $name } için ad kodlaması
encoding-read-as = Adları şu kodlamayla oku

## A .bhive's recovery data (Repair rebuilds damaged parts from it). An amount like "3%" or
## "50MiB" stays as it is.

recovery-amount-off = Kapalı
recovery-amount-suggested = { $amount } (önerilen)
# { $run } is a size: "31.2 MiB".
recovery-mends = en çok { $places ->
    [one] { $places } hasarlı yeri
   *[other] { $places } hasarlı yeri
} veya art arda { $run } boyutundaki hasarı onarır
recovery-mends-each-part = { $parts } parçasının her birinde en çok { $places ->
    [one] { $places } hasarlı yeri
   *[other] { $places } hasarlı yeri
} veya art arda { $run } boyutundaki hasarı onarır
# { $amount } is what it was written with ("3%" or a size), { $mends } the line above.
recovery-line = { $amount } · { $mends }
recovery-uncovered = Son düzenleme kapsam dışında: { $size } veriyi kurtarma verileri olmayan bir BeeZip yazdı.
recovery-no-damage = Kurtarma verilerinin kapsadığı kısımda hasar yok.
recovery-damaged-own = Kurtarma verilerinin kendisi { $count ->
    [one] { $count } yerde
   *[other] { $count } yerde
} hasarlı
recovery-damaged = { $count ->
    [one] { $count } yerde
   *[other] { $count } yerde
} hasarlı ({ $size })
# { $where } is one of the two lines above.
recovery-damage-mendable = { $where }; kurtarma verileri bunu onarabilir.
recovery-damage-too-much = { $where }: kurtarma verilerinin onarabileceğinden fazla (en çok { $places ->
    [one] { $places } yer
   *[other] { $places } yer
} veya art arda { $run }).

## What a repair did, as one line of parts joined by repair-join.

repair-own-blocks = kurtarma verilerinin kendisine ait { $count ->
    [one] { $count } blok
   *[other] { $count } blok
}
repair-places = { $count ->
    [one] { $count } hasarlı yer
   *[other] { $count } hasarlı yer
} ({ $size })
repair-places-and-own = { $places } ve { $own }
# { $rebuilt } is what was rebuilt: "2 damaged places (480 KiB)".
repair-mended-in-place = { $name } yerinde onarıldı; yeniden oluşturulan: { $rebuilt }
repair-mended-into = { $name } onarılıp { $out } olarak yazıldı; yeniden oluşturulan: { $rebuilt }
repair-couldnt-mend = { $name } onarılamadı
repair-unmendable-parts = { $count ->
    [one] kurtarma verilerinin onarabileceğinden fazla hasarı olan { $count } parça olduğu gibi bırakıldı
   *[other] kurtarma verilerinin onarabileceğinden fazla hasarı olan { $count } parça olduğu gibi bırakıldı
}
# An edit cut short is cut back: the archive's size before and after.
repair-cut-back = { $name }, { $version }. sürüme geri alındı; { $before } → { $after }
# The same, after another part of the line.
repair-then-cut-back = { $name }, { $version }. sürüme geri alındı; { $before } → { $after }
repair-join = { $first }; { $second }
repair-not-needed-checked = { $name } onarım gerektirmiyordu: kurtarma verileri hasar bulmuyor
repair-not-needed = { $name } onarım gerektirmiyordu

## Encryption: the ways into an encrypted .bhive. "This PC" and "Windows Hello" as Windows
## names them in your language.

slot-password = Parola
slot-recovery-key = Kurtarma anahtarı
slot-public-key = Ortak anahtar
slot-post-quantum-key = Kuantum sonrası ortak anahtar
slot-rsa-certificate = RSA sertifikası
slot-ec-p256 = EC sertifikası veya Bu bilgisayar (P-256)
slot-ec-p384 = EC sertifikası (P-384)
slot-security-key = Güvenlik anahtarı veya Windows Hello
way-windows-hello = Windows Hello
way-this-pc = Bu bilgisayar
way-security-key = Güvenlik anahtarı
way-ec-p256 = EC sertifikası (P-256)

recipient-empty = Bir ortak anahtar yapıştırın veya bir kişinin adını yazın.
recipient-private-key = Bu bir özel anahtar: buna sahip olan herkes onun açtığı her şeyi açabilir. Bunun yerine ortak anahtarı (age1…) yapıştırın.
recipient-signing-key = Bu bir imzalama anahtarı (bzsig1…): imzaları denetler; arşivler bu anahtar için şifrelenemez.
recipient-unknown = Bu bir ortak anahtar (age1… veya age1pq1…) veya kişi adı değil.
# A key of your own, in the list of who an archive is encrypted to.
recipient-yours = { $name } (sizin)

protection-only-here-this-pc = Bu bilgisayar, arşivi yalnızca bu bilgisayarda açar. Başka yerlerde de açılabilmesi için bir parola, kurtarma anahtarı, güvenlik anahtarı veya birinin anahtarını da ekleyin.
protection-only-here-hello = Windows Hello, arşivi yalnızca bu bilgisayarda açar. Başka yerlerde de açılabilmesi için bir parola, kurtarma anahtarı, güvenlik anahtarı veya birinin anahtarını da ekleyin.
protection-only-here-both = Bu bilgisayar ve Windows Hello, arşivi yalnızca bu bilgisayarda açar. Başka yerlerde de açılabilmesi için bir parola, kurtarma anahtarı, güvenlik anahtarı veya birinin anahtarını da ekleyin.
protection-others-could-forge = Bunu açabilen herkes, parolanızın açtığı bir arşiv de oluşturabilir.
# { $warning } is the system's own words about a certificate.
protection-certificate-warning = { $subject }: { $warning }
protection-quantum-resists = Kuantum bilgisayarlara dayanıklı: her açma yöntemi kuantum sonrası.
# { $names } is a list: "Ana's key, This PC and work.cer".
protection-quantum-classic = { $count ->
    [one] Kuantum bilgisayarlara dayanıklı değil: { $names } klasik anahtar kullanıyor.
   *[other] Kuantum bilgisayarlara dayanıklı değil: { $names } klasik anahtar kullanıyor.
}

recovery-key-length = Kurtarma anahtarı 48 basamaklıdır; bunda { $count } basamak var.
# { $digits } is the group as typed: "123456".
recovery-key-typo = { $group }. grupta ({ $digits }) yazım hatası var.

## How hard a password is to guess. A bit doubles the guesses.

strength-very-weak = Yaklaşık { $bits } bit: çok zayıf, anında tahmin edilir.
strength-weak = Yaklaşık { $bits } bit: zayıf. Rastgele dört veya daha fazla sözcük daha güvenlidir.
strength-good = Yaklaşık { $bits } bit: iyi.
strength-strong = Yaklaşık { $bits } bit: güçlü.

# A sentence made of a phrase: the full stop your language ends one with.
sentence = { $text }.

## Archives open as folders (Windows). "Projected File System" is Windows' own name for it.
## A `$whose` says whose the files are: added (you added them), changed (you changed the
## archive's own), or both.

folders-checking-projfs = Windows Projected File System özelliği denetleniyor
folders-turning-on-projfs = Windows Projected File System özelliği açılıyor
folders-extracting-into = { $name } bir klasöre ayıklanıyor
folders-opening-as = { $name } klasör olarak açılıyor
folders-opening = { $name } açılıyor
folders-closing = { $name } kapatılıyor
folders-pick-title = Klasör olarak aç
folders-left-out-links = { $count ->
    [one] { $count } bağlantı
   *[other] { $count } bağlantı
}
folders-left-out-names = { $count ->
    [one] Windows'un kullanamayacağı { $count } ad
   *[other] Windows'un kullanamayacağı { $count } ad
}
folders-left-out-unsafe = { $count ->
    [one] { $count } güvenli olmayan yol
   *[other] { $count } güvenli olmayan yol
}
# { $list } is the lines above, joined: "3 links and 2 names Windows can't hold". { $count } is
# how many in all.
folders-left-out = { $count ->
    [one] { $list } gösterilmiyor
   *[other] { $list } gösterilmiyor
}
folders-open-already = Zaten açıktı: { $path }
folders-opened-copy = { $path } konumuna ayıklanmış bir kopya; Kapat onu kaldırır
folders-opened-in = Konum: { $path }
# { $opened } is one of the three lines above, { $left } what isn't shown.
folders-opened-left-out = { $opened }. { $left }.
folders-open-as-copy = { $name } bir kopya olarak açık
folders-open-as-folder = { $name } klasör olarak açık
# The start of a sentence about the files: "3 files you added were".
folders-added-subject = { $count ->
    [one] { $whose ->
        [added] Eklediğiniz dosya
        [changed] Değiştirdiğiniz dosya
       *[both] Eklediğiniz veya değiştirdiğiniz dosya
    }
   *[other] { $whose ->
        [added] Eklediğiniz { $count } dosya
        [changed] Değiştirdiğiniz { $count } dosya
       *[both] Eklediğiniz veya değiştirdiğiniz { $count } dosya
    }
}
# { $subject } is the phrase above.
folders-added-put = { $subject } { $archive } arşivine konuldu
folders-added-moved = { $subject } { $folder } klasörüne taşındı
# { $why } is BeeZip's reason, in English.
folders-added-moved-instead = { $subject }, { $archive } arşivine konulmak yerine { $folder } klasörüne taşındı: { $why }
folders-added-deleted = { $subject } silindi
folders-closed = { $name } kapatıldı
# { $line } is what became of the files, from the phrases above.
folders-closed-line = { $name } kapatıldı. { $line }
folders-closed-unchanged = { $name } kapatıldı, ancak arşiv değişmedi
folders-added-question = { $count ->
    [one] { $whose ->
        [added] Bu klasörde eklediğiniz { $count } dosya var. Kapatınca klasör kaldırılır.
        [changed] Bu klasörde değiştirdiğiniz { $count } dosya var. Kapatınca klasör kaldırılır.
       *[both] Bu klasörde eklediğiniz veya değiştirdiğiniz { $count } dosya var. Kapatınca klasör kaldırılır.
    }
   *[other] { $whose ->
        [added] Bu klasörde eklediğiniz { $count } dosya var. Kapatınca klasör kaldırılır.
        [changed] Bu klasörde değiştirdiğiniz { $count } dosya var. Kapatınca klasör kaldırılır.
       *[both] Bu klasörde eklediğiniz veya değiştirdiğiniz { $count } dosya var. Kapatınca klasör kaldırılır.
    }
}
folders-item-changed = { $name } (değişti)
folders-item-gone = { $name } (silindi)
folders-close-title = Bir klasörü kapat
folders-none-open = Klasör olarak açık arşiv yok.
# { $where } is a folder, or a list of them.
folders-cleaned-named = { $name }, BeeZip veya Windows en son durduğunda açık kalmıştı ve şimdi kapatıldı. Eklediğiniz veya değiştirdiğiniz dosyalar şurada: { $where }.
folders-cleaned-several = BeeZip veya Windows en son durduğunda { $count } klasör açık kalmıştı ve şimdi kapatıldı. Eklediğiniz veya değiştirdiğiniz dosyalar şurada: { $where }.
folders-cleaned-one = BeeZip veya Windows en son durduğunda bir klasör açık kalmıştı ve şimdi kapatıldı. Eklediğiniz veya değiştirdiğiniz dosyalar şurada: { $where }.
folders-kept-title = Eklediğiniz veya değiştirdiğiniz dosyalar tutuldu

job-extracting = { $name } ayıklanıyor
# { $what } is a file or folder in the archive { $name }.
job-extracting-from = { $name } arşivinden { $what } ayıklanıyor
job-extracting-items-from = { $count ->
    [one] { $name } arşivinden { $count } öğe ayıklanıyor
   *[other] { $name } arşivinden { $count } öğe ayıklanıyor
}
job-measuring = { $name } ölçülüyor

## Dragging files out of an archive into Explorer.

drag-failed = Dışarı sürükleme
drag-changed-since-signed = İmzalandıktan sonra değişti, bu yüzden dosyaları dışarı sürüklenmiyor: hâlâ istiyorsanız buradan ayıklayın.
drag-too-big = Bu { $size }; bir sürüklemenin alabileceği { $cap } sınırından fazla: Dosya Gezgini, tümü ayıklanana kadar yanıt vermezdi. Bunun yerine buradan ayıklayın.

## Unlocking an encrypted archive.

unlock-kept = BeeZip, siz sekmesini kapatana kadar bu arşivin kilidini açık tutar ve yazdıklarınızı hiçbir zaman kaydetmez.

job-opening = { $name } açılıyor
# { $what } is a file in the archive { $name }.
job-updating-in = { $name } arşivindeki { $what } güncelleştiriliyor

## Signatures. A signer is a key's or a certificate's name.

algorithm-ml-dsa65-ed25519 = BeeZip imzalama anahtarı (ML-DSA-65 ve Ed25519)
algorithm-rsa-pss = RSA-PSS
algorithm-rsa-pkcs1 = RSA PKCS #1 v1.5
algorithm-ecdsa-p256 = ECDSA P-256
algorithm-ecdsa-p384 = ECDSA P-384
algorithm-unknown = BeeZip'in bilmediği bir algoritma
# Whom a signature is from, inside the lines below.
signer-you = { $name } (siz)
signer-expired = { $name } (sertifikasının süresi dolmuş)
signer-revoked = { $name } (sertifikası iptal edilmiş)
signer-unknown = bilinmeyen bir imzalayan
signer-own-key = { $name } (imzalama anahtarınız)
signer-certificate = { $subject } (sertifika)
signatures-changed = İmzalandıktan sonra değişti
signatures-unchecked = { $count ->
    [one] İmzalı, ancak imza denetlenemedi
   *[other] İmzalı, ancak imzalar denetlenemedi
}
# { $signers } is a list of the phrases above: "Ana (you) and Ben".
signatures-signed-by = İmzalayan: { $signers }
signatures-signed-by-unchecked = İmzalayan: { $signers }; { $count } imza daha denetlenemedi
# Said when an edit is about to drop an archive's signatures. { $keys } are your keys' names.
signatures-dropped-own = { $count ->
    [one] İmzası da kaldırılır. BeeZip ardından onu { $keys } anahtarınızla yeniden imzalamayı önerir.
   *[other] { $count } imzası da kaldırılır. BeeZip ardından onu { $keys } anahtarınızla yeniden imzalamayı önerir.
}
signatures-dropped = { $count ->
    [one] İmzası da kaldırılır: onu yalnızca imzalayanı yeniden imzalayabilir.
   *[other] { $count } imzası da kaldırılır: onu yalnızca imzalayanları yeniden imzalayabilir.
}

keys-reading = Anahtarlarınız okunuyor
certificates-reading = Sertifikalarınız okunuyor
certificate-expired-warning = sertifikasının süresi dolmuş; bu, arşivi açmasını engellemez
certificate-untrusted-warning = sistem sertifikasına güvenmiyor; bu, arşivi açmasını engellemez

## Changing an archive.

edit-earlier-version = Önceki bir sürüm salt okunurdur.
edit-reading = Arşiv okunuyor…
delete-question-one = { $name }, { $archive } arşivinden silinsin mi?
delete-question = { $count ->
    [one] { $archive } arşivinden { $count } öğe silinsin mi?
   *[other] { $archive } arşivinden { $count } öğe silinsin mi?
}
rename-empty = Ad boş olamaz.
rename-separator = Ad, / veya \ içeremez.
rename-dots = Ad { $name } olamaz.

## The Open dialog's file types.

filter-archives = Arşivler
filter-all-files = Tüm dosyalar

## The main window.

app-not-archive = { $name } bir arşiv değil
app-not-archive-pack = BeeZip onu yeni bir arşive paketleyebilir: pencereye bırakın.
app-open-title = Arşiv aç
app-opening = Açılıyor
app-update-title = Bir klasörden güncelleştir
app-recovery-data-title = Kurtarma verileri ekle
app-recovery-data-not-now = { $name } arşivine şu anda kurtarma verileri eklenemez.
# { $format } is the archive's format id: zip, 7z, tar.gz.
app-recovery-data-only-bhive = Yalnızca .bhive kurtarma verileri içerebilir; { $name } bir { $format } arşivi.
app-still-reading = { $name } hâlâ okunuyor.
app-protection-title = Kimler açabilir
app-protection-earlier = { $name } önceki bir sürüm: arşivi kimlerin açabileceğini arşivin kendi sekmesinden değiştirin.
app-protection-not-encrypted = { $name } şifrelenmiş bir .bhive değil: değiştirilecek açma yöntemi yok.
app-sign-title = İmzala
app-sign-not-now = { $name } şu anda imzalanamaz.
app-sign-only-bhive = Yalnızca .bhive imzalanabilir; { $name } bir { $format } arşivi.
app-drop-cant-edit = { $name } düzenlenemez: dosyaları yeni bir arşive paketlemek için bırakın
app-drop-add = { $name } arşivine eklemek için bırakın
app-drop-open = Açmak için bir arşivi, paketlemek için dosyaları bırakın

## Keyboard shortcuts, as your language's keyboards label the keys (German: Strg+O, Entf).

key-ctrl-o = Ctrl+O
key-ctrl-n = Ctrl+N
key-ctrl-e = Ctrl+E
key-ctrl-w = Ctrl+W
key-ctrl-comma = Ctrl+,
key-f2 = F2
key-del = Del

## The command palette's actions. { $name } is the open archive's name.

palette-open = Arşiv aç…
palette-open-as-folder = Bir arşivi klasör olarak aç…
palette-new = Yeni arşiv…
palette-extract = { $name } arşivini ayıkla…
palette-test = { $name } arşivini test et
palette-open-folder = { $name } arşivini klasör olarak aç
palette-add-files = { $name } arşivine dosya ekle…
palette-add-folder = { $name } arşivine klasör ekle…
palette-update = { $name } arşivini bir klasörden güncelleştir…
palette-rename = { $name } arşivinde yeniden adlandır
palette-delete = Seçilenleri { $name } arşivinden sil
palette-convert = { $name } arşivini dönüştür…
palette-info = { $name } arşivinin bilgileri
palette-encoding = { $name } için ad kodlaması…
palette-protection = { $name } arşivini kimler açabilir…
palette-sign = { $name } arşivini imzala…
palette-recovery-data = { $name } arşivine kurtarma verileri ekle…
palette-repair = { $name } arşivini onar…
palette-close = { $name } arşivini kapat
palette-bench = Codec'leri kıyasla…
palette-settings = Ayarlar…
palette-about = BeeZip hakkında

job-testing = { $name } test ediliyor

## An archive's tab: the toolbar, the path, the list and the status line.

browser-pick-files-title = { $name } arşivine dosya ekle
browser-pick-folder-title = { $name } arşivine klasör ekle
browser-test-damaged = { $name } hasarlı
# { $damage } is what the test found: "Damaged in 2 places (480 KiB); the recovery data can mend it."
browser-test-damaged-body = { $damage } Her öğe hâlâ okunabiliyor.
browser-test-ok = { $name } sorunsuz
browser-test-checked = { $count ->
    [one] { $count } öğe, { $size } denetlendi.
   *[other] { $count } öğe, { $size } denetlendi.
}
# { $note } is BeeZip's note, in English, on what a format without checksums lets it check.
browser-test-checked-note = { $checked } { $note }
browser-path = Yol
browser-up = Üst klasöre git
browser-up-title = Üst klasöre git (Backspace)
browser-listing-cancelled = Listeleme iptal edildi.
browser-couldnt-open = { $name } açılamadı
browser-list-again = Yeniden listele
browser-open-left = Kalanı aç
browser-open-left-hint = Bu arşivin sonu eksik. BeeZip yine de mevcut kısımdaki dosyaları listeleyip ayıklayabilir.
browser-opening = { $name } açılıyor…
browser-extract-title = Ayıkla (Ctrl+E)
browser-extract-selected = { $count ->
    [one] { $count } öğeyi ayıkla
   *[other] { $count } öğeyi ayıkla
}
browser-extract-all = Tümünü ayıkla
browser-test-title = Arşivin bütünlüğünü test et
browser-test = Test et
browser-open-folder = Klasör olarak aç
browser-open-folder-title = Klasör olarak aç: Dosya Gezgini arşivin dosyalarını gösterir ve her program bunları açabilir
browser-info = Arşiv bilgileri
browser-add-files = Dosya ekle…
browser-add-folder = Klasör ekle…
browser-update = Klasörden güncelleştir…
browser-rename = Yeniden adlandır
browser-rename-title = Yeniden adlandır (F2)
browser-delete = Sil
browser-delete-title = Sil (Del)
browser-convert = Dönüştür…
browser-convert-title = Başka bir biçime dönüştür…
browser-sign = İmzala…
browser-sign-title = İmzala veya imzaları kaldır…
browser-resize-tree = Klasör ağacını yeniden boyutlandır
browser-resize-preview = Önizlemeyi yeniden boyutlandır
browser-items = { $count ->
    [one] { $count } öğe
   *[other] { $count } öğe
}
browser-selected = { $count } öğe seçildi
browser-version-of = Sürüm { $version } / { $versions }, salt okunur
browser-version = Sürüm { $version }, salt okunur
browser-cut-short = Son düzenleme yarıda kesildi
browser-missing-volumes = Parçaların hepsi burada değil
browser-short-volumes = Parçaların hepsi tam değil
browser-incomplete = Eksik: kalan kısım gösteriliyor
# { $reason } is BeeZip's reason, in English.
browser-not-editable = Düzenlenemez: { $reason }
# { $chain } is the format: "tar.zst". { $encrypted } and { $solid } are yes or no.
browser-summary = { $chain }, { $size }, sıkıştırılmış { $packed }{ $encrypted ->
    [yes] , şifrelenmiş
   *[no] { "" }
}{ $solid ->
    [yes] , katı
   *[no] { "" }
}

job-listing = { $name } listeleniyor
job-compacting = { $name } küçültülüyor
job-repairing = { $name } onarılıyor
job-reading-versions = { $name } arşivinin sürümleri okunuyor

## An archive's info.

info-reading = Okunuyor…
info-format = Biçim
info-version = Sürüm
# After the version: "3 of 5, read-only".
info-read-only = , salt okunur
info-levels = Düzeyler
info-entries = Öğeler
info-entries-value = { $entries }: { $files ->
    [one] { $files } dosya
   *[other] { $files } dosya
}, { $dirs ->
    [one] { $dirs } klasör
   *[other] { $dirs } klasör
}, { $links ->
    [one] { $links } bağlantı
   *[other] { $links } bağlantı
}
info-size = Boyut
# { $ratio } is a percentage, already written your language's way: "36%".
info-size-value = { $size }, sıkıştırılmış { $packed } ({ $ratio })
info-methods = Yöntemler
info-encryption = Şifreleme
# { $names } is yes when the names are encrypted too.
info-encryption-none = Yok
info-encryption-some = Bazı öğeler{ $names ->
    [yes] , adlar dahil
   *[no] { "" }
}
info-encryption-all = Tüm öğeler{ $names ->
    [yes] , adlar dahil
   *[no] { "" }
}
info-solid = Katı
info-solid-blocks = { $solid ->
    [yes] Evet
   *[no] Hayır
} ({ $count ->
    [one] { $count } blok
   *[other] { $count } blok
})
info-yes = Evet
info-no = Hayır
info-sfx = Kendiliğinden ayıklanan
info-volumes = Parçalar
info-missing-volumes = Eksik parçalar
info-missing-volumes-hint = Baytlarından herhangi biri bunlarda olan dosyalar ayıklanamaz. Geri kalanlar ayıklanabilir.
info-short-volumes = Kesik parçalar
info-short-volumes-hint = Baytlarından herhangi biri bu parçaların sonundan sonra olan dosyalar ayıklanamaz. Geri kalanlar ayıklanabilir.
info-locked = Kilitli
info-locked-value = Evet, değişikliklere karşı
info-recovery-record = Kurtarma kaydı
info-comment = Açıklama
info-note = Not

## A .bhive's versions, in its info.

versions-of = { $version } / { $versions }
versions-repair-question = { $name } onarılsın mı?
versions-repair-body = Arşivin bir düzenlemesi yarıda kesildi. BeeZip onu, son tam sürüm olan { $version }. sürüme, o düzenlemeden önceki hâline geri alır. Düzenlemenin yazdıkları kaybolur.
versions-repair-body-size = Arşivin bir düzenlemesi yarıda kesildi. BeeZip onu, son tam sürüm olan { $version }. sürüme, o düzenlemeden önceki hâline geri alır. Düzenlemenin yazdıkları ({ $size }) kaybolur.
versions-repair = Onar
versions-repair-button = Onar…
versions-cut-short = { $name } arşivinin bir düzenlemesi yarıda kesildi.
versions-cut-short-shown = BeeZip, son tam sürüm olan { $version }. sürümü gösteriyor. Düzenlemenin ardında bıraktığı { $size } veri kesilip atılabilir.
versions-cut-short-shown-earlier = BeeZip, son tam sürüm olan { $version }. sürümü gösteriyor. Düzenlemenin ardında bıraktığı { $size } veri kesilip atılabilir. Onarmak için arşivin kendi sekmesini açın.
versions-title = Sürümler
versions-description = Her düzenleme dosyaya eklenir ve önceki sürümü tutar; önceki sürümler, arşiv küçültülene kadar salt okunur olarak açılabilir.
versions-written = Yazılma tarihi
versions-signed = İmzalı
versions-open = Aç
versions-current = (geçerli)
versions-not-recorded = Kaydedilmemiş
versions-shown-here = Burada gösterilen
versions-open-current = Geçerli sürümü aç
versions-open-version = { $version }. sürümü aç
versions-open-version-title = { $version }. sürümü bir sekmede salt okunur olarak aç
versions-earlier-use = Önceki sürümlerin kullandığı
versions-compact = Küçült…
compact-title = { $name } küçültülsün mü?
compact-description = BeeZip arşivi, yalnızca önceki sürümlerinin kullandığı veriler olmadan yeniden yazar. Tutmadığı sürümler bundan sonra açılamaz.
compact-description-size = BeeZip arşivi, yalnızca önceki sürümlerinin kullandığı veriler olmadan yeniden yazar (hiçbirini tutmazsa { $size }). Tutmadığı sürümler bundan sonra açılamaz.
compact = Küçült
compact-keep = Tutulacak önceki sürümler
compact-keep-none = Yalnızca geçerli sürüm kalır.
compact-keep-some = { $count ->
    [one] Geçerli sürüm, kendisinden önceki sürümle birlikte kalır.
   *[other] Geçerli sürüm, kendisinden önceki { $count } sürümle birlikte kalır.
}
compact-recovery-own = Kendi kurtarma verilerini tut: { $amount }
compact-recovery-none = Yok, şimdiki gibi
compact-recovery-off = Kapalı: dahil etme
compact-recovery-off-hint = Küçültülen arşivde kurtarma verileri olmaz.
compact-recovery-own-hint = Küçültülen arşivin tamamı için, kendi miktarında tek bir blok.

## The tab strip.

tabs-label = Açık arşivler
tabs-open = Aç
tabs-open-title = Arşiv aç (Ctrl+O)
tabs-new = Yeni arşiv
tabs-new-title = Yeni arşiv (Ctrl+N)
tabs-commands = Komutlar
tabs-commands-title = Tüm komutlar (Ctrl+K)

## The entry list's columns.

column-name = Ad
column-size = Boyut
column-packed = Sıkıştırılmış
column-modified = Değiştirme tarihi
column-method = Yöntem
column-crc = CRC
column-encrypted = Şifrelenmiş
column-name-sort = Ada göre sırala
column-size-sort = Boyuta göre sırala
column-packed-sort = Sıkıştırılmış boyuta göre sırala
column-modified-sort = Değiştirme tarihine göre sırala
column-method-sort = Yönteme göre sırala
column-crc-sort = CRC değerine göre sırala
column-encrypted-sort = Şifrelemeye göre sırala
# { $share } is a percentage: "36%".
entries-packed-share = Boyutunun { $share } kadarı
entries-loading = Yükleniyor

## The folder tree.

tree-label = Klasörler
tree-open = { $name } klasörünü genişlet
tree-close = { $name } klasörünü daralt
tree-failed = Bu klasör listelenemedi.

job-planning = { $name } planlanıyor
# A setting's own value, chosen in Settings: "As in the settings: Ask each time".
as-in-settings-value = Ayarlardaki gibi: { $value }

## The extract dialog.

extract-title = { $name } arşivini ayıkla
extract = Ayıkla
extract-to-title = Şuraya ayıkla
extract-show-plan = Planı göster
extract-changed-since-signed = { $name } imzalandıktan sonra değişti: ayıkladığınız şey, imzalayanın oluşturduğu şey olmayabilir.
extract-anyway = Yine de ayıkla
extract-destination = Hedef
extract-smart = Birden fazla öğe içeriyorsa arşivin adını taşıyan bir klasöre
extract-all-entries = Tüm öğeler
extract-selected-none = Seçili öğeler (seçim yok)
extract-selected = Seçili öğeler ({ $count })
extract-existing = Var olan dosyalar
extract-overwrite-ask = Her seferinde sor
extract-overwrite-always = Değiştir
extract-overwrite-newer = Arşivdeki kopya daha yeniyse değiştir
extract-overwrite-rename = İkisini de tut (yenisini yeniden adlandır)
extract-overwrite-never = Atla
extract-password-hint = Yalnızca şifrelenmiş öğeler için.
extract-strip = Klasörleri kırp
extract-strip-hint = Her yolun başından atılacak klasör sayısı.
extract-links = Hedefin içinde kalan sembolik bağlantıları oluştur
extract-plan-empty = Hiçbir şey ayıklanmazdı.
extract-plan = { $count ->
    [one] { $count } öğe yazılırdı:
   *[other] { $count } öğe yazılırdı:
}
# { $why } is BeeZip's reason, in English.
extract-plan-skipped = { $path } (atlandı: { $why })

job-converting = { $name }, { $output } olarak dönüştürülüyor
job-creating = { $name } oluşturuluyor

## New archive, and Convert. Format and method names (zip, zstd, LZMA2, AES-256) stay as
## they are.

# A .bhive's named compression levels, and what each does.
level-name-none = Yok
level-name-fast = Hızlı
level-name-balanced = Dengeli
level-name-high = Yüksek
level-name-max = En yüksek
level-note-none = Sıkıştırma yok
level-note-fast = zstd 3: en hızlısı
level-note-balanced = zstd 6: hızlı ve küçük
level-note-high = LZMA2: daha küçük, çok daha yavaş
level-note-max = LZMA2: en küçüğü, en yavaşı
# A slider's ends: "1 is fastest, 22 smallest".
level-ends = { $min } en hızlı, { $max } en küçük
# { $value } is a level, or a level's name.
create-default = Varsayılan: { $value }.
create-default-configured = Varsayılan: { $value } (ayarlardan).
create-recovery-hint = Onar komutunun, arşivin hasarlı kısımlarını bayt bayt yeniden oluşturmasını sağlar.
create-recovery-hint-off = Onar komutunun, arşivin hasarlı kısımlarını bayt bayt yeniden oluşturmasını sağlar. Varsayılan: kapalı.
create-recovery-hint-configured = Onar komutunun, arşivin hasarlı kısımlarını bayt bayt yeniden oluşturmasını sağlar. Varsayılan: { $amount } (ayarlardan).
# A converted earlier version's file name, without its extension: "photos (version 3)".
convert-version-name = { $name } (sürüm { $version })
convert-keep-ways = Kimlerin açabileceğini koru
convert-keep-ways-count = { $count ->
    [one] Kimlerin açabileceğini koru: { $count } açma yöntemi
   *[other] Kimlerin açabileceğini koru: { $count } açma yöntemi
}
create-no-inputs = Paketlenecek dosya veya klasör ekleyin.
create-no-output = Nereye kaydedileceğini seçin.
convert-drops-encryption-password = { $name } şifrelenmiş: yeni arşive bir parola verin veya öğelerini parolasız yazın.
convert-drops-encryption-way = { $name } şifrelenmiş: yeni arşive bir açma yöntemi verin veya öğelerini şifrelemeden yazın.
convert-drops-encryption-format = { $name } şifrelenmiş, { $format } ise şifrelenemez: öğelerini parolasız yazın veya başka bir biçim seçin.
create-weaker-zip = Zip şifrelemesi adları, boyutları ve tarihleri okunabilir bırakır ve parolaları hızla tahmin edilebilir. .bhive her şeyi gizler ve her tahmini yavaşlatır.
create-weaker-7z = 7z şifrelemesi değiştirilmiş baytları fark etmez ve parolaları daha hızlı tahmin edilebilir. .bhive her şeyi gizler ve her tahmini yavaşlatır.
create-use-bhive = .bhive kullan
inputs-add-files-title = Dosya ekle
inputs-add-folders-title = Klasör ekle
inputs-label = Dosyalar ve klasörler
inputs-list = Girdiler
inputs-empty = Dosya veya klasör ekleyin ya da buraya bırakın.
inputs-remove = Kaldır: { $name }
convert-title = { $name } arşivini dönüştür
convert = Dönüştür
create = Oluştur
create-instead = Dosyalar bunun yerine yeni bir arşive gider.
convert-source = Kaynak
create-save-as = Kaydetme yeri
create-level = Düzey
create-solid = Dosyaları birlikte sıkıştır: daha küçük, ancak tek bir dosyayı okumak daha yavaş
create-threads-hint = Boş bırakılırsa yapılandırmadaki ayar kullanılır; 0, çekirdek başına bir iş parçacığı demektir.
create-password-hint = Şifreleme istemiyorsanız boş bırakın.
create-zipcrypto = ZipCrypto (zayıf, eski araçlar için)
create-encrypt-names = Dosya adlarını da şifrele
convert-who-can-open = Kimler açabilir
convert-keeps-ways-hint = Yeni arşiv, { $name } ile aynı açma yöntemleriyle açılır. Bunu sonradan “Kimler açabilir” ile değiştirebilirsiniz.
convert-new-ways = Aşağıda seçilen yeni açma yöntemleri
convert-decrypt = { $name } arşivinin şifrelenmiş öğelerini parolasız yaz
convert-or-password = Ya da yukarıda yeni arşive bir parola verin.
convert-or-way = Ya da yukarıda yeni arşive bir açma yöntemi verin.
convert-cant-encrypt = { $format } şifrelenemez.
create-volumes = Parçalara böl
# Size units as BeeZip reads them: keep 100m, 4g and 700MB as they are.
create-volumes-hint = 100m, 4g veya 700MB gibi bir boyut. Tek dosya için boş bırakın.
create-volumes-none = Yok
create-exclude = Dışarıda bırak
create-exclude-hint = Her satıra bir desen; örneğin *.tmp veya node_modules.

job-adding-to = { $name } arşivine ekleniyor
job-checking = { $name } denetleniyor
job-updating = { $name } güncelleştiriliyor

## Adding files to an archive.

edit-overwrite-ask = Her seferinde sor
edit-overwrite-always = Arşivdeki öğeyi değiştir
edit-overwrite-newer = Dosya daha yeniyse değiştir
# “name (1)” is how BeeZip names the new one: keep the (1).
edit-overwrite-rename = İkisini de tut, yenisini “ad (1)” olarak ekle
edit-overwrite-never = Dosyayı atla
add-no-inputs = İçine konulacak dosya veya klasör ekleyin.
add-password-names = Arşivin parolasını yazın: adları şifrelenmiş.
add-password-new = Yeni dosyalar için bir parola yazın veya onları şifrelemeyin.
add-names-encrypted-hint = Arşivin adları şifrelenmiş, bu yüzden yeni dosyalar da onun parolasını alır.
add-unencrypted-hint = Yeni dosyalar, şifrelenmiş olanların yanına şifrelenmeden eklenir.
add-encrypt = Yeni dosyaları şifrele
add-title = { $name } arşivine ekle
add = Ekle
add-into = Hedef klasör
add-into-hint = Arşivin içindeki bir klasör; en üst düzey için boş bırakın. Yoksa oluşturulur.
add-into-top = Arşivin en üst düzeyi
add-already-there = Zaten varsa
add-already-there-hint = Arşivde bir dosyayla aynı yolda bir öğe olduğunda.
add-method-hint = Yeni dosyalar için.
add-level-whole = Arşivin tamamı bu düzeyde yeniden sıkıştırılır.
add-level-own = Arşivin kendi düzeyi, { $level }.
add-protection = Koruma
add-protection-hint = Yeni dosyalar diğerleri gibi şifrelenir ve aynı açma yöntemleri onları açar. Arşivi kimlerin açabileceğini değiştirmek için “Kimler açabilir” komutunu kullanın.
add-drops-signatures = { $count ->
    [one] Ekleme, arşivin içeriğini değiştirir; bu yüzden imzası kaldırılır. Burada yeniden imzalayın.
   *[other] Ekleme, arşivin içeriğini değiştirir; bu yüzden { $count } imzası kaldırılır. Burada yeniden imzalayın.
}
add-sign-hint = Dosyalar eklendikten sonra arşivi imzalayın.

## Updating an archive from a folder.

update-title = { $name } arşivini bir klasörden güncelleştir
update-no-folder = Güncelleştirmede kullanılacak klasörü seçin.
update-nothing = Güncelleştirilecek bir şey yok: arşiv klasörle eşleşiyor.
update-new = Yeni
update-changed = Değişmiş
update-unchanged = Değişmemiş
update-gone = Silinmiş
update-description = Yeni dosyalar eklenir, değişmiş olanlar değiştirilir. Arşivin geri kalanına dokunulmaz.
update = Güncelleştir
update-folder = Klasör
# { $path } is where the folder's files are in the archive: "docs/photos".
update-stored-as = Klasörün dosyaları, Klasör ekle komutunun sakladığı gibi, arşivde { $path }/ altında bulunur.
update-folder-placeholder = Diskteki klasör
update-into-hint = Klasörün eklendiği, arşivin içindeki klasör; en üst düzey için boş bırakın.
update-changes = Değişiklikler
update-remove = Silinmiş dosyaları arşivden çıkar
update-content = İçerikleri karşılaştır (daha yavaş)
update-content-hint = Baytları farklı olan dosya değişmiş sayılır.
update-time-hint = Boyutu veya değiştirme zamanı farklı olan dosya değişmiş sayılır.
update-protection-hint = Yeni dosyalar diğerleri gibi şifrelenir ve aynı açma yöntemleri onları açar.
update-drops-signatures = { $count ->
    [one] Güncelleştirme, arşivin içeriğini değiştirir; bu yüzden imzası kaldırılır. Burada yeniden imzalayın.
   *[other] Güncelleştirme, arşivin içeriğini değiştirir; bu yüzden { $count } imzası kaldırılır. Burada yeniden imzalayın.
}
update-sign-hint = Güncelleştirildikten sonra arşivi imzalayın.
update-plan = Neler değişirdi
update-checking = { $name } denetleniyor…
update-more = { $count ->
    [one] { $count } değişiklik daha
   *[other] { $count } değişiklik daha
}

job-deleting-from = { $name } arşivinden siliniyor
# { $what } is the entry renamed, in the archive { $name }.
job-renaming-in = { $name } arşivinde { $what } yeniden adlandırılıyor

sign-again-deleting = Silme işlemi imzalarını kaldırdı. Yeniden imzalansın mı?
sign-again-renaming = Yeniden adlandırma imzalarını kaldırdı. Yeniden imzalansın mı?
delete-cant-undo = Bu işlem geri alınamaz.
rename-question = { $from }, { $to } olarak yeniden adlandırılsın mı?
rename-new-name = { $name } için yeni ad

## A file opened from an archive and changed in its app.

changed-title = { $name } değişti
changed-question = { $name } arşivinde güncelleştirilsin mi?

## A program opened from an archive.

run-title = { $archive } arşivindeki { $name } çalıştırılsın mı?
run-description = Arşivlerden gelen programlar bilgisayarınıza zarar verebilir. Windows, bir indirmede yaptığı gibi önce onu denetler.
run = Çalıştır

folders-list = Açık klasörler
folders-heading = Klasör olarak açılanlar
folders-copy-of = { $archive } arşivinin bir kopyası
folders-open-name = Aç: { $name }
folders-open-in-explorer = { $path } konumunu Dosya Gezgini'nde aç
folders-open = Aç
folders-close-name = Kapat: { $name }
folders-close-hint = Kapat: klasör kaldırılır
folders-closing-busy = Kapatılıyor…
folders-offer-title = { $name } arşivini klasör olarak aç
folders-offer-description = Windows, isteğe bağlı bir özellik olan Projected File System ile arşivleri klasör olarak gösterebilir. Bu özellik açılsın mı? (Windows izin ister.)
folders-extract-instead = Bunun yerine ayıkla
folders-turn-on = Aç
folders-offer-note = “Bunun yerine ayıkla”, arşivin bir kopyasını klasöre koyar: kopya disk alanı kaplar ve Kapat onu kaldırır.
# Why Windows' Projected File System can't show the archive, and the offer of a copy.
folders-no-projfs-restart-title = Önce Windows'un yeniden başlatılması gerekiyor
folders-no-projfs-restart = Windows'un Projected File System özelliği açıldı ve Windows yeniden başlatıldığında arşivleri klasör olarak gösterecek. BeeZip bunun yerine { $name } arşivinin bir kopyasını klasöre ayıklayabilir.
folders-no-projfs-declined-title = Projected File System açılmadı
folders-no-projfs-declined = Windows bu özelliği açmak için izin alamadı. BeeZip bunun yerine { $name } arşivinin bir kopyasını klasöre ayıklayabilir.
folders-no-projfs-unsupported-title = Bu Windows arşivleri klasör olarak gösteremiyor
folders-no-projfs-unsupported = Windows'un Projected File System özelliği burada kullanılamıyor. BeeZip bunun yerine { $name } arşivinin bir kopyasını klasöre ayıklayabilir.
folders-no-projfs-failed-title = Projected File System kullanılamadı
folders-no-projfs-failed = BeeZip bunun yerine { $name } arşivinin bir kopyasını klasöre ayıklayabilir.
folders-copy-note = Kopya disk alanı kaplar ve Kapat onu kaldırır.
# Fills { $archive } in folders-added-help-put when the archive's name isn't known.
folders-the-archive = arşiv
folders-move-title = { $name } klasöründeki dosyaları şuraya taşı
folders-close-question = { $name } kapatılsın mı?
folders-keep = Tut
folders-put = Arşive koy
folders-move = Taşı…
folders-your-files = Dosyalarınız
folders-more = ve { $count } tane daha
# { $folder } is the folder Keep makes beside the open one: "photos (added)". It stays as it is.
folders-added-help = { $count ->
    [one] Tut, onu klasörün yanındaki “{ $folder }” klasörüne koyar. Taşı…, onu seçtiğiniz bir klasöre koyar.
   *[other] Tut, onları klasörün yanındaki “{ $folder }” klasörüne koyar. Taşı…, onları seçtiğiniz bir klasöre koyar.
}
# $gone is yes when files were deleted from the folder too.
folders-added-help-put = { $gone ->
    [yes] { $count ->
        [one] Arşive koy, onu { $archive } içine koyar ve klasörden silinenleri de oradan çıkarır.
       *[other] Arşive koy, onları { $archive } içine koyar ve klasörden silinenleri de oradan çıkarır.
    }
   *[no] { $count ->
        [one] Arşive koy, onu { $archive } içine koyar.
       *[other] Arşive koy, onları { $archive } içine koyar.
    }
}

## A .bhive's protection: its password, ways in and signers.

password-empty-hint = Parola istemiyorsanız boş bırakın.
password-hide = Parolayı gizle
password-show = Parolayı göster
password-suggest = Öner
password-suggest-hint = Rastgele altı sözcük: yaklaşık 77 bit
password-cost = Tahmin maliyeti
password-cost-standard = Standart: açılması yaklaşık 0,3 sn sürer, 1 GB bellek gerektirir
password-cost-strong = Güçlü: açılması yaklaşık 1 sn sürer, 2 GB bellek gerektirir
filter-certificates = Sertifikalar
filter-certificates-with-keys = Anahtarlı sertifikalar
recipients-pick-title = Sertifikalar için şifrele
recipients-label = Kişiler ve anahtarlar
recipients-hint = Birinin ortak anahtarı veya sertifikası için şifreleyin: o kişi arşivi kendi özel anahtarıyla açar.
recipients-chips = Şifrelendiği alıcılar
# age1… and age1pq1… are how public keys start: keep them.
recipients-placeholder = age1… veya age1pq1… ya da bir kişinin adı
recipients-input = Ortak anahtar veya kişi
recipients-add-contact = Kişi ekle
recipients-add-contact-option = Kişi ekle…
recipients-add-certificate = Sertifika ekle
recipients-add-certificate-option = Sertifika ekle…
certificate-file = Sertifika dosyası…
protection-recovery-key = Kurtarma anahtarı oluştur: diğer her şey başarısız olduğunda arşivi açan, bir kez gösterilen 48 basamak
protection-this-pc = Bu bilgisayarın, TPM'sinde tutulan ve oradan hiç çıkmayan bir anahtarla açmasına izin ver
protection-pin = Bu bilgisayar için PIN
protection-pin-placeholder = PIN (isteğe bağlı)
protection-pin-hint = TPM, PIN'i tahmin edilmeye karşı korur. PIN olmadan, bu bilgisayarda sizin hesabınızla oturum açmış herkes arşivi açabilir.
protection-security-key = Bir güvenlik anahtarının açmasına izin ver: Windows dokunmanızı ister
protection-windows-hello = Windows Hello'nun açmasına izin ver: yüzünüz, parmak iziniz veya PIN'iniz, yalnızca bu bilgisayarda
sign-with-pick-title = Sertifika dosyasıyla imzala
sign-with = Şununla imzala
sign-with-hint = İmza, arşivi kimin oluşturduğunu ve o zamandan beri içinde hiçbir şeyin değişmediğini gösterir.
sign-with-chips = İmzalayanlar
sign-with-none = İmzalama anahtarı yok: Ayarlar'da bir tane oluşturun
sign-with-dont = İmzalanmasın
sign-with-add = İmzalayan ekle…

job-reading-who-can-open = { $name } arşivini kimlerin açabileceği okunuyor
job-removing-way = { $name } arşivinden bir açma yöntemi kaldırılıyor
job-adding-ways = { $name } arşivine açma yöntemleri ekleniyor
job-new-key = { $name } için yeni anahtar oluşturuluyor

## Who can open an encrypted .bhive, and a new key for it.

# A way in, and the name its writer gave it: "Password: work".
way-title = { $kind }: { $label }
new-key-title = Yeni anahtar oluştur
new-key-description = Her dosya yeni bir anahtarla yeniden mühürlenir ve her açma yöntemi yeniden oluşturulur; böylece eski anahtarı saklamış biri sonraki sürümleri açamaz.
new-key-recipients = Bu kişilerin açma yöntemleri yeniden oluşturulsun mu? Arşiv bu kişilerin kim olduğunu söylüyor, ancak arşivin anahtarına sahip olan herkes bunu değiştirmiş olabilir: her anahtarı veya sertifikayı denetleyin.
new-key-recipients-list = Alıcılar
new-key-recipient-own = { $way }, { $name } anahtarınız
new-key-recipient-contact = { $way }, { $name } kişiniz
new-key-certificate = Burada yalnızca sertifikanın konusu, arşivin söylediği hâliyle biliniyor: yeniden oluşturmadan önce sertifikanın sahibiyle denetleyin.
new-key-password-hint = { $count ->
    [one] Parolasını yeniden veya yeni bir parola yazın: eski parola geri okunamaz. Parolayı kaldırmak için boş bırakın.
   *[other] Parolasını yeniden veya yeni bir parola yazın: eski parola geri okunamaz. Arşivin { $count } parolası var; yeni anahtarın bir parolası olur. Parolayı kaldırmak için boş bırakın.
}
new-key-recovery-key = Kurtarma anahtarı, bir kez gösterilen yeni bir anahtarla değiştirilir: eskisi artık çalışmaz.
new-key-security-key = Her güvenlik anahtarı bir dokunma gerektirir.
new-key-windows-hello = Windows Hello yüzünüzü, parmak izinizi veya PIN'inizi ister.
new-key-this-pc = Bu bilgisayar PIN'ini isteyebilir.
new-key-keep-portable = Başka bir bilgisayarda çalışan en az bir açma yöntemi tutun.
who-remove-question = { $way }, { $name } arşivinden kaldırılsın mı?
who-remove-body = Artık arşivi açmayacak. Daha önce açmış biri arşivin anahtarını saklamış olabilir: yeni bir anahtar, bu kişileri sonraki sürümlerin dışında bırakır.
remove = Kaldır
who-title = { $name } arşivini kimler açabilir
who-new-key-hint = Her şeyi yeni bir anahtarla mühürle
who-new-key = Yeni anahtar…
who-add-to-archive = Arşive ekle
who-add-way = Açma yöntemi ekle…
who-reading = Okunuyor…
who-ways = Açma yöntemleri
who-your-key = ({ $name } anahtarınız)
who-contact = ({ $name } kişisi)
who-this-pc-only = Yalnızca bu bilgisayarda.
who-post-quantum = Kuantum sonrası.
who-classic = Klasik: bir kuantum bilgisayar onu açabilir.
who-last-stays = Başka bir bilgisayarda çalışan son açma yöntemi kalır
who-resists-quantum = Kuantum bilgisayarlara dayanıklı: her açma yöntemi kuantum sonrası.
who-doesnt-resist-quantum = Kuantum bilgisayarlara dayanıklı değil: bazı açma yöntemleri klasik anahtar kullanıyor.
who-removing-note = Bir açma yöntemini kaldırmak onu geri almak değildir: arşivi daha önce açmış biri arşivin anahtarını saklamış olabilir. Yeni bir anahtar, bu kişileri sonraki sürümlerin dışında bırakır.
who-add-password = Parola ekle
who-add-password-hint = Parola eklemek istemiyorsanız boş bırakın.

## Unlocking an encrypted .bhive.

unlock-use-security-key = Güvenlik anahtarı veya Windows Hello kullan
unlock-use-this-pc = Bu bilgisayarı veya sertifikanızı kullan
unlock-use-certificate = Sertifikanızı kullan
unlock-use-key = Anahtarınızı kullan
unlock-use-password = Parolayı kullan
unlock-use-recovery-key = Kurtarma anahtarını kullan
unlock-note-security-key = Windows bir dokunma, PIN veya yüzünüzü ister.
unlock-note-pin = Windows bir PIN isteyebilir.
unlock-with-this-pc = Bu bilgisayarla kilidi aç
unlock-pin-warning = Birkaç yanlış PIN'den sonra Windows TPM'yi birkaç saatliğine engeller. Emin değilseniz arşivi başka bir yöntemle açın.
unlock = Kilidi aç
# { $title } is the job's title: "Opening photos.bhive".
unlock-description = { $title }: arşiv şifrelenmiş.
# { $reason } comes from Windows or the TPM, in English.
unlock-failed-because = Açılamadı: { $reason }
unlock-failed = Açılamadı. Yeniden deneyin veya başka bir açma yöntemi kullanın.
unlock-recovery-key-hint = 6 basamaklı 8 grup hâlinde 48 basamak.
unlock-here = Bu bilgisayarda
unlock-elsewhere = Diğer açma yöntemleri
unlock-not-here = { $way }: bu bilgisayarda değil
unlock-this-job = BeeZip yazdıklarınızı yalnızca bu iş için kullanır ve hiçbir zaman kaydetmez.

job-signing = { $name } imzalanıyor
job-removing-signatures = { $name } arşivinden imzalar kaldırılıyor

## A new recovery key, shown once, and the sheet Save and Print write.

recovery-key-sheet-title = { $name } için BeeZip kurtarma anahtarı
recovery-key-sheet-opens = Diğer tüm açma yöntemleri başarısız olduğunda { $path } arşivini açar.
recovery-key-sheet-keep-away = Buna sahip olan herkes arşivi açabilir: arşivden uzakta, güvenli bir yerde saklayın.
recovery-key-sheet-keep = Buna sahip olan herkes arşivi açabilir: güvenli bir yerde saklayın.
recovery-key-copied = Kopyalandı. Başka bir şey kopyalamadan önce güvenli bir yere yapıştırın.
recovery-key-no-clipboard = Panoya erişilemedi. Anahtarı seçip kopyalayın.
# The file Save suggests, from the archive's name without .bhive.
recovery-key-file-name = { $name } kurtarma anahtarı.txt
recovery-key-saved = { $path } konumuna kaydedildi. Dosyayı arşivin yanında değil, başka bir yerde saklayın.
recovery-key-saving = Kurtarma anahtarı kaydediliyor
recovery-key-printed = Yazıcıya gönderildi. Sayfayı güvenli bir yerde saklayın.
recovery-key-title = Kurtarma anahtarınız
recovery-key-description = Diğer tüm açma yöntemleri başarısız olduğunda { $name } arşivini açar. BeeZip onu yalnızca bu kez gösterir ve saklamaz.
recovery-key-copy = Kopyala
recovery-key-save = Kaydet…
recovery-key-print = Yazdır…
recovery-key-keep-hint = Buna sahip olan herkes arşivi açabilir. Arşivden uzak tutun: kâğıtta veya bir parola yöneticisinde.
recovery-key-noted = Not aldım

## Signing a .bhive.

sign-title = { $name } arşivini imzala
sign-description = İmza, arşivin içindekileri kimin oluşturduğunu ve o zamandan beri hiçbir şeyin değişmediğini gösterir. Arşivi kimlerin açabileceğini değiştirmek imzaları korur; dosyalarını değiştirmek imzaları kaldırır.
sign = İmzala
sign-its-signatures = İmzaları
# { $signer } is who signed, { $fingerprint } their key's fingerprint.
sign-remove-signature = { $signer } tarafından atılan imzayı kaldır ({ $fingerprint })
# { $names } are your keys that signed it already, one or more.
sign-already-signed = Arşivi zaten imzalamış anahtarlarınız: { $names }.

job-adding-contact = { $name } kişilerinize ekleniyor

## A .bhive's signatures.

signature-status-valid = Geçerli
signature-status-changed = Eşleşmiyor: arşiv imzalandıktan sonra değişti
signature-status-unknown-algorithm = Denetlenemedi: BeeZip'in bilmediği bir algoritma
signature-status-not-checked = Denetlenemedi
contact-added = { $name } artık kişileriniz arasında
contact-added-body = Bu kişinin imzaları bundan sonra adını gösterir.
contact-adding = Kişi ekleniyor
contact-name = Kişinin adı
contact-name-placeholder = Adı
contact-add = Kişilere ekle
signature-check-certificate = Sistem bu sertifikaya güvenmiyor. Eklemeden önce parmak izini ({ $fingerprint }) imzalayanla telefonda veya yüz yüze denetleyin.
signature-check-fingerprint = Eklemeden önce parmak izini imzalayanla telefonda veya yüz yüze denetleyin.
signatures-title = { $name } üzerindeki imzalar
signature-signed-by = İmzalayan
signature-certificate-for = Sertifikanın sahibi
signature-as-certificate-says = { $subject } (sertifikada yazdığı gibi)
signature-status = Durum
signature-known = Tanınıyor
signature-not-known = Hayır: sizin anahtarınız, kişilerinizden birinin anahtarı veya sistemin güvendiği bir sertifika değil
signature-fingerprint = Parmak izi
signature-certificate-fingerprint = Sertifikanın parmak izi
signature-issued-by = Veren
signature-algorithm = Algoritma
signature-algorithm-post-quantum = { $name }, kuantum sonrası
signature-signed-at = İmzalanma zamanı
signature-claimed = { $time }, imzalayanın beyanına göre: kanıtlanmadı
signature-note = Not
# { $note } comes from the engine, in English.
signature-cant-add = Kişilerinize eklenemez: { $note }.
signature-untrusted = Sistem bu sertifikaya güvenmiyor. İmzaladığı şeye güvenmeden önce parmak izini imzalayanla denetleyin.
signature = İmza
signature-line-certificate-for = { $subject } için sertifika
signature-details = Ayrıntılar…

job-adding-recovery-data = { $name } arşivine kurtarma verileri ekleniyor

## Damage in a .bhive, and its recovery data. { $message } comes from the engine, in English.

damage-looks = { $name } hasarlı görünüyor. Kurtarma verileri onu onarabilir.
damage-looks-because = { $name } hasarlı görünüyor: { $message }. Kurtarma verileri onu onarabilir.
# { $line } says where the damage is and whether the recovery data can mend it.
damage-line = { $name }: { $line }
damage-line-more = { $name }: { $line } { $more }
damage-lost = Onaramadığı kısım kaybolur: { $message }.
damage-reads-in-full = Her öğe hâlâ eksiksiz okunabiliyor.
damage-uncovered = { $name }, kurtarma verilerinin kapsamadığı bir yerde hasarlı.
damage-uncovered-because = { $name }, kurtarma verilerinin kapsamadığı bir yerde hasarlı: { $message }.
damage = Hasar
repair-button = Onar…
damage-has-recovery-data = Kurtarma verileri var; bunlar arşivi onarabilir.
recovery-remove-question = Kurtarma verileri { $name } arşivinden kaldırılsın mı?
recovery-remove-body = BeeZip, küçültmede olduğu gibi arşivi kurtarma verileri olmadan yeniden yazar. Onar bundan sonra arşivdeki hasarı onaramaz.
recovery-none = Yok
recovery-add-button = Kurtarma verileri ekle…
recovery-remove-hint = Arşivi kurtarma verileri olmadan yeniden yaz
recovery-remove-button = Kaldır…
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
recovery-added-text = Kurtarma verileri { $mends }; { $before } → { $after }.
recovery-added = Kurtarma verileri { $name } arşivine eklendi
recovery-add-title = { $name } arşivine kurtarma verileri ekle
recovery-add-description = Kurtarma verileri, Onar komutunun arşivin hasarlı kısımlarını bayt bayt yeniden oluşturmasını sağlar. Dosyanın sonuna eklenir; bu yüzden parola gerektirmez, imzaları korur ve yeni sürüm eklemez.
recovery-adding = Ekleniyor…
# { $line } is its amount and what it mends: "3% · mends up to 128 damaged places".
recovery-has-now = Arşivde şu anda kurtarma verileri var: { $line }. Eklediğiniz veriler arşivin tamamını kapsar; mevcut veriler arşiv küçültülene kadar kalır.
recovery-amount = Miktar
recovery-amount-hint = Arşiv boyutunun bir oranı. Daha fazlası daha çok hasarı onarır ve dosyaya o kadar ekler.

## Repairing a damaged .bhive.

repair-no-file = Yazılacak dosyayı seçin.
repair-same-file = Başka bir dosya seçin veya arşivi yerinde onarın.
repair-lost = { $count ->
    [one] { $count } parçada kurtarma verilerinin onarabileceğinden fazla hasar vardı ve parça olduğu gibi bırakıldı: baytları orada olan dosyalar okunamaz.
   *[other] { $count } parçada kurtarma verilerinin onarabileceğinden fazla hasar vardı ve parçalar olduğu gibi bırakıldı: baytları orada olan dosyalar okunamaz.
}
repair-cut-short = Arşivin bir düzenlemesi yarıda kesilmişti: onarılan arşiv, son tam sürüm olan { $version }. sürüme geri alındı ({ $before } → { $after }).
repair-nothing-mended = { $name } arşivinde hiçbir şey onarılamadı.
repair-nothing-needed = { $name } arşivinde onarılması gereken bir şey yoktu.
# { $rebuilt } is what was rebuilt: "3 damaged places and 1 block of its own recovery data".
repair-rebuilt = Bayt bayt yeniden oluşturulan: { $rebuilt }.
repair-mended-where-it-is = { $name } bulunduğu yerde onarıldı.
repair-title = { $name } arşivini onar
repair-showing = Onarılan arşiv gösteriliyor
repair-open-it = Aç
repair-mended-archive-label = Onarılan arşiv:
repair-description = BeeZip arşivi kurtarma verilerine göre denetler ve hasarlı kısımları bayt bayt yeniden oluşturur.
repair-repairing = Onarılıyor…
repair = Onar
repair-mended-archive = Onarılan arşiv
# { $name } is the new file's name, which stays as it is: "photos (repaired).bhive".
repair-beside = Yanına, { $name } olarak
repair-to-file = Başka bir dosyaya
repair-the-mended-archive = Onarılan arşiv
repair-in-place = { $name } üzerine, yerinde
repair-failing-disk = Arızalı bir diskte, başka bir yerdeki yeni dosya daha güvenlidir.

## The jobs panel, and the line saying what a finished job did.

job-cancelled-line = İptal edildi. Yazılmaya başlanan dosyalar kaldırıldı.
job-cancelled = İptal edildi.
# A line in a job's copied log.
job-log-warning = Uyarı: { $message }
# A line and its notes: "Extracted 3 files, 1.2 MiB, to D:\x (1 skipped, 2 renamed)".
summary-notes = { $text } ({ $notes })
# A line and the archive's size before and after.
summary-sizes = { $text }; { $before } → { $after }
# A line and what follows it, as its own sentence.
summary-then = { $text }. { $more }
edit-would-change = { $count ->
    [one] { $name } arşivinde { $count } öğe değişirdi
   *[other] { $name } arşivinde { $count } öğe değişirdi
}
# Between the parts of a line BeeZip puts together: "added 3 files, replaced 2 entries", "1
# skipped, 2 unchanged". The quotes keep the space after the comma.
list-separator = {", "}
# Between the facts about a certificate in Settings: "Can encrypt and sign; key in this PC's TPM".
list-clause-separator = {"; "}
# The parts of an edit. They're joined with list-separator, and start the line once one of
# edit-done-to, edit-done-in or edit-done-from puts the archive's name after them.
edit-added = { $count ->
    [one] { $count } dosya eklendi
   *[other] { $count } dosya eklendi
}
edit-replaced = { $count ->
    [one] { $count } öğe değiştirildi
   *[other] { $count } öğe değiştirildi
}
edit-removed = { $count ->
    [one] { $count } öğe kaldırıldı
   *[other] { $count } öğe kaldırıldı
}
edit-renamed = { $count ->
    [one] { $count } öğe yeniden adlandırıldı
   *[other] { $count } öğe yeniden adlandırıldı
}
# The last part was added files.
edit-done-to = { $name } arşivine { $parts }
# The last part was replaced or renamed entries.
edit-done-in = { $name } arşivinde { $parts }
# The last part was removed entries.
edit-done-from = { $name } arşivinde { $parts }
edit-nothing = { $name } arşivinde hiçbir şey değişmedi
edit-unchanged = { $count ->
    [one] { $count } dosya değişmedi
   *[other] { $count } dosya değişmedi
}
edit-in-place = yerinde kaydedildi
edit-copied = { $count ->
    [one] { $count } öğe olduğu gibi kopyalandı
   *[other] { $count } öğe olduğu gibi kopyalandı
}
edit-recompressed = { $count ->
    [one] { $count } öğe yeniden sıkıştırıldı
   *[other] { $count } öğe yeniden sıkıştırıldı
}
edit-skipped = { $count ->
    [one] { $count } dosya atlandı
   *[other] { $count } dosya atlandı
}
edit-unencrypted = { $count ->
    [one] { $count } yeni dosya şifrelenmedi
   *[other] { $count } yeni dosya şifrelenmedi
}
summary-volumes = { $count ->
    [one] { $count } parça
   *[other] { $count } parça
}
summary-extract-would = { $count ->
    [one] { $count } öğe { $dest } konumuna ayıklanırdı
   *[other] { $count } öğe { $dest } konumuna ayıklanırdı
}
summary-skipped = { $count } öğe atlandı
summary-renamed = { $count } öğe yeniden adlandırıldı
summary-extracted = { $count ->
    [one] { $count } dosya ({ $size }) { $dest } konumuna ayıklandı
   *[other] { $count } dosya ({ $size }) { $dest } konumuna ayıklandı
}
summary-create-would = { $count ->
    [one] { $count } öğe eklenirdi
   *[other] { $count } öğe eklenirdi
}
# { $what } is the archive's name, or its volumes: "Wrote a.zip: 3 files, 1.2 MiB packed to 400 KiB (33%)".
summary-created = { $count ->
    [one] { $what } yazıldı: { $count } dosya, { $before } boyutundan { $after } boyutuna sıkıştırıldı ({ $ratio })
   *[other] { $what } yazıldı: { $count } dosya, { $before } boyutundan { $after } boyutuna sıkıştırıldı ({ $ratio })
}
summary-tested = { $count ->
    [one] { $count } öğe sorunsuz ({ $size } okundu)
   *[other] { $count } öğenin tümü sorunsuz ({ $size } okundu)
}
summary-versions = { $count ->
    [one] { $count } sürüm
   *[other] { $count } sürüm
}
summary-versions-cut-short = { $count ->
    [one] { $count } sürüm; son düzenleme yarıda kesildi
   *[other] { $count } sürüm; son düzenleme yarıda kesildi
}
summary-compacted = { $count ->
    [one] { $name } küçültüldü, { $count } sürüm tutuldu
   *[other] { $name } küçültüldü, { $count } sürüm tutuldu
}
# { $mends } is what it mends: "mends up to 128 damaged places, or 31.2 MiB in a row".
summary-recovery-data = Kurtarma verileri { $name } arşivine eklendi: { $mends }
summary-convert-would = { $count ->
    [one] { $count } öğe yazılırdı
   *[other] { $count } öğe yazılırdı
}
summary-converted = { $count ->
    [one] { $what } yazıldı: { $count } dosya, { $before } → { $after }
   *[other] { $what } yazıldı: { $count } dosya, { $before } → { $after }
}
summary-converted-left-out = { $count ->
    [one] { $text }; yeni biçimin tutamadığı { $count } öğe dışarıda bırakıldı
   *[other] { $text }; yeni biçimin tutamadığı { $count } öğe dışarıda bırakıldı
}
summary-opened = { $path } açıldı
summary-wrote = { $path } yazıldı
# $quantum is all when every way in is post-quantum, some when some are classic, none for no ways in.
summary-ways = { $quantum ->
    [all] { $count ->
        [one] { $count } açma yöntemi, kuantum sonrası
       *[other] { $count } açma yöntemi, tümü kuantum sonrası
    }
    [some] { $count ->
        [one] { $count } açma yöntemi, bazıları klasik
       *[other] { $count } açma yöntemi, bazıları klasik
    }
   *[none] { $count ->
        [one] { $count } açma yöntemi
       *[other] { $count } açma yöntemi
    }
}
summary-signatures = { $count ->
    [0] Şu anda imza yok
    [one] Şu anda { $count } imza var
   *[other] Şu anda { $count } imza var
}
summary-folders = { $count ->
    [one] { $count } klasör açık
   *[other] { $count } klasör açık
}
summary-projfs-on = Windows Projected File System: açık
summary-projfs-off = Windows Projected File System: kapalı
summary-projfs-restart_needed = Windows Projected File System: Windows yeniden başlatılınca açılacak
summary-projfs-unsupported = Windows Projected File System: burada kullanılamıyor
summary-enabled-on = Windows Projected File System açıldı
summary-enabled-restart_needed = Windows Projected File System açıldı: Windows yeniden başlatılınca çalışır
summary-enabled-declined = Windows Projected File System açılmadı: Windows izin alamadı
summary-key-made = { $name } oluşturuldu ({ $fingerprint })
summary-key-added = { $name } eklendi ({ $fingerprint })
summary-key-deleted = { $name } silindi
summary-key-exported = Anahtar dışarı aktarıldı
summary-keys = { $count ->
    [one] { $count } anahtar
   *[other] { $count } anahtar
}
summary-certificates = { $count ->
    [one] { $count } sertifika
   *[other] { $count } sertifika
}
job-no-clipboard = Panoya erişilemedi
job-no-clipboard-body = Bunun yerine işin metnini seçip kopyalayın.
job-copy-hint = İşin başlığını, sonucunu ve günlüğünü kopyala
job-copied = Kopyalandı
job-progress-bytes = { $done } / { $total }
job-progress-entries = { $count ->
    [one] { $done } / { $count } öğe
   *[other] { $done } / { $count } öğe
}
job-progress-entries-done = { $count ->
    [one] { $count } öğe
   *[other] { $count } öğe
}
job-not-done = Yapılmadı
job-hide-log = Günlüğü gizle
job-log = Günlük ({ $count })
job-show-report = Raporu göster
job-log-label = { $title }: günlük
job-log-more = { $count ->
    [one] { $count } satır daha: Kopyala, günlüğün tamamını alır.
   *[other] { $count } satır daha: Kopyala, günlüğün tamamını alır.
}
jobs-none = İş yok
jobs-finished = { $count ->
    [one] { $count } tamamlanan iş
   *[other] { $count } tamamlanan iş
}
jobs-running = { $count ->
    [one] { $count } iş çalışıyor
   *[other] { $count } iş çalışıyor
}
jobs = İşler
jobs-resize = İşler bölmesini yeniden boyutlandır
jobs-clear = Bitenleri temizle
jobs-hide = Gizle
jobs-show = Göster
jobs-list = İş listesi

## The report of an extraction that met unsafe entries.

report-title = Saklandığı gibi ayıklanmayan öğeler
# { $title } is the job's title, { $error } what went wrong.
report-description = { $title }: { $error }
report-skipped = Atlanan ({ $count })
report-renamed = Yeniden adlandırılan ({ $count })
# Between an entry's name in the archive and the name it was written as.
report-became = şu adla yazıldı:
report-empty = Rapor boş.

## The job window, which runs a command from Explorer's menu.

repair-failed-unmendable = { $line } Hiçbir şey yazılmadı. Kurtarma verilerinin onaramadığı kısım kaybolur; ayıklama yine de hasarın ulaşmadığı her dosyayı çıkarır.
job-window-not-extracted = Ayıklanmadı: imzalandıktan sonra değişti.
job-window-changed-title = { $name } imzalandıktan sonra değişti
job-window-dont-extract = Ayıklanmasın
job-window-extract-anyway = Yine de ayıkla
job-window-changed-warning = Ayıkladığınız şey, imzalayanın oluşturduğu şey olmayabilir.
job-window-already-there = { $name } zaten var
job-window-skip = Atla
job-window-keep-both = İkisini de tut
job-window-replace = Değiştir
job-window-add-to-it = Buna ekle
job-window-add-to-it-hint = “Buna ekle”, dosyaları bu arşive ekler ve içinde zaten olanları size sorar.
job-window-keep-both-hint = “İkisini de tut”, { $name } dosyasını onun yanına yazar.
# How long a job has left: "2 min left".
job-time-left = { $time } kaldı
job-window-open-folder = Klasörü aç
job-window-skipped = Atlandı: arşiv olduğu gibi bırakıldı.
job-window-done = Bitti
job-window-cancelled = İptal edildi
job-window-failed = { $title }: başarısız oldu
job-window-some-failed = Bitti; { $count } adımdan { $failed } tanesi başarısız oldu
# Which step runs: "2 of 3".
job-window-position = { $position } / { $count }
job-window-results = Sonuçlar

## Password and overwrite prompts.

password-needed = Parola gerekli
# { $title } is the job's title, { $name } the encrypted entry.
password-entry-encrypted = { $title }: “{ $name }” şifrelenmiş.
password-this-job = BeeZip parolayı yalnızca bu iş için kullanır ve hiçbir zaman kaydetmez.
overwrite-Replace = Değiştir
overwrite-ReplaceAll = Tümünü değiştir
overwrite-Skip = Atla
overwrite-SkipAll = Tümünü atla
overwrite-Rename = İkisini de tut
overwrite-already-in = { $name }, { $archive } arşivinde zaten var
overwrite-exists = Bu adda bir dosya var
# “name (1).txt” is how BeeZip names the new one: keep the (1).
overwrite-adding-hint = “Değiştir”, yeni dosyayı eskisinin yerine koyar; “İkisini de tut”, yeni dosyayı “ad (1).txt” gibi yeni bir adla ekler.
overwrite-extracting-hint = “İkisini de tut”, dosyayı “ad (1).txt” gibi yeni bir adla ayıklar.

## The benchmark. Codec names (zstd, xz) and "xz -6", a codec at a level, stay as they are.

# Threads: every logical CPU.
bench-all = tümü
bench-cell-all-threads = { $cell }, tüm iş parçacıkları
bench-cell-threads = { $count ->
    [one] { $cell }, { $count } iş parçacığı
   *[other] { $cell }, { $count } iş parçacığı
}
bench-mbps = { $speed } MB/sn
bench-seconds = { $seconds } sn
bench-speed-across = Gösterilen hız
bench-compression-speed = Sıkıştırma hızı
bench-decompression-speed = Açma hızı
bench-codecs = Codec'ler
# The chart's markers: a circle, a square and a diamond.
bench-markers = ● 1 iş parçacığı · ■ birkaç iş parçacığı · ◆ tüm iş parçacıkları
bench-empty = Her hücre bittikçe burada gösterilir.
bench-axis-compression = Sıkıştırma hızı, MB/sn (logaritmik ölçek)
bench-axis-decompression = Açma hızı, MB/sn (logaritmik ölçek)
bench-axis-size = Sıkıştırma sonrası boyut (küçük olan yukarıda)
bench-tip-size = Boyutun { $percent } kadarı ({ $size })
bench-tip-compressing = Sıkıştırma: { $speed }, { $memory } bellek
bench-tip-decompressing = Açma: { $speed }, { $memory } bellek
bench-results = Kıyaslama sonuçları
bench-codec = Codec
bench-compressing = Sıkıştırma
bench-decompressing = Açma
bench-memory-compressing = Sıkıştırma belleği
bench-memory-decompressing = Açma belleği
bench-time = Süre
# { $error } comes from the engine, in English.
bench-cell-failed = Başarısız: { $error }
bench-grid-default = Yaygın codec'ler ve düzeyler (yaklaşık 10 saniye)
bench-grid-full = Her codec, her düzeyde (birkaç dakika)
bench-grid-threads = 1, 4 ve tüm iş parçacıklarında zstd ve xz (64 MB, yaklaşık bir dakika)
bench = Kıyaslama
bench-pick-title = Bir dosya üzerinde kıyaslama
bench-description = Her codec bellekteki bir örneği sıkıştırır ve açar. Hiçbir şey yazılmaz.
bench-sample = Örnek
bench-sample-own = BeeZip'in kendi örneği: 8 MB metin, JSON, kod, ikili tablolar ve rastgele baytlar
bench-sample-file = Bir dosya, baştan sona 16 dilim hâlinde okunur
bench-file = Dosya
bench-cells-label = Hücreler
bench-cancelled = { $cells ->
    [one] { $cells } hücreden sonra iptal edildi, { $secs } sn.
   *[other] { $cells } hücreden sonra iptal edildi, { $secs } sn.
}
bench-done = { $cells ->
    [one] { $cpus } mantıksal CPU üzerinde { $secs } sn içinde { $cells } hücre.
   *[other] { $cpus } mantıksal CPU üzerinde { $secs } sn içinde { $cells } hücre.
}
bench-failed = { $count } hücre başarısız oldu.
bench-cell-of = Hücre { $cell } / { $count }: { $current }
bench-preparing = Örnek hazırlanıyor…

## About BeeZip, and the update banner.

about-notices-failed = Bildirimler yüklenemedi. THIRD_PARTY_NOTICES.md dosyası BeeZip.exe dosyasının yanında.
about-loading = Yükleniyor…
about-checking = Denetleniyor…
about-up-to-date = BeeZip { $version } en yeni sürüm.
about-available-download = BeeZip { $version } kullanılabilir: sekmelerin altındaki şerit onu indirir.
about-available-install = BeeZip { $version } kullanılabilir: sekmelerin altındaki şerit onu yükler.
about-store = BeeZip'in bu kopyasını Microsoft Store güncel tutar.
about-check = Güncelleştirmeleri denetle
about-update-check = Güncelleştirme denetimi
about-title = BeeZip hakkında
# { $platform } and { $profile } come from the build, in English: "windows-x86_64", "release".
about-version = BeeZip { $version }, { $platform }, { $profile } derlemesi.
about-version-commit = BeeZip { $version }, { $platform }, { $profile } derlemesi, commit { $commit }.
about-license = MIT veya Apache-2.0 lisansı altında lisanslanmıştır; seçim sizindir.
about-formats = Biçimler
about-read = Okuma
about-encrypt = Şifreleme
about-codecs = Codec'ler: { $codecs }. Her biçim parçalara bölünebilir (“a.zip.001”…) ve bölünmüş bir arşiv herhangi bir parçasından açılır.
about-notices = Üçüncü taraf bildirimleri
update-downloading-share = İndiriliyor… { $share }
update-downloading = İndiriliyor…
update-waiting = { $count ->
    [one] Bir işin bitmesi bekleniyor…
   *[other] { $count } işin bitmesi bekleniyor…
}
update-installing = Yükleniyor; BeeZip yeniden başlatılıyor…
update-available = BeeZip { $version } kullanılabilir.
update-whats-new = Yenilikler
update-download = İndir
update-when-jobs-finish = İşler bitince güncelleştir
update-and-restart = Güncelleştir ve yeniden başlat

## Copy as CLI.

cli-no-clipboard = Panoya erişilemedi. Yukarıdaki satırı seçip kopyalayın.
cli-copy-hint = Aynı işi yapan beezip komutunu kopyala
cli-copy = CLI olarak kopyala
cli-password-left-out = Parola dahil edilmedi; komut parolayı sorar.

## The preview pane.

preview-too-big = Bu görüntü 16 MB sınırını aşıyor; önizlenemeyecek kadar büyük. Açmak için ayıklayın.
preview-cancelled = Önizleme iptal edildi.
preview-first-64k = İlk 64 KB gösteriliyor.
# UTF-8 is a text encoding; � is the character shown in place of bytes that aren't text.
preview-lossy = Bazı baytlar UTF-8 değildi ve � olarak gösteriliyor.
preview-load-more = Daha fazla yükle
preview-sha256-no-clipboard = Bunun yerine SHA-256 değerini seçip kopyalayın.
preview-copy-sha256 = SHA-256 değerini kopyala
preview-copy-sha256-hint = Dosyanın SHA-256 değerini kopyala
preview-select = Önizlemek için bir dosya seçin.
preview-solid = Bu arşiv katı: bir dosyayı önizlemek için bloğunda ondan önce saklanan her şeyin çözülmesi gerekir; bu biraz sürebilir.
preview-files = Dosyaları önizle

## The palette, and the form for a command. Commands and their arguments are named and
## described as the CLI does, in English.

palette-commands = Komutlar
palette-placeholder = Bir komut veya eylem yazın…
palette-no-match = Eşleşen komut yok.
# The list of what matches what was typed, for screen readers.
palette-matches = Öneriler
form-no-arguments = Bu komut bağımsız değişken almaz.
form-choose = Seç…
form-default = Varsayılan
form-one-per-line = Her satıra bir tane

## The edge between two panes. { $label } says what it resizes: "Resize the tree".

splitter-hint-width = { $label } (varsayılan genişlik için çift tıklayın)
splitter-hint-height = { $label } (varsayılan yükseklik için çift tıklayın)

## Settings → Keys. age1…, age1pq1… and bzsig1… are how keys start: keep them.

key-kind-post-quantum = Arşivleri açar, kuantum sonrası (age1pq1…)
key-kind-classic = Arşivleri açar, klasik (age1…), eski age araçları için
key-kind-signing = Arşivleri imzalar (bzsig1…)
key-kind-short-post-quantum = Arşivleri açar, kuantum sonrası
key-kind-short-classic = Arşivleri açar, klasik
key-kind-short-signing = Arşivleri imzalar
key-kind-short-certificate = Sertifika
# { $who } is whose the certificate says it is.
contact-certificate-issued = { $who }, veren: { $issuer }
contact-certificate-self = { $who }, kendinden imzalı
contact-certificate-until = { $text }, geçerlilik sonu: { $day }
contact-certificate-expired = { $text }, süresi doldu: { $day }
keys-sealed-windows = Özel anahtarlar, hesabınız için Windows tarafından mühürlü tutulur ve siz yedeklemedikçe bu bilgisayardan hiçbir zaman çıkmaz.
keys-sealed-macos = Özel anahtarlar giriş anahtar zincirinizde tutulur ve siz yedeklemedikçe bu Mac'ten hiçbir zaman çıkmaz.
keys-sealed-other = Özel anahtarlar, age ve ssh araçlarında olduğu gibi yalnızca sizin okuyabileceğiniz dosyalarda tutulur.
keys-no-clipboard-body = Pencereye tıklayıp yeniden deneyin.
keys-backup-title = { $name } anahtarını yedekle
keys-backup-description = Buna sahip olan herkes, anahtarın açtığı her şeyi açabilir veya sizin adınıza imzalayabilir. Çevrimdışı, güvenli bir yerde saklayın.
keys-private-copied = Özel anahtar kopyalandı
keys-certificate-copied = { $name } için sertifika kopyalandı
keys-public-copied = { $name } için ortak anahtar kopyalandı
keys-show-private-question = { $name } için özel anahtar gösterilsin mi?
keys-show-private-body = { $signing ->
    [yes] Buna sahip olan herkes, anahtarın açtığı her şeyi açabilir veya sizin adınıza imzalayabilir.
   *[no] Buna sahip olan herkes, anahtarın açtığı her şeyi açabilir.
}
keys-show-it = Göster
keys-delete-own-signing = Artık bu anahtarla imzalayamayacaksınız.
keys-delete-own = Yalnızca bu anahtarın açtığı arşivler artık açılamaz.
keys-delete-contact = Oluşturduğunuz arşivlerde bu kişi artık önerilmez.
keys-delete-question = { $name } silinsin mi?
# { $kind } is what the key is for: "Opens archives, post-quantum".
keys-kind-added = { $kind }, eklenme: { $date }
# { $reason } comes from the system, in English.
keys-refused = İmzalarını tanır; arşivler bu kişi için şifrelenemez: { $reason }
keys-copy-certificate = { $name } için sertifikayı kopyala
keys-copy-public = { $name } için ortak anahtarı kopyala
keys-copy-certificate-hint = Sertifikayı kopyala (PEM)
keys-copy-public-hint = Paylaşmak için ortak anahtarı kopyala
keys-backup-hint = Yedeklemek için özel anahtarı göster
keys-backup = Yedekle…
keys-delete-name = Sil: { $name }
keys-ready = { $name } hazır
keys-ready-signing = “Şununla imzala” altında seçin.
keys-ready-share = Başkalarının sizin için şifreleyebilmesi için ortak anahtarını paylaşın.
keys-make = Anahtar oluştur
keys-name-placeholder = Bir ad, örneğin İş
keys-what-for = Ne için
keys-make-button = Oluştur
keys-add = Anahtar veya sertifika ekle
filter-keys-certificates = Anahtarlar ve sertifikalar
keys-one-of-yours = { $name } sizin anahtarlarınızdan biri
keys-add-hint = Bir ortak anahtar (age1…, age1pq1…, bzsig1…) veya birinin sertifikası (.cer, .crt, .der, .pem) kişi olarak eklenir; özel anahtar ise sizin anahtarınız olur.
keys-whose = Kime ait
keys-paste-instead = Bunun yerine yapıştır
keys-key = Anahtar
keys-paste-placeholder = Anahtarı veya sertifikayı buraya yapıştırın
keys-from-file = Dosyadan…
# What a certificate can do, and where its private key is; joined with semicolons.
certificate-can-both = Şifrelemede ve imzalamada kullanılabilir
certificate-can-encrypt = Şifrelemede kullanılabilir
certificate-can-sign = İmzalamada kullanılabilir
certificate-cant = Kullanılamaz
certificate-key-software = özel anahtarı burada
certificate-key-smart-card = özel anahtarı bir akıllı kartta
certificate-key-tpm = özel anahtarı TPM'de
certificate-key-file = özel anahtarı bir dosyada
certificate-no-key = burada özel anahtarı yok
certificate-untrusted = sistem tarafından güvenilmiyor
certificate-expired = süresi dolmuş
certificates-list-failed = Sertifikalar listelenemedi: { $error }
# Personal and Other People are Windows' certificate stores, as Windows names them.
certificates-none-windows = Kişisel veya Diğer Kişiler depolarındaki hiçbir sertifika şifreleme veya imzalama yapamıyor.
certificates-none-macos = Anahtar zincirinizdeki hiçbir sertifika şifreleme veya imzalama yapamıyor.
certificates-none-other = Linux'ta sertifikalar dosyalardan gelir: “Kişiler ve anahtarlar” altında bir tane seçin.
certificates-title = Sertifikalar
# { $algorithm } is the key's algorithm: "RSA 3072".
certificate-line = Veren: { $issuer }, { $algorithm }, geçerlilik sonu: { $date }
certificate-line-store = Veren: { $issuer }, { $algorithm }, geçerlilik sonu: { $date }, depo: { $store }
certificate-store-other-people = Diğer Kişiler
certificate-store-personal = Kişisel
certificate-cant-encrypt = Şifreleyemez: { $reason }
keys-yours = Anahtarlarınız
# { $sealed } says where the private keys are kept.
keys-yours-description = Arşivlerin şifrelenebileceği anahtarlar ve arşivleri imzalayan anahtarlar. { $sealed }
keys-list-failed = Anahtarlarınız listelenemedi: { $error }
keys-none = Henüz anahtar yok.
keys-contacts = Kişiler
keys-contacts-description = Diğer kişilerin ortak anahtarları ve sertifikaları, adlarıyla: onlar için şifrelemek ve imzalarını tanımak için.
keys-no-contacts = Henüz kişi yok.
certificates-description = Sistemdeki, arşivleri şifreleyebilen veya imzalayabilen sertifikalar.

## Why an entry wasn't extracted, after its path in the report. English shows BeeZip's short
## names for the reasons, as the command line does; another language can say each in words:
## traversal is a path that climbs out with `..`, outside-dest one that leads outside the
## destination, not-newer an existing file that is as new.

skip-reason-traversal = yol “..” ile hedefin dışına çıkıyor
skip-reason-outside-dest = yol hedefin dışına çıkıyor
skip-reason-links-disabled = bağlantılar kapalı
skip-reason-link-outside = bağlantı hedefin dışını gösteriyor
skip-reason-link-target-missing = bağlantının hedefi yok
skip-reason-invalid-path = geçersiz yol
skip-reason-unsupported = desteklenmiyor
skip-reason-unreadable = okunamıyor
skip-reason-exists = zaten var
skip-reason-not-newer = var olan dosya daha eski değil
skip-reason-blocked = engellendi
skip-reason-link-failed = bağlantı oluşturulamadı
