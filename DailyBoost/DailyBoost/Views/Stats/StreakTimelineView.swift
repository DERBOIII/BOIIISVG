import SwiftUI

struct StreakTimelineView: View {
    let habits: [Habit]

    private let calendar = Calendar.current

    private var last30Days: [Date] {
        let today = calendar.startOfDay(for: Date.now)
        return (0..<30).reversed().compactMap { daysAgo in
            calendar.date(byAdding: .day, value: -daysAgo, to: today)
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Last 30 Days")
                .font(.headline)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 4) {
                    ForEach(last30Days, id: \.self) { date in
                        let intensity = completionIntensity(for: date)
                        VStack(spacing: 4) {
                            RoundedRectangle(cornerRadius: 3)
                                .fill(intensityColor(intensity))
                                .frame(width: 14, height: 14)

                            if calendar.component(.day, from: date) == 1 ||
                               calendar.isDateInToday(date) {
                                Text(dayLabel(date))
                                    .font(.system(size: 7))
                                    .foregroundStyle(.secondary)
                            } else {
                                Text("")
                                    .font(.system(size: 7))
                            }
                        }
                    }
                }
                .padding(.horizontal, 4)
            }

            // Legend
            HStack(spacing: 12) {
                Spacer()
                Text("Less").font(.caption2).foregroundStyle(.secondary)
                ForEach([0.0, 0.25, 0.5, 0.75, 1.0], id: \.self) { level in
                    RoundedRectangle(cornerRadius: 2)
                        .fill(intensityColor(level))
                        .frame(width: 10, height: 10)
                }
                Text("More").font(.caption2).foregroundStyle(.secondary)
            }
        }
        .padding()
        .background(Color.secondaryCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private func completionIntensity(for date: Date) -> Double {
        let dayHabits = HabitService.shared.habitsForDate(date, allHabits: habits)
        guard !dayHabits.isEmpty else { return 0 }

        let targetDay = calendar.startOfDay(for: date)
        let completed = dayHabits.filter { habit in
            habit.records.contains { record in
                record.completed && calendar.startOfDay(for: record.date) == targetDay
            }
        }.count

        return Double(completed) / Double(dayHabits.count)
    }

    private func intensityColor(_ intensity: Double) -> Color {
        if intensity == 0 { return Color.gray.opacity(0.1) }
        return Color.accentGreen.opacity(0.2 + intensity * 0.8)
    }

    private func dayLabel(_ date: Date) -> String {
        if calendar.isDateInToday(date) { return "Today" }
        let day = calendar.component(.day, from: date)
        return "\(day)"
    }
}

#Preview {
    StreakTimelineView(habits: [])
        .padding()
}
