// Karakuş iOS uygulaması. Developer: KARAKUS · İ.K.S.X
import UIKit
import AVFoundation

@main
final class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        UserDefaults.standard.register(defaults: ["sunucu": WebViewController.varsayilanAdres, "guncellemeDenetle": true, "sormadanGuncelle": true])
        UserDefaults.standard.set("\(Guncelleyici.buSurum) (\(Guncelleyici.buYapi))", forKey: "surum") // iPhone Ayarlar > Karakuş > Sürüm

        // Konuşurken ses hoparlörden gelsin (yoksa mikrofon açıkken kulaklıktan kısık çıkar)
        let oturum = AVAudioSession.sharedInstance()
        try? oturum.setCategory(.playAndRecord, mode: .default,
                                options: [.defaultToSpeaker, .allowBluetooth, .allowBluetoothA2DP])
        try? oturum.setActive(true)

        let w = UIWindow(frame: UIScreen.main.bounds)
        w.backgroundColor = WebViewController.lacivert
        w.rootViewController = WebViewController()
        w.makeKeyAndVisible()
        window = w
        return true
    }

    /// Kısayol bitince karakus:// adresiyle Karakuş'a dönülür; uygulama öne gelir, başka bir şey yapmak gerekmez.
    func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey: Any] = [:]) -> Bool {
        url.scheme?.lowercased() == "karakus"
    }
}
