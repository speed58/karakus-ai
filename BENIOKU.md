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

## Ayarlar

- **Sunucu adresi:** iPhone Ayarlar → Karakuş → Sunucu. Varsayılanı `https://karakus-ai.duckdns.org`. Değiştirince uygulamayı kapatıp aç.
- **Alarmlar:** iPhone, web bildirimlerini uygulamanın içinde göndermiyor. Alarmlar için Karakuş Ayarlar'daki **"Saat uygulamasına gerçek alarm kur"** kısayolunu kur; alarmlar iPhone'un Saat uygulamasına kurulur.
- **WhatsApp, SMS, uygulama açma:** Karakuş'un iPhone kısayolları uygulamada da aynı şekilde çalışır.

## Güncelleme

Karakuş'un kendisini (sunucudaki sürümü) güncellemek için bu uygulamayı yeniden yüklemen gerekmez: uygulama her açılışta sunucudaki son sürümü gösterir. Uygulamayı yeniden yüklemen yalnızca bu iOS paketi değişirse ya da 7 gün dolunca gerekir.
