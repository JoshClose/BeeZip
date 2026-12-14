<!--
BeeZip's Microsoft Store listing in Turkish (tr), translated by Claude (AI) from listing/en.md.
packaging/store/listing.md says where each field goes in Partner Center. Each `## Field` is
Partner Center's name for it in its listing CSV. Keep each paragraph on one line, as Partner
Center takes plain text. Limits: ShortDescription 1,000 characters, Description 10,000, each
Feature 200, up to 7 SearchTerms, ReleaseNotes 1,500.
-->
# BeeZip in the Microsoft Store: Türkçe

## ShortDescription

Dosya Gezgini'nin sağ tıklama menüsünden veya hızlı bir masaüstü uygulamasından arşivleri açın, ayıklayın ve oluşturun: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, sanal diskler ve daha onlarca biçim, ayrıca BeeZip'in kendi biçimi .bhive; şifreleme, imzalar ve kurtarma verileriyle. 33 dilde. Bir `beezip` komut satırı ve yapay zekâ asistanları için bir MCP sunucusu da birlikte gelir.

## Description

BeeZip, Windows için bir arşiv yöneticisidir ve Intel, AMD veya ARM işlemcili bilgisayarlarda çalışır. Dosyaları ayıklamak veya sıkıştırmak için Dosya Gezgini'nde sağ tıklayın ya da arşivleri BeeZip'in kendi penceresinde açarak içlerine bakın, önizleyin, ayıklayın, düzenleyin ve dönüştürün.

Dosya Gezgini'nin sağ tıklama menüsü, Windows 10 ve 11'de

BeeZip ile aç, Klasör olarak aç, Buraya ayıkla, "a\" klasörüne ayıkla, Şuraya ayıkla…, Arşivi test et, "a.zip" arşivine ekle, "a.bhive" arşivine ekle, "a.7z" arşivine ekle, "a.tar.zst" arşivine ekle ve Sıkıştır…; bir veya birden çok dosya ve klasör için, ayrıca klasör olarak açtığınız bir arşiv için Kapat. Buraya ayıkla akıllıdır: birden fazla öğe içeren bir arşiv, adını taşıyan bir klasöre ayıklanır. Her iş, ilerlemesini gösteren, gerektiğinde parolayı ve zaten var olan dosyalarla ne yapılacağını soran küçük bir pencerede çalışır. Hangi öğelerin gösterileceğini Ayarlar'da seçin. Dosya Gezgini'nin önizleme bölmesi açıkken bir arşivi seçtiğinizde içindekiler görünür.

Büyük arşivler için bir masaüstü uygulaması

Her arşiv için bir sekme; klasör ağacı, öğeler ve metin, onaltılık veya görüntü önizlemesiyle. Bir milyon öğe beklemeden listelenir. Her şeyi veya seçtiklerinizi ayıklayın, öğeleri Dosya Gezgini'ne sürükleyin, bir öğeyi kendi uygulamasında açıp değişikliklerinizi arşive geri koyun. Zip, 7z, tar, cpio ve ar arşivlerini yerinde düzenleyin ve bir arşivi diskteki bir klasörden güncelleştirin: yeni ve değiştirilen dosyalar arşive eklenir. Test etme, bilgiler, dönüştürme ve kıyaslama. Açık ve koyu temalar. Bir arşivi her programın kullanabileceği bir klasör olarak açın ve kapattığınızda değişikliklerinizi arşive geri koyun.

BeeZip'in kendi biçimi: .bhive

Bir .bhive arşivi, adlarıyla birlikte, istediğiniz sayıda açma yöntemiyle şifrelenebilir: parola, 48 basamaklı kurtarma anahtarı, birinin ortak anahtarı, sertifika veya bu bilgisayarın TPM'sinde tutulan bir anahtar. Kimin oluşturduğunu göstermek için imzalanabilir. Hasarı onaran kurtarma verileri taşıyabilir. Ona ekleme yaptığınızda yalnızca eklediğiniz yazılır ve her düzenleme bir sürüm olarak tutulur. Her dosyanın bir SHA-256 değeri vardır ve arşivde zaten bulunan bir dosya yalnızca bir kez saklanır.

Biçimler

.bhive, zip (AES-256 ile), 7z (adları da gizleyen AES-256 ile), tar, cpio, ar, CAB, ISO 9660, squashfs ve DMG biçimlerini, ayrıca gzip, bzip2, xz, Zstandard, LZ4, Brotli ve diğerleriyle sıkıştırılmış tar arşivlerini okur ve yazar. RAR 1.5 ile 7 arasındaki sürümleri, Debian paketlerini, RPM paketlerini, LHA, UDF ve XAR arşivlerini, Windows'un WIM ve ESD görüntülerini, MSI yükleyicilerini ve bunların yamalarını, dönüşümlerini ve birleştirme modüllerini, NSIS yükleyicilerini, CHM yardım dosyalarını, sanal diskleri (VHD, VHDX, VMDK, QCOW2, VDI) ve bunların içindeki diskleri ve dosya sistemlerini (GPT, MBR, FAT, NTFS, ext, HFS+, APFS) okur. Bölünmüş ve kendiliğinden ayıklanan arşivler herhangi bir parçasından açılır. BeeZip bunların her birini kendisi okur ve başka hiçbir program çalıştırmaz.

Varsayılan olarak dikkatli

Ayıkladığınız klasörün dışına çıkmaya çalışan yollar reddedilir, bir iş iptal edildiğinde yarım yazılmış dosyalar kaldırılır, indirdiğiniz dosyalar ayıklandığında Windows'un indirme işaretini (Mark of the Web) korur ve değiştirebileceğiniz sınırlar, aşırı büyüyen arşivleri durdurur.

Kendi dilinizde

Uygulama, Dosya Gezgini'nin menüsü ve önizleme bölmesi, Windows görüntüleme dilini veya Ayarlar'da seçtiğiniz dili izler: İngilizce, Bulgarca, Çince (Basitleştirilmiş ve Geleneksel), Hırvatça, Çekçe, Danca, Felemenkçe, Estonca, Fince, Fransızca, Almanca, Yunanca, Macarca, İtalyanca, Japonca, Korece, Letonca, Litvanca, Norveççe, Lehçe, Portekizce (Brezilya ve Portekiz), Rumence, Rusça, Sırpça, Slovakça, Slovence, İspanyolca, İsveççe, Tayca, Türkçe ve Ukraynaca. Komut satırı İngilizce kalır.

Komut satırı ve yapay zekâ asistanları için

`beezip` her terminalde çalışır: betikler için JSON çıktısıyla listeleme, ayıklama, oluşturma, test etme ve dönüştürme. `beezip mcp` aynı komutları Claude gibi yapay zekâ asistanlarına sunar ve yalnızca izin verdiğiniz klasörlerin altına yazar.

BeeZip, MIT veya Apache 2.0 lisansı altında açık kaynaklıdır.

## Features

1. Dosya Gezgini'nin sağ tıklama menüsünden ayıklayın ve sıkıştırın; Windows 10 ve 11'de
2. Akıllı Buraya ayıkla: birden fazla öğe içeren her arşiv için bir klasör
3. Açtığı biçimler: zip, 7z, RAR, tar, ISO, CAB, MSI, WIM, ESD, DMG, sanal diskler ve daha onlarcası
4. Şifrelemeli .bhive, zip ve 7z arşivleri ile gzip, xz, Zstandard ve diğerleriyle sıkıştırılmış tar arşivleri oluşturur
5. Sekmeler, klasör ağacı, önizlemeler ve beklemeden listelenen bir milyon öğe sunan bir masaüstü uygulaması
6. .bhive, zip, 7z ve tar arşivlerini düzenleyin: öğeleri yerinde ekleyin, silin ve yeniden adlandırın
7. Öğeleri Dosya Gezgini'ne sürükleyin veya birini kendi uygulamasında açıp değişikliklerinizi geri koyun
8. Her terminalde `beezip` komut satırı, betikler için JSON çıktısıyla
9. Yapay zekâ asistanları için, izin verdiğiniz klasörlerle sınırlı bir MCP sunucusu
10. Varsayılan olarak güvenli: dışarı çıkan yollar reddedilir, indirme işareti korunur, iptal edilen işler temizlenir
11. Açık ve koyu temalar, komut paleti ve her iletişim kutusunda CLI olarak kopyalama
12. Açık kaynak; reklam yok, hesap yok, veri toplanmaz
13. Bir .bhive arşivini parola, ortak anahtarlar, sertifikalar veya bu bilgisayarın TPM'si ile şifreleyin ve imzalayın
14. Hasarlı bir .bhive arşivini onaran kurtarma verileri ve her düzenleme için tutulan bir sürüm
15. Bir arşivin içindekileri Dosya Gezgini'nin önizleme bölmesinde görün
16. Bir arşivi her programın kullanabileceği bir klasör olarak açın
17. 33 dilde; Windows görüntüleme dilini veya Ayarlar'daki seçiminizi izler

## SearchTerms

- zip
- 7z
- rar
- arşiv
- ayıklama
- sıkıştırma
- çıkartma

## ReleaseNotes

BeeZip 1.0.0, ilk kararlı sürümdür. Artık 33 dilde ve ARM işlemcili bilgisayarlarda da kullanılabilir. Arşivler, her programın kullanabileceği klasörler olarak açılır, Dosya Gezgini'nin önizleme bölmesi bir arşivin içindekileri gösterir; bir .bhive ise her düzenlemeyi bir sürüm olarak tutar ve hasarı onaran kurtarma verileri taşıyabilir.

## AdditionalLicenseTerms

BeeZip açık kaynaklıdır ve tercihinize göre MIT Lisansı veya Apache Lisansı 2.0 altında lisanslanmıştır. Kaynak kodu ve lisans metinleri: https://github.com/JoshClose/BeeZip
