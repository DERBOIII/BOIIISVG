import SwiftUI

struct ProgressRingView: View {
    let progress: Double
    var lineWidth: CGFloat = 8
    var size: CGFloat = 60
    var gradientColors: [Color] = [.accentOrange, .accentYellow]

    @State private var animatedProgress: Double = 0

    var body: some View {
        ZStack {
            // Background track
            Circle()
                .stroke(Color.gray.opacity(0.15), lineWidth: lineWidth)

            // Foreground progress
            Circle()
                .trim(from: 0, to: animatedProgress)
                .stroke(
                    AngularGradient(
                        gradient: Gradient(colors: gradientColors),
                        center: .center,
                        startAngle: .degrees(0),
                        endAngle: .degrees(360)
                    ),
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
        }
        .frame(width: size, height: size)
        .onAppear {
            withAnimation(.spring(response: 0.8, dampingFraction: 0.7)) {
                animatedProgress = min(progress, 1.0)
            }
        }
        .onChange(of: progress) { _, newValue in
            withAnimation(.spring(response: 0.8, dampingFraction: 0.7)) {
                animatedProgress = min(newValue, 1.0)
            }
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        ProgressRingView(progress: 0.75)
        ProgressRingView(progress: 0.5, lineWidth: 12, size: 100, gradientColors: [.accentBlue, .accentPurple])
        ProgressRingView(progress: 1.0, gradientColors: [.accentGreen, .accentYellow])
    }
}
