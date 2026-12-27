// Karakuş'u tam ekran açan pencere. Developer: KARAKUS · İ.K.S.X
import UIKit
import WebKit
import SafariServices

final class WebViewController: UIViewController, WKNavigationDelegate, WKUIDelegate {
    static let varsayilanAdres = "https://karakus-ai.duckdns.org"
    static let lacivert = UIColor(red: 11 / 255, green: 18 / 255, blue: 82 / 255, alpha: 1)

    private var web: WKWebView!
    private var acilanAdres: URL?

    /// iPhone Ayarlar > Karakuş > Sunucu alanındaki adres
    private var adres: URL {
        var s = (UserDefaults.standard.string(forKey: "sunucu") ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        if s.isEmpty { s = Self.varsayilanAdres }
        if !s.lowercased().hasPrefix("http://") && !s.lowercased().hasPrefix("https://") { s = "https://" + s }
        return URL(string: s) ?? URL(string: Self.varsayilanAdres)!
    }

    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }

    override func loadView() {
        let ayar = WKWebViewConfiguration()
        ayar.allowsInlineMediaPlayback = true               // video ekranın içinde oynasın
        ayar.mediaTypesRequiringUserActionForPlayback = []  // Karakuş'un sesi dokunmadan çalsın
        ayar.websiteDataStore = .default()                  // giriş hatırlansın
        ayar.preferences.javaScriptCanOpenWindowsAutomatically = true
        ayar.applicationNameForUserAgent = "Mobile/15E148 Safari/604.1 KarakusiOS/1.0"

        web = WKWebView(frame: .zero, configuration: ayar)
        web.navigationDelegate = self
        web.uiDelegate = self
        web.isOpaque = false
        web.backgroundColor = Self.lacivert
        web.scrollView.backgroundColor = Self.lacivert
        web.scrollView.contentInsetAdjustmentBehavior = .never // sayfa kendi kenar boşluklarını ayarlıyor
        web.scrollView.bounces = false
        web.allowsLinkPreview = false
        web.allowsBackForwardNavigationGestures = false
        if #available(iOS 16.4, *) { web.isInspectable = true }
        view = web
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        ac()
        NotificationCenter.default.addObserver(self, selector: #selector(onaGeldi),
                                               name: UIApplication.willEnterForegroundNotification, object: nil)
    }

    private var ilkGorunus = true
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        if ilkGorunus { ilkGorunus = false; DispatchQueue.main.asyncAfter(deadline: .now() + 3) { Guncelleyici.denetle(self) } }
    }

    @objc private func onaGeldi() {
        // Ayarlar'da adres değiştiyse ya da sayfa boşsa yeniden aç
        if web.url == nil || acilanAdres?.host != adres.host { ac() }
        Guncelleyici.denetle(self)
    }

    private func ac() {
        acilanAdres = adres
        web.load(URLRequest(url: adres))
    }

    // MARK: Mikrofon ve kamera: Karakuş'un kendi adresine izin sormadan verilir (iPhone yalnızca ilk açılışta bir kez sorar)
    func webView(_ webView: WKWebView, requestMediaCapturePermissionFor origin: WKSecurityOrigin,
                 initiatedByFrame frame: WKFrameInfo, type: WKMediaCaptureType,
                 decisionHandler: @escaping (WKPermissionDecision) -> Void) {
        decisionHandler(origin.host == adres.host ? .grant : .prompt)
    }

    // MARK: Bağlantılar
    func webView(_ webView: WKWebView, decidePolicyFor eylem: WKNavigationAction,
                 decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        guard let url = eylem.request.url, let sema = url.scheme?.lowercased() else { return decisionHandler(.allow) }
        if sema == "http" || sema == "https" {
            // Başka bir siteye tıklanınca uygulamanın içinde Safari penceresiyle aç, Karakuş kapanmasın
            if eylem.navigationType == .linkActivated, eylem.targetFrame?.isMainFrame != false, url.host != adres.host {
                disarida(url)
                return decisionHandler(.cancel)
            }
            return decisionHandler(.allow)
        }
        if ["about", "data", "blob", "javascript"].contains(sema) { return decisionHandler(.allow) }
        // shortcuts://, whatsapp://, tel:, sms:, maps: … telefonun kendi uygulamasında açılır
        uygulamadaAc(url)
        decisionHandler(.cancel)
    }

    // target="_blank" ve window.open
    func webView(_ webView: WKWebView, createWebViewWith configuration: WKWebViewConfiguration,
                 for eylem: WKNavigationAction, windowFeatures: WKWindowFeatures) -> WKWebView? {
        if let url = eylem.request.url {
            let sema = url.scheme?.lowercased() ?? ""
            if sema == "http" || sema == "https" { disarida(url) } else { uygulamadaAc(url) }
        }
        return nil
    }

    private func uygulamadaAc(_ url: URL) {
        UIApplication.shared.open(url, options: [:]) { [weak self] acildi in
            if !acildi { self?.uyar("Bu bağlantıyı açacak uygulama bulunamadı: \(url.scheme ?? "")") }
        }
    }

    private func disarida(_ url: URL) {
        let s = SFSafariViewController(url: url)
        s.preferredBarTintColor = Self.lacivert
        s.preferredControlTintColor = .white
        ustteki().present(s, animated: true)
    }

    // MARK: Hata
    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) { hata(error) }
    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) { hata(error) }
    func webViewWebContentProcessDidTerminate(_ webView: WKWebView) { ac() }

    private func hata(_ e: Error) {
        let ns = e as NSError
        if ns.code == NSURLErrorCancelled { return }
        if ns.domain == "WebKitErrorDomain" && (ns.code == 102 || ns.code == 101) { return } // kısayol/WhatsApp gibi bağlantılar
        let adr = adres.absoluteString.replacingOccurrences(of: "\"", with: "").replacingOccurrences(of: "<", with: "")
        let mesaj = ns.localizedDescription.replacingOccurrences(of: "<", with: "")
        let html = """
        <!DOCTYPE html><html lang="tr"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">
        <body style="margin:0;min-height:100vh;display:grid;place-content:center;gap:14px;padding:32px;background:#0b1252;color:#eef4ff;font:17px/1.5 -apple-system,sans-serif;text-align:center">
        <h1 style="font-size:28px;margin:0">Karakuş'a ulaşılamıyor</h1>
        <p style="margin:0;color:#aebbec">\(mesaj)</p>
        <p style="margin:0;color:#aebbec;font-size:15px">\(adr)<br>Adres yanlışsa: iPhone Ayarlar, Karakuş, Sunucu.</p>
        <a href="\(adr)" style="margin-top:8px;padding:14px 22px;border-radius:14px;background:#eef2ff;color:#0b1252;font-weight:600;text-decoration:none">Tekrar dene</a>
        </body></html>
        """
        web.loadHTMLString(html, baseURL: nil)
    }

    // MARK: Sayfanın uyarı, onay ve yazı pencereleri (WKWebView bunları kendisi göstermez)
    func webView(_ webView: WKWebView, runJavaScriptAlertPanelWithMessage message: String,
                 initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping () -> Void) {
        let a = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        a.addAction(UIAlertAction(title: "Tamam", style: .default) { _ in completionHandler() })
        goster(a) { completionHandler() }
    }

    func webView(_ webView: WKWebView, runJavaScriptConfirmPanelWithMessage message: String,
                 initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping (Bool) -> Void) {
        let a = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        a.addAction(UIAlertAction(title: "Vazgeç", style: .cancel) { _ in completionHandler(false) })
        a.addAction(UIAlertAction(title: "Tamam", style: .default) { _ in completionHandler(true) })
        goster(a) { completionHandler(false) }
    }

    func webView(_ webView: WKWebView, runJavaScriptTextInputPanelWithPrompt prompt: String, defaultText: String?,
                 initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping (String?) -> Void) {
        let a = UIAlertController(title: nil, message: prompt, preferredStyle: .alert)
        a.addTextField { $0.text = defaultText }
        a.addAction(UIAlertAction(title: "Vazgeç", style: .cancel) { _ in completionHandler(nil) })
        a.addAction(UIAlertAction(title: "Tamam", style: .default) { _ in completionHandler(a.textFields?.first?.text) })
        goster(a) { completionHandler(nil) }
    }

    private func goster(_ a: UIAlertController, olmazsa: @escaping () -> Void) {
        guard view.window != nil else { return olmazsa() }
        ustteki().present(a, animated: true)
    }

    private func uyar(_ mesaj: String) {
        let a = UIAlertController(title: nil, message: mesaj, preferredStyle: .alert)
        a.addAction(UIAlertAction(title: "Tamam", style: .default))
        goster(a) {}
    }

    private func ustteki() -> UIViewController {
        var v: UIViewController = self
        while let p = v.presentedViewController { v = p }
        return v
    }
}
