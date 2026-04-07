import SwiftUI
import GoogleMobileAds

struct BannerAdView: UIViewRepresentable {
    func makeUIView(context: Context) -> GADBannerView {
        let banner = GADBannerView(adSize: GADAdSizeBanner)
        banner.adUnitID = AdManager.shared.bannerAdUnitID

        if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let rootVC = scene.windows.first?.rootViewController {
            banner.rootViewController = rootVC
        }

        banner.load(GADRequest())
        return banner
    }

    func updateUIView(_ uiView: GADBannerView, context: Context) {}
}

struct BannerAdContainer: View {
    var body: some View {
        BannerAdView()
            .frame(height: 50)
            .frame(maxWidth: .infinity)
    }
}

#Preview {
    BannerAdContainer()
}
