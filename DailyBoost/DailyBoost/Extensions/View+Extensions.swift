import SwiftUI

extension View {
    func glassCard() -> some View {
        self.modifier(GlassCardModifier())
    }

    func shimmer(isActive: Bool = true) -> some View {
        self.modifier(ShimmerEffect(isActive: isActive))
    }

    func confetti(isActive: Binding<Bool>) -> some View {
        self.overlay(
            ConfettiView(isActive: isActive)
                .allowsHitTesting(false)
        )
    }

    func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}
