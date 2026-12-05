# Akademik Teşvik Takip

Akademik teşvik başvurusu için **makale, bildiri, kitap / kitap bölümü, atıf ve proje** faaliyetlerinizi ve
kanıt belgelerini yıl bazında takip eden masaüstü uygulaması (Python + PySide6). Tüm veriler bilgisayarınızda,
seçtiğiniz tek bir **arşiv klasöründe** durur. Belgeler de bu klasörde yıl / kategori / indeks düzeninde
otomatik olarak dosyalanır.

## Özellikler

- **Google Akademik'ten eser çekme:** Profil bağlantınızı verirsiniz, tüm eserleriniz listelenir. Tür ve
  indeksi **siz seçip onaylarsınız**; son onayınız olmadan hiçbir eser kaydedilmez (ayrıntılar aşağıda).
- **Eser kütüphanesi:** Tüm makale, bildiri ve kitaplarınızı yayın yılından bağımsız olarak bir kez tanımlarsınız.
  BibTeX ile de toplu içe aktarma yapabilirsiniz (Scopus, WoS, ORCID ve Zotero bu biçimi verir).
- **Makaleler:** SCI, Scopus, ESCI, TR Dizin, Uluslararası Diğer ve Ulusal indeksleri, isteğe bağlı Q değeri,
  makalenin ilk sayfası. Çok sayfalı bir PDF eklerseniz uygulama yalnızca ilk sayfayı ayırmayı önerir.
- **Bildiriler:** CPCI, Uluslararası ve Ulusal indeksleri. Tam metin, katılım belgesi, uluslararası olduğuna dair
  belge ve bildiri kitapçığı linki tutulur.
- **Kitaplar / bölümler / editörlük:** BKCI, Uluslararası ve Ulusal indeksleri. Kitap PDF'i, sözleşme, davet
  mektubu, editör daveti ve kabul belgesi tutulur.
- **Atıflar:** Her atıf ayrı bir kayıttır ve tanımlı eserlerinizden birine bağlanır. Atıf yılı ve atıf yapan
  yayının indeksi girilir. Üç kanıt dosyası tutulur: atıf yapan yayının ilk sayfası, atıfın yapıldığı sayfa ve
  kaynakçadaki yeri.
  - *"Atıf yapan yayının PDF'inden doldur"* düğmesine tek PDF verirsiniz; uygulama bu üç sayfayı görüntü olarak
    ayırır. Kaynakça ve atıf sayfalarını kendisi bulmaya çalışır, siz yalnızca kontrol edersiniz.
  - **Eser × indeks atıf sayısı tablosu** ("A makalesi, 2026, Scopus: 4" gibi) otomatik çıkar.
  - Kendine atıflar işaretlenir ve sayımlara dahil edilmez.
  - *"Kaydet ve yeni atıf ekle"* ile aynı esere art arda atıf girilir.
- **Projeler:** TÜBİTAK, Uluslararası ve Ulusal indeksleri. Sözleşme, görev belgesi ve rapor tutulur. Çok yıllı
  projeler belgeleriyle birlikte başka bir yıla kopyalanabilir.
- **Özet ve eksik belge listesi:** Seçilen yıl için kategori ve indeks bazında sayılar ile eksik belge ya da
  bilgisi olan kayıtlar gösterilir.
- **Dışa aktarma:** Yılın Excel özeti ve yıl klasörünün ZIP'i (Excel özeti içinde) alınabilir, tüm arşiv ZIP
  olarak yedeklenebilir.
- Tüm belge alanları **PDF, JPEG ve PNG** kabul eder ve sürükle-bırak desteklenir.

## Kurulum ve çalıştırma

### Windows

1. [python.org](https://www.python.org/downloads/) adresinden **Python 3.10 veya daha yenisini** kurun.
   Kurulumun ilk ekranında **"Add python.exe to PATH"** seçeneğini işaretleyin.
2. Bu klasördeki **`Baslat_Windows.bat`** dosyasına çift tıklayın. İlk açılışta gerekli paketler indirilir
   (bir kez, birkaç dakika). Sonraki açılışlar hızlıdır.
3. *(İsteğe bağlı)* Python gerektirmeyen bir `.exe` için **`Exe_Olustur_Windows.bat`** dosyasını çalıştırın.
   Sonuç `dist\AkademikTesvikTakip\AkademikTesvikTakip.exe` olur. Bu klasörü istediğiniz yere taşıyıp masaüstüne
   kısayol koyabilirsiniz.

### macOS / Linux

`Baslat_Mac_Linux.command` dosyasını çalıştırın. macOS'ta çift tıklayın; ilk seferde sağ tık → *Aç*.
Linux'ta terminalde `./Baslat_Mac_Linux.command` yazın.

### Elle

```bash
python -m venv .venv
# Windows: .venv\Scripts\activate      macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
python main.py
```

## Önerilen kullanım akışı

1. İlk açılışta arşiv klasörünü seçin. Varsayılan konum: *Belgeler/Akademik Teşvik Arşivi*.
2. Özet sayfasındaki **Başlarken** bölümünden *Google Akademik profilimden çek* düğmesine basın ve
   eserlerinizi kontrol edip onaylayın. Elle ya da BibTeX dosyasından da ekleyebilirsiniz.
3. Yıl seçicisini başvuru yılına (ör. **2026**) getirin.
4. **Atıflar** sayfasında *+ Yeni atıf* deyin. Üstteki tabloda bir esere çift tıklarsanız o esere hızlıca atıf
   eklersiniz.
5. O yılın bildiri, kitap ve projelerini ekleyin.
6. **Özet** sayfasındaki eksik listesi boşalana kadar belgeleri tamamlayın.
7. *Dışa aktar* menüsünden Excel özetini ya da yıl klasörünün ZIP'ini alın.

## Google Akademik'ten eser çekme

*Başlarken* bölümündeki **Google Akademik profilimden çek** düğmesi, *Kayıt* menüsü (Ctrl+G) ya da eser
sayfalarındaki **İçe aktar** düğmesiyle açılır.

1. **Profil bağlantısı:** Google Akademik'te profilinizi açıp adres çubuğundaki bağlantıyı yapıştırın
   (`…citations?user=XXXXXXXXXXXX…`). Kimlik arşivde saklanır, sonraki çekişlerde hazır gelir.
2. **Çekme:** Tüm eserler sayfa sayfa okunur. *"Ayrıntı sayfalarını da oku"* seçiliyse her eserin sayfası da
   açılır; bu sayede tür (dergi / konferans / kitap), tam yazar listesi ve cilt/sayı/sayfa daha doğru gelir.
   Google'ı yormamak için istekler arasında 1–2 sn beklenir. Arşivde zaten kayıtlı eserlerin ayrıntısı atlanır.
   Beklemek istemezseniz *"Ayrıntıları atla, devam et"* ile eldekilerle sürdürebilirsiniz.
3. **İnceleme ve onay (yazar):**
   - Google Akademik **indeks bilgisi vermez**; her eserin indeksini (SCI, Scopus, CPCI, BKCI…) siz seçersiniz.
     İndeksi seçilmemiş satırlar turuncu görünür. Aynı türdeki eserlere *Toplu indeks* ile tek seferde
     indeks atayabilirsiniz.
   - Tür yalnızca tahmindir; gerekirse değiştirin. Ön baskı (arXiv vb.), tez ve patentler *Atla* olarak gelir.
   - Başlık, yazar ve yayın yeri hücreleri çift tıklanarak düzeltilebilir.
   - Arşivde zaten kayıtlı eserler seçili gelmez ("Zaten kayıtlı").
   - *Onayla ve içe aktar* dediğinizde indeksi seçilmemiş eser varsa uyarı çıkar. Son olarak tür ve indeks
     dağılımını gösteren bir **son onay** özeti gelir; ancak *"Onaylıyorum, ekle"* derseniz kaydedilir.
4. Eklenen eserlerin önizlemesinde Google Akademik atıf sayısı ve **"atıf yapanları aç"** bağlantısı görünür.
   Atıf formunda da aynı bağlantı vardır; atıf yapan yayınları buradan bulup tek tek girebilirsiniz.
   (Google Akademik'in atıf sayısı tüm kaynakları kapsar; teşvikte geçerli olanları siz girersiniz.)

Yeni yayınlarınız olduğunda aynı işlemi tekrarlayın; yalnızca yeni eserler seçili gelir.

**Google erişimi engellerse:** Google Akademik'in resmî bir programlama arayüzü yoktur ve sık istekte
geçici olarak robot doğrulaması isteyebilir. Uygulama bu durumda eldeki eserlerle devam eder ya da şu yolları
önerir:
- Bir süre sonra tekrar deneyin.
- Profilinizi tarayıcıda açın, tüm eserler görünene kadar *DAHA FAZLA GÖSTER*'e tıklayın, sayfayı Ctrl+S ile
  kaydedin ve *"Kaydedilmiş sayfadan yükle"* düğmesini kullanın (HTML ve MHTML desteklenir).
- Profilinizde eserleri seçip *Dışa aktar → BibTeX* deyin ve *BibTeX'ten içe aktar*'ı kullanın.

Google sayfa yapısını değiştirirse güncellenmesi gereken tek dosya `tesvik/scholar.py`'dir.

## Arşiv klasörünün yapısı

```
Akademik Teşvik Arşivi/
├── tesvik.db                                  ← veritabanı
├── 2026/
│   ├── 1_Makaleler/SCI/<Makale başlığı [12]>/İlk Sayfa.png
│   ├── 2_Bildiriler/CPCI/<Bildiri [15]>/Tam Metin.pdf, Katılım Belgesi.jpg, Uluslararası Belgesi.pdf
│   ├── 3_Kitaplar/BKCI/<Kitap [18]>/Kitap.pdf, Sözleşme.pdf, Editör Daveti.png …
│   ├── 4_Atıflar/Scopus/<Atıf alan eser [12]>/<Atıf yapan yayın [31]>/
│   │       1 İlk Sayfa.png, 2 Atıf Sayfası.png, 3 Kaynakça.png
│   └── 5_Projeler/TÜBİTAK/<Proje [20]>/Sözleşme.pdf …
└── _Silinenler/                               ← silinen dosyalar burada bekler
```

- Köşeli parantezdeki numara kaydın kimliğidir. Aynı başlıklı iki kaydın karışmasını önler.
- Bir kaydın **başlığı, yılı ya da indeksi değişirse dosyaları otomatik olarak yeni yerine taşınır.**
  Bir eserin adı değişirse ona bağlı atıf klasörleri de taşınır.
- Klasördeki dosyaları elle taşımayın ya da yeniden adlandırmayın. Belgeleri uygulama üzerinden ekleyip kaldırın.
  Klasörü açıp dosyalara bakmakta ve onları kopyalamakta sakınca yoktur.
- Silinen kayıtların ve belgelerin dosyaları kalıcı olarak silinmez, `_Silinenler` klasörüne taşınır.

## Hangi belgeler zorunlu sayılıyor?

| Kategori | Zorunlu (eksikse uyarı verilir) | İsteğe bağlı |
|---|---|---|
| Makale | İlk sayfa | Diğer belgeler |
| Bildiri | Tam metin, katılım belgesi, uluslararası olduğuna dair belge (Ulusal değilse), kitapçık linki | Diğer |
| Kitap / bölüm | Kitap / bölüm PDF'i | Sözleşme, davet mektubu, editör daveti, kabul belgesi, diğer |
| Atıf | İlk sayfa, atıfın yapıldığı sayfa, kaynakçadaki yeri | Diğer |
| Proje | Sözleşme / onay yazısı | Görev belgesi, rapor, diğer |

Bu kuralları `tesvik/config.py` dosyasındaki `DOC_SLOTS` bölümünden değiştirebilirsiniz.

## Yedekleme

Tüm veriler arşiv klasöründedir. *Dosya → Yedek al (ZIP)* ile tek dosyalık yedek alabilirsiniz. Arşiv
klasörünü OneDrive, Google Drive ya da Dropbox klasörüne koyarsanız otomatik olarak yedeklenir. Başka bir
bilgisayarda *Dosya → Başka bir arşiv aç* ile aynı klasörü açmanız yeterlidir.

## Uygulamayı örnek verilerle denemek

```bash
python -m tests.demo OrnekArsiv
```

Ardından uygulamada *Dosya → Başka bir arşiv aç / yeni arşiv oluştur* menüsünden `OrnekArsiv` klasörünü seçin.
Kendi arşivinize aynı menüden geri dönebilirsiniz.

## Sık sorulanlar

- **Makalem birden fazla indekste taranıyor.** Teşvikte geçerli olan en yüksek indeksi seçin (ör. hem SCI hem
  Scopus ise SCI).
- **SSCI, AHCI ya da başka bir indeks lazım.** *Ayarlar → İndeks listeleri* bölümünden ekleyin.
- **Bir esere çok atıf geldi, tek tek girmek uzun sürüyor.** Atıflar sayfasında esere çift tıklayın, formda
  *"Kaydet ve yeni atıf ekle"* düğmesini kullanın. Eser, yıl ve indeks bir sonraki forma aynen taşınır.
- **Yeni eklediğim kayıt listede görünmüyor.** Üstteki yıl seçicisi başka bir yılda olabilir. *Tüm yıllar*'ı seçin.

## Geliştirme notları

```
main.py                 başlatıcı
tesvik/config.py        kategoriler, indeksler, form alanları (FIELDS), belge türleri (DOC_SLOTS)
tesvik/models.py        Record ve Document veri sınıfları
tesvik/db.py            SQLite katmanı (records, documents, settings tabloları)
tesvik/storage.py       Archive: klasör yapısı, dosya kopyalama/taşıma, eksik belge kontrolü
tesvik/pdfutil.py       PDF önizleme, sayfa ayırma, atıf/kaynakça sayfası tahmini (QtPdf)
tesvik/scholar.py       Google Akademik profil ve eser sayfası ayrıştırıcı, tür tahmini
tesvik/importing.py     içe aktarma adayları, mükerrer kontrolü, onaylı kayda dönüştürme
tesvik/bibtex.py        BibTeX ayrıştırıcı
tesvik/export.py        Excel özeti, yıl ZIP'i, yedek
tesvik/ui/              arayüz (ana pencere, sayfalar, formlar, stil)
tesvik/ui/importer.py   Google Akademik istemcisi (QtNetwork), çekme ve yazar onay ekranları
tests/                  testler, örnek veri ve ekran görüntüsü betikleri
```

- **Yeni bir form alanı** eklemek için `config.py` içindeki `FIELDS` listesine bir `FieldDef` ekleyin. Alan
  JSON olarak saklandığı için veritabanında değişiklik gerekmez.
- **Yeni bir belge türü** eklemek için `DOC_SLOTS` listesine bir `DocSlot` ekleyin.
- Testler: `python -m tests.test_core`, `python -m tests.test_ui` ve `python -m tests.test_scholar`
  (sonuncusu Google Akademik'i taklit eden yerel bir sunucu kullanır; internete çıkmaz). Ekransız ortamda başa
  `QT_QPA_PLATFORM=offscreen` ekleyin.
- `.github/workflows/build.yml`: Projeyi GitHub'a koyarsanız Windows ve macOS paketleri otomatik oluşturulur.
- Teşvik puanı hesaplama bilinçli olarak yok. Eklemek isterseniz `export.py` içindeki özet tablosu iyi bir
  başlangıç noktasıdır.
