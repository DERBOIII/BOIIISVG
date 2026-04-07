import SwiftUI

struct HabitCalendarView: View {
    let habit: Habit
    @State private var displayedMonth: Date = Date.now

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 4), count: 7)
    private let calendar = Calendar.current

    var body: some View {
        VStack(spacing: 12) {
            // Month navigation
            HStack {
                Button {
                    changeMonth(by: -1)
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.headline)
                }

                Spacer()

                Text(displayedMonth.formatted(.dateTime.month(.wide).year()))
                    .font(.headline)

                Spacer()

                Button {
                    changeMonth(by: 1)
                } label: {
                    Image(systemName: "chevron.right")
                        .font(.headline)
                }
                .disabled(calendar.isDate(displayedMonth, equalTo: Date.now, toGranularity: .month))
            }

            // Weekday headers
            LazyVGrid(columns: columns, spacing: 4) {
                ForEach(calendar.shortWeekdaySymbols, id: \.self) { day in
                    Text(String(day.prefix(2)))
                        .font(.caption2.bold())
                        .foregroundStyle(.secondary)
                        .frame(height: 20)
                }
            }

            // Calendar grid
            LazyVGrid(columns: columns, spacing: 4) {
                // Leading empty cells
                ForEach(0..<leadingEmptyCells, id: \.self) { _ in
                    Color.clear.frame(height: 32)
                }

                // Day cells
                ForEach(datesInMonth, id: \.self) { date in
                    CalendarDayCell(
                        date: date,
                        isCompleted: isCompleted(date),
                        isToday: calendar.isDateInToday(date),
                        isApplicable: isApplicable(date),
                        color: habit.color
                    )
                }
            }
        }
        .padding()
    }

    private var datesInMonth: [Date] {
        Date.datesInMonth(for: displayedMonth)
    }

    private var leadingEmptyCells: Int {
        let firstDay = Date.startOfMonth(for: displayedMonth)
        return calendar.component(.weekday, from: firstDay) - 1
    }

    private func isCompleted(_ date: Date) -> Bool {
        let dayStart = calendar.startOfDay(for: date)
        return habit.records.contains { record in
            record.completed && calendar.startOfDay(for: record.date) == dayStart
        }
    }

    private func isApplicable(_ date: Date) -> Bool {
        let weekday = calendar.component(.weekday, from: date)
        return habit.frequency.includesWeekday(weekday) &&
            calendar.startOfDay(for: date) >= calendar.startOfDay(for: habit.createdAt) &&
            calendar.startOfDay(for: date) <= calendar.startOfDay(for: Date.now)
    }

    private func changeMonth(by value: Int) {
        if let newMonth = calendar.date(byAdding: .month, value: value, to: displayedMonth) {
            withAnimation(.gentle) {
                displayedMonth = newMonth
            }
        }
    }
}

struct CalendarDayCell: View {
    let date: Date
    let isCompleted: Bool
    let isToday: Bool
    let isApplicable: Bool
    let color: Color

    var body: some View {
        let day = Calendar.current.component(.day, from: date)
        ZStack {
            if isCompleted {
                RoundedRectangle(cornerRadius: 6)
                    .fill(color)
            } else if isApplicable {
                RoundedRectangle(cornerRadius: 6)
                    .fill(Color.gray.opacity(0.1))
            }

            Text("\(day)")
                .font(.caption2)
                .foregroundStyle(
                    isCompleted ? .white :
                    isToday ? color :
                    isApplicable ? .primary : .tertiary
                )
                .bold(isToday)
        }
        .frame(height: 32)
        .overlay(
            isToday && !isCompleted
                ? RoundedRectangle(cornerRadius: 6)
                    .stroke(color, lineWidth: 1.5)
                : nil
        )
    }
}

#Preview {
    HabitCalendarView(habit: Habit(name: "Test", emoji: "💧", colorHex: "4D96FF"))
}
