import SwiftUI
import SwiftData

struct HabitDetailView: View {
    let habit: Habit
    @Environment(\.modelContext) private var modelContext
    @State private var showConfetti = false

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Header
                VStack(spacing: 8) {
                    Text(habit.emoji)
                        .font(.system(size: 56))

                    Text(habit.name)
                        .font(.title2.bold())

                    Text(habit.frequency.displayName)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.top)

                // Stats row
                HStack(spacing: 0) {
                    StatItem(
                        value: "\(habit.currentStreak)",
                        label: "Current",
                        icon: "flame.fill",
                        color: .orange
                    )

                    Divider().frame(height: 40)

                    StatItem(
                        value: "\(habit.longestStreak)",
                        label: "Longest",
                        icon: "trophy.fill",
                        color: .yellow
                    )

                    Divider().frame(height: 40)

                    StatItem(
                        value: "\(Int(habit.completionRateLast30Days * 100))%",
                        label: "30-Day Rate",
                        icon: "chart.line.uptrend.xyaxis",
                        color: .green
                    )
                }
                .padding()
                .background(Color.secondaryCardBackground)
                .clipShape(RoundedRectangle(cornerRadius: 16))

                // Toggle today
                Button {
                    let result = HabitService.shared.toggleCompletion(for: habit, context: modelContext)
                    if result.milestone != nil {
                        showConfetti = true
                    }
                } label: {
                    HStack {
                        Image(systemName: habit.isCompletedToday ? "checkmark.circle.fill" : "circle")
                        Text(habit.isCompletedToday ? "Completed Today" : "Mark as Done")
                    }
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(habit.isCompletedToday ? Color.green : habit.color)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                }

                // Calendar
                VStack(alignment: .leading, spacing: 8) {
                    Text("History")
                        .font(.headline)
                        .padding(.horizontal)

                    HabitCalendarView(habit: habit)
                }
                .background(Color.secondaryCardBackground)
                .clipShape(RoundedRectangle(cornerRadius: 16))

                // Banner ad
                BannerAdContainer()
            }
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
        .navigationTitle(habit.name)
        .navigationBarTitleDisplayMode(.inline)
        .confetti(isActive: $showConfetti)
    }
}

struct StatItem: View {
    let value: String
    let label: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 4) {
            HStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.caption)
                    .foregroundStyle(color)
                Text(value)
                    .font(.title3.bold())
            }
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    NavigationStack {
        HabitDetailView(habit: Habit(name: "Drink Water", emoji: "💧", colorHex: "4D96FF"))
    }
    .modelContainer(for: [Habit.self, DayRecord.self], inMemory: true)
}
