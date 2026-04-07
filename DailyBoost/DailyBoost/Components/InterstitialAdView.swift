import SwiftUI
import GoogleMobileAds

struct InterstitialAdModifier: ViewModifier {
    @Binding var shouldShow: Bool

    func body(content: Content) -> some View {
        content
            .onChange(of: shouldShow) { _, newValue in
                if newValue {
                    AdManager.shared.showInterstitialIfReady()
                    shouldShow = false
                }
            }
    }
}

extension View {
    func interstitialAd(show: Binding<Bool>) -> some View {
        self.modifier(InterstitialAdModifier(shouldShow: show))
    }
}
