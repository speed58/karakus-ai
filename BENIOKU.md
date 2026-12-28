# Karakuş iOS uygulaması

Developer: KARAKUS · İ.K.S.X

Bu, Karakuş'un iPhone uygulamasıdır. Uygulama açılınca sunucundaki Karakuş'u tam ekran gösterir. Ana ekrana eklenen web uygulamasından farkı: **iPhone klavyesi normal çalışır**, mikrofon ve kamera izni yalnızca ilk açılışta bir kez sorulur.

iPhone uygulaması yalnızca Mac'te derlenebilir. Mac'in yoksa GitHub'ın bulut Mac'i ücretsiz derler (1. bölüm), Windows'ta Sideloadly ile telefona yüklersin (2. bölüm).

## 1. Uygulamayı GitHub'da derle (Karakus.ipa)

1. github.com'a gir, sağ üstteki **+** düğmesinden **New repository**'yi seç. Adı `karakus-ios` olsun, **Create repository**'ye bas.
2. Açılan sayfada **uploading an existing file** bağlantısına bas. Bu paketin içindeki her şeyi (`.github` klasörü dahil) pencereye sürükle, **Commit changes**'e bas.
   - `.github` klasörü yüklenmediyse: **Actions** sekmesi → **set up a workflow yourself** → `.github/workflows/ios.yml` dosyasının içeriğini yapıştır → **Commit changes**.
3. **Actions** sekmesine geç, soldan **Karakuş iOS uygulaması**'nı seç, **Run workflow**'a bas.
4. Yaklaşık 5 dakika sonra yeşil tik çıkar. `Karakus.ipa` deponun **Releases** bölümüne (sağ taraftaki "Karakuş iOS (son derleme)") konur, oradan doğrudan indir. Aynı dosya çalışmanın **Artifacts** bölümünde de zip içinde durur.

Depo gizli (private) olursa GitHub ayda sınırlı ücretsiz Mac süresi veriyor; bir derleme bunun küçük bir kısmını kullanır.

## 2. Windows'tan iPhone'a yükle (Sideloadly)

1. **iTunes** ve **iCloud**'u Apple'ın sitesinden kur (Microsoft Store sürümü çalışmaz; varsa önce onu kaldır).
2. **Sideloadly**'yi sideloadly.io adresinden indirip kur.
3. iPhone'u kabloyla bilgisayara bağla, kilidini aç, "Bu bilgisayara güven" sorusuna **Güven** de.
4. Sideloadly'de Apple ID'ni yaz, `Karakus.ipa` dosyasını pencereye sürükle, **Start**'a bas, Apple ID şifreni gir.
5. iPhone'da:
   - Ayarlar → Gizlilik ve Güvenlik → **Geliştirici Modu**'nu aç, telefon yeniden başlar.
   - Ayarlar → Genel → **VPN ve Aygıt Yönetimi** → Apple ID'ne dokun → **Güven**.
6. Ana ekrandaki Karakuş simgesine dokun. İlk açılışta mikrofon ve kamera iznine **İzin Ver** de, sonra şifrenle giriş yap.

**7 gün kuralı:** Ücretsiz Apple ID ile yüklenen uygulama 7 gün sonra açılmaz. Telefonu bağlayıp Sideloadly ile aynı `Karakus.ipa`'yı yeniden yükle. Ücretsiz Apple ID ile aynı anda en fazla 3 uygulama yüklenebilir. Ücretli Apple Developer hesabıyla (yıllık 99 dolar) yüklenen uygulama 1 yıl çalışır.

## 3. Güncellemeler (isteğe bağlı: AltStore ile tek dokunuş)

- **Karakuş'un kendisi** (sunucudaki özellikler) her açılışta kendiliğinden güncellenir; bir şey yapman gerekmez.
- **iPhone uygulaması** her derlemede yeni bir sürüm numarası alır (1.0.3, 1.0.4 …). Uygulama açılışta ve en fazla 30 dakikada bir yeni sürüm var mı diye bakar.
  - **AltStore kuruluysa** yeni sürüm sormadan AltStore'a kurdurulur (iPhone Ayarlar → Karakuş → "Sormadan güncelle" kapatılırsa önce sorar). AltStore ayrıca 7 günlük süreyi, bilgisayarındaki AltServer açıkken ve aynı Wi-Fi'dayken arka planda kendiliğinden yeniler.
  - **AltStore yoksa** indirme sayfası açılır; yeni `Karakus.ipa`'yı Sideloadly ile yüklersin.

AltStore'u kurmak için (bir kez):
1. Windows'a iTunes ve iCloud'u Apple'ın sitesinden kur (Microsoft Store sürümü değil).
2. altstore.io adresinden Windows için **AltServer**'ı indirip kur ve çalıştır (saatin yanındaki simgeler arasında durur).
3. iPhone'u kabloyla bağla. iTunes'ta telefonu seç, **Bu iPhone ile Wi-Fi üzerinden eşzamanla** kutusunu işaretle, Uygula'ya bas.
4. AltServer simgesine bas → **Install AltStore** → telefonunu seç → Apple ID ve şifreni gir.
5. iPhone'da Ayarlar → Genel → VPN ve Aygıt Yönetimi → Apple ID'ne **Güven**.
6. Sideloadly ile yüklediğin Karakuş varsa sil (AltStore kendi kopyasını kurar).
7. iPhone'da Safari'yi aç ve şu adresi yapıştır:
   `altstore://source?url=https%3A%2F%2Fgithub.com%2Fspeed58%2Fkarakus-ai%2Freleases%2Fdownload%2Fson%2Faltstore.json`
   AltStore açılıp Karakuş kaynağını ekler. Kaynaktan Karakuş'u **Ücretsiz/Free** düğmesiyle kur.

Not: Güncelleme denetimi ve AltStore'un dosyayı indirebilmesi için GitHub deposunun herkese açık (public) olması gerekir.

## Ayarlar

- **Güncelleme denetimi ve sürüm:** iPhone Ayarlar → Karakuş → Güncelleme.
- **Sunucu adresi:** iPhone Ayarlar → Karakuş → Sunucu. Varsayılanı `https://karakus-ai.duckdns.org`. Değiştirince uygulamayı kapatıp aç.
- **Alarmlar:** iPhone, web bildirimlerini uygulamanın içinde göndermiyor. Alarmlar için Karakuş Ayarlar'daki **"Saat uygulamasına gerçek alarm kur"** kısayolunu kur; alarmlar iPhone'un Saat uygulamasına kurulur.
- **WhatsApp, SMS, uygulama açma:** Karakuş'un iPhone kısayolları uygulamada da çalışır. Uygulamada "Kısayollar'da açılsın mı?" sorusu çıkmaz ve kısayol bitince Karakuş'a kendiliğinden dönülür. Kısayolların bir kez elle kurulması gerekir (iPhone, uygulamaların kısayol oluşturmasına izin vermiyor).

## Güncelleme

Karakuş'un kendisini (sunucudaki sürümü) güncellemek için bu uygulamayı yeniden yüklemen gerekmez: uygulama her açılışta sunucudaki son sürümü gösterir. Uygulamayı yeniden yüklemen yalnızca bu iOS paketi değişirse ya da 7 gün dolunca gerekir.
