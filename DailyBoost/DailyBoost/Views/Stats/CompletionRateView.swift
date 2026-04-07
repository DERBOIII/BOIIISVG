import SwiftUI

struct CompletionRateView: View {
    let habit: Habit

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                ProgressRingView(
                    progress: habit.completionRateLast30Days,
                    lineWidth: 6,
                    size: 56,
                    gradientColors: [habit.color, habit.color.opacity(0.6)]
                )

                Text(habit.emoji)
                    .font(.title3)
            }

            Text(habit.name)
                .font(.caption2)
                .foregroundStyle(.secondary)
                .lineLimit(1)

            Text("\(Int(habit.completionRateLast30Days * 100))%")
                .font(.caption.bold())
                .foregroundStyle(habit.color)
        }
        .frame(width: 80)
    }
}

#Preview {
    HStack {
        CompletionRateView(habit: Habit(name: "Water", emoji: "💧", colorHex: "4D96FF"))
        CompletionRateView(habit: Habit(name: "Read", emoji: "📚", colorHex: "6BCB77"))
    }
}
