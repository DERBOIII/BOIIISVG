import Foundation
import GoogleMobileAds
import UIKit

final class AdManager: NSObject, ObservableObject {
    static let shared = AdManager()

    #if DEBUG
    let bannerAdUnitID = "ca-app-pub-3940256099942544/2934735716"
    let interstitialAdUnitID = "ca-app-pub-3940256099942544/4411468910"
    #else
    // Replace with your real Ad Unit IDs before App Store submission
    let bannerAdUnitID = "ca-app-pub-XXXXXXXXXXXXXXXX/YYYYYYYYYY"
    let interstitialAdUnitID = "ca-app-pub-XXXXXXXXXXXXXXXX/ZZZZZZZZZZ"
    #endif

    @Published private(set) var isInterstitialReady = false
    private var interstitialAd: GADInterstitialAd?
    private var completionCounter = 0

    private override init() {
        super.init()
    }

    /// Initialize the Mobile Ads SDK. Call this once at app launch.
    func configure() {
        GADMobileAds.sharedInstance().start { _ in }
        loadInterstitial()
    }

    /// Load an interstitial ad.
    func loadInterstitial() {
        GADInterstitialAd.load(
            withAdUnitID: interstitialAdUnitID,
            request: GADRequest()
        ) { [weak self] ad, error in
            if let error {
                print("Failed to load interstitial ad: \(error.localizedDescription)")
                self?.isInterstitialReady = false
                return
            }
            self?.interstitialAd = ad
            self?.isInterstitialReady = true
        }
    }

    /// Show an interstitial ad if loaded and rate limit allows.
    /// Returns true if ad was shown.
    @discardableResult
    func showInterstitialIfReady() -> Bool {
        guard isInterstitialReady,
              let ad = interstitialAd,
              let rootVC = rootViewController else {
            return false
        }

        ad.present(fromRootViewController: rootVC)
        isInterstitialReady = false
        interstitialAd = nil

        // Preload the next one
        loadInterstitial()
        return true
    }

    /// Call this after a habit completion or challenge completion.
    /// Shows interstitial every 3rd completion.
    func trackCompletionAndShowAd() {
        completionCounter += 1
        if completionCounter % 3 == 0 {
            showInterstitialIfReady()
        }
    }

    private var rootViewController: UIViewController? {
        guard let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let window = scene.windows.first else {
            return nil
        }
        return window.rootViewController
    }
}
