import SwiftUI

struct TodayHabitRow: View {
    let habit: Habit
    let onToggle: () -> Void

    @State private var appeared = false

    var body: some View {
        HStack(spacing: 12) {
            // Emoji
            Text(habit.emoji)
                .font(.title3)
                .frame(width: 36, height: 36)
                .background(habit.color.opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 10))

            // Name + streak
            VStack(alignment: .leading, spacing: 2) {
                Text(habit.name)
                    .font(.subheadline.bold())
                    .foregroundStyle(habit.isCompletedToday ? .secondary : .primary)
                    .strikethrough(habit.isCompletedToday)

                if habit.currentStreak > 0 {
                    HStack(spacing: 2) {
                        Image(systemName: "flame.fill")
                            .font(.caption2)
                            .foregroundStyle(.orange)
                        Text("\(habit.currentStreak) days")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                }
            }

            Spacer()

            // Checkmark
            AnimatedCheckmark(
                isChecked: habit.isCompletedToday,
                color: habit.color
            ) {
                onToggle()
            }
        }
        .padding(.vertical, 6)
        .opacity(appeared ? 1 : 0)
        .offset(x: appeared ? 0 : 20)
        .onAppear {
            withAnimation(.smooth) {
                appeared = true
            }
        }
    }
}

#Preview {
    VStack {
        TodayHabitRow(habit: {
            let h = Habit(name: "Drink Water", emoji: "💧", colorHex: "4D96FF")
            return h
        }()) {}

        TodayHabitRow(habit: {
            let h = Habit(name: "Read 10 Pages", emoji: "📚", colorHex: "6BCB77")
            return h
        }()) {}
    }
    .padding()
}
