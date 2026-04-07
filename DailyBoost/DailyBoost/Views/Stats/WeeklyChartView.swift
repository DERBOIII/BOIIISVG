import SwiftUI
import Charts

struct WeeklyChartView: View {
    let habits: [Habit]

    private var weekData: [DayData] {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date.now)

        return (0..<7).reversed().compactMap { daysAgo -> DayData? in
            guard let date = calendar.date(byAdding: .day, value: -daysAgo, to: today) else { return nil }
            let dayHabits = HabitService.shared.habitsForDate(date, allHabits: habits)
            let completed = dayHabits.filter { habit in
                habit.records.contains { record in
                    record.completed && calendar.startOfDay(for: record.date) == date
                }
            }.count
            let total = dayHabits.count

            let weekday = calendar.component(.weekday, from: date)
            let symbol = calendar.shortWeekdaySymbols[weekday - 1]

            return DayData(
                label: String(symbol.prefix(2)),
                completed: completed,
                total: total,
                date: date
            )
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("This Week")
                .font(.headline)

            Chart(weekData) { day in
                BarMark(
                    x: .value("Day", day.label),
                    y: .value("Completed", day.completed)
                )
                .foregroundStyle(
                    LinearGradient(
                        colors: [.accentOrange, .accentYellow],
                        startPoint: .bottom,
                        endPoint: .top
                    )
                )
                .cornerRadius(4)
            }
            .chartYAxis {
                AxisMarks(position: .leading) { value in
                    AxisValueLabel()
                    AxisGridLine(stroke: StrokeStyle(lineWidth: 0.5, dash: [5]))
                }
            }
            .frame(height: 180)
        }
        .padding()
        .background(Color.secondaryCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

struct DayData: Identifiable {
    let id = UUID()
    let label: String
    let completed: Int
    let total: Int
    let date: Date
}

#Preview {
    WeeklyChartView(habits: [])
        .padding()
}
