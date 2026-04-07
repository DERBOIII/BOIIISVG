import Foundation
import SwiftData
import SwiftUI

enum HabitFrequency: Codable, Hashable {
    case daily
    case weekdays
    case weekends
    case custom(Set<Int>) // 1 = Sunday ... 7 = Saturday

    var displayName: String {
        switch self {
        case .daily: return "Every Day"
        case .weekdays: return "Weekdays"
        case .weekends: return "Weekends"
        case .custom(let days):
            let symbols = Calendar.current.shortWeekdaySymbols
            let sorted = days.sorted()
            return sorted.map { symbols[$0 - 1] }.joined(separator: ", ")
        }
    }

    func includesWeekday(_ weekday: Int) -> Bool {
        switch self {
        case .daily: return true
        case .weekdays: return (2...6).contains(weekday)
        case .weekends: return weekday == 1 || weekday == 7
        case .custom(let days): return days.contains(weekday)
        }
    }
}

@Model
final class Habit {
    var id: UUID
    var name: String
    var emoji: String
    var colorHex: String
    var frequency: HabitFrequency
    var createdAt: Date
    var archivedAt: Date?

    @Relationship(deleteRule: .cascade, inverse: \DayRecord.habit)
    var records: [DayRecord] = []

    init(
        name: String,
        emoji: String = "⭐",
        colorHex: String = "FF7E6B",
        frequency: HabitFrequency = .daily
    ) {
        self.id = UUID()
        self.name = name
        self.emoji = emoji
        self.colorHex = colorHex
        self.frequency = frequency
        self.createdAt = Date.now
        self.archivedAt = nil
    }

    var isArchived: Bool {
        archivedAt != nil
    }

    var color: Color {
        Color(hex: colorHex)
    }

    var completedDates: [Date] {
        records
            .filter { $0.completed }
            .map { Calendar.current.startOfDay(for: $0.date) }
            .sorted()
    }

    var isCompletedToday: Bool {
        let today = Calendar.current.startOfDay(for: Date.now)
        return records.contains { $0.completed && Calendar.current.startOfDay(for: $0.date) == today }
    }

    var currentStreak: Int {
        StreakCalculator.currentStreak(from: completedDates)
    }

    var longestStreak: Int {
        StreakCalculator.longestStreak(from: completedDates)
    }

    var completionRateLast30Days: Double {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date.now)
        guard let thirtyDaysAgo = calendar.date(byAdding: .day, value: -29, to: today) else { return 0 }

        var applicableDays = 0
        var completedDays = 0
        let completedSet = Set(completedDates.map { calendar.startOfDay(for: $0) })

        var current = thirtyDaysAgo
        while current <= today {
            let weekday = calendar.component(.weekday, from: current)
            if frequency.includesWeekday(weekday) && current >= calendar.startOfDay(for: createdAt) {
                applicableDays += 1
                if completedSet.contains(current) {
                    completedDays += 1
                }
            }
            current = calendar.date(byAdding: .day, value: 1, to: current)!
        }

        return applicableDays > 0 ? Double(completedDays) / Double(applicableDays) : 0
    }
}
