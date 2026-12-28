// Yeni iPhone sürümü var mı diye bakar, varsa AltStore ile kurdurur. Developer: KARAKUS · İ.K.S.X
import UIKit
import SafariServices

enum Guncelleyici {
    static let kaynak = URL(string: "https://github.com/speed58/karakus-ai/releases/download/son/altstore.json")!
    static let sayfa = URL(string: "https://github.com/speed58/karakus-ai/releases/tag/son")!

    private static var sonDenetim = Date.distantPast
    private static var denetleniyor = false
    private static var soruluyor = false

    static var buSurum: String { Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "?" }
    static var buYapi: Int { Int(Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "") ?? 0 }

    /// Açılışta ve uygulamaya her dönüşte çağrılır; en fazla 30 dakikada bir sunucuya bakar.
    static func denetle(_ vc: UIViewController) {
        guard UserDefaults.standard.bool(forKey: "guncellemeDenetle") else { return }
        guard !denetleniyor, !soruluyor, Date().timeIntervalSince(sonDenetim) > 30 * 60 else { return }
        denetleniyor = true
        let istek = URLRequest(url: kaynak, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 20)
        URLSession.shared.dataTask(with: istek) { veri, yanit, _ in
            DispatchQueue.main.async {
                denetleniyor = false
                guard (yanit as? HTTPURLResponse)?.statusCode == 200, let veri,
                      let j = try? JSONSerialization.jsonObject(with: veri) as? [String: Any],
                      let app = (j["apps"] as? [[String: Any]])?.first,
                      let v = (app["versions"] as? [[String: Any]])?.first,
                      let yapi = Int("\(v["buildVersion"] ?? "")"),
                      let surum = v["version"] as? String,
                      let indir = (v["downloadURL"] as? String).flatMap({ URL(string: $0) }) else { return }
                sonDenetim = Date()
                guard yapi > buYapi else { return }
                // "Sormadan güncelle" açıksa ve AltStore kuruluysa yeni sürüm doğrudan AltStore'a kurdurulur
                if UserDefaults.standard.bool(forKey: "sormadanGuncelle"), altstoreAdresi(indir) != nil {
                    yukle(vc, indir: indir); return
                }
                sor(vc, surum: surum, notlar: v["localizedDescription"] as? String ?? "", indir: indir)
            }
        }.resume()
    }

    private static func sor(_ vc: UIViewController, surum: String, notlar: String, indir: URL) {
        var mesaj = "Yeni sürüm \(surum) hazır. Şu anki sürüm \(buSurum)."
        if !notlar.isEmpty { mesaj += "\n\n\(notlar)" }
        let a = UIAlertController(title: "Karakuş güncellemesi", message: mesaj, preferredStyle: .alert)
        a.addAction(UIAlertAction(title: "Sonra", style: .cancel) { _ in soruluyor = false })
        a.addAction(UIAlertAction(title: "Güncelle", style: .default) { _ in soruluyor = false; yukle(vc, indir: indir) })
        soruluyor = true
        ustteki(vc).present(a, animated: true)
    }

    /// AltStore kuruluysa yeni sürümü doğrudan ona kurdurur; değilse indirme sayfasını açar.
    private static func yukle(_ vc: UIViewController, indir: URL) {
        if let u = altstoreAdresi(indir) { UIApplication.shared.open(u); return }
        let a = UIAlertController(title: "AltStore kurulu değil",
                                  message: "Yeni sürümü indirip bilgisayarda Sideloadly ile yükle. Bir dahaki sefere tek dokunuşla güncellemek için AltStore'u kur (adımlar BENIOKU.md içinde).",
                                  preferredStyle: .alert)
        a.addAction(UIAlertAction(title: "Kapat", style: .cancel))
        a.addAction(UIAlertAction(title: "İndirme sayfası", style: .default) { _ in
            let s = SFSafariViewController(url: sayfa)
            s.preferredBarTintColor = WebViewController.lacivert
            s.preferredControlTintColor = .white
            ustteki(vc).present(s, animated: true)
        })
        ustteki(vc).present(a, animated: true)
    }

    /// AltStore kuruluysa yeni sürümü kurduracak adres, değilse nil
    private static func altstoreAdresi(_ indir: URL) -> URL? {
        let e = indir.absoluteString.addingPercentEncoding(withAllowedCharacters: .alphanumerics) ?? ""
        for sema in ["altstore-classic", "altstore"] {
            if let u = URL(string: "\(sema)://install?url=\(e)"), UIApplication.shared.canOpenURL(u) { return u }
        }
        return nil
    }

    private static func ustteki(_ vc: UIViewController) -> UIViewController {
        var v = vc
        while let p = v.presentedViewController { v = p }
        return v
    }
}
