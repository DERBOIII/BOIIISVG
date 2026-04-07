import SwiftUI

struct StreakBadgeView: View {
    let streak: Int
    let todayProgress: Double // 0.0 to 1.0

    @State private var flameScale: CGFloat = 1.0
    @State private var appeared = false

    var body: some View {
        HStack(spacing: 16) {
            // Flame with ring
            ZStack {
                ProgressRingView(
                    progress: todayProgress,
                    lineWidth: 6,
                    size: 56,
                    gradientColors: streakColors
                )

                Text("🔥")
                    .font(.title2)
                    .scaleEffect(flameScale)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text("\(streak)")
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .foregroundStyle(
                        LinearGradient(
                            colors: streakColors,
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )

                Text(streak == 1 ? "Day Streak" : "Day Streak")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            // Today's status
            VStack(alignment: .trailing, spacing: 2) {
                Text(todayStatusText)
                    .font(.caption.bold())
                    .foregroundStyle(todayProgress >= 1.0 ? .green : .orange)

                Text("\(Int(todayProgress * 100))% done")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(16)
        .background(Color.secondaryCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .scaleEffect(appeared ? 1 : 0.9)
        .opacity(appeared ? 1 : 0)
        .onAppear {
            withAnimation(.bouncy) {
                appeared = true
            }
            // Pulse animation for flame
            withAnimation(.easeInOut(duration: 1.0).repeatForever(autoreverses: true)) {
                flameScale = 1.15
            }
        }
    }

    private var streakColors: [Color] {
        if streak >= 30 { return [.red, .orange] }
        if streak >= 7 { return [.orange, .yellow] }
        return [.accentOrange, .accentYellow]
    }

    private var todayStatusText: String {
        if todayProgress >= 1.0 { return "All Done!" }
        if todayProgress > 0 { return "In Progress" }
        return "Not Started"
    }
}

#Preview {
    VStack(spacing: 16) {
        StreakBadgeView(streak: 42, todayProgress: 0.75)
        StreakBadgeView(streak: 7, todayProgress: 1.0)
        StreakBadgeView(streak: 1, todayProgress: 0.0)
    }
    .padding()
}
