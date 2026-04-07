import Foundation

enum StreakCalculator {
    /// Calculate current streak from an array of completion dates.
    /// Dates should be normalized to start-of-day.
    static func currentStreak(from dates: [Date], referenceDate: Date = .now) -> Int {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: referenceDate)

        let uniqueDays = Set(dates.map { calendar.startOfDay(for: $0) })
            .sorted(by: >)

        guard !uniqueDays.isEmpty else { return 0 }

        // Check if today or yesterday is the most recent completed day
        let yesterday = calendar.date(byAdding: .day, value: -1, to: today)!
        guard let firstDate = uniqueDays.first,
              firstDate == today || firstDate == yesterday else {
            return 0
        }

        var streak = 0
        var expectedDate = firstDate

        for date in uniqueDays {
            if date == expectedDate {
                streak += 1
                expectedDate = calendar.date(byAdding: .day, value: -1, to: expectedDate)!
            } else if date < expectedDate {
                break
            }
        }

        return streak
    }

    /// Calculate the longest streak ever from an array of completion dates.
    static func longestStreak(from dates: [Date]) -> Int {
        let calendar = Calendar.current
        let uniqueDays = Set(dates.map { calendar.startOfDay(for: $0) })
            .sorted()

        guard !uniqueDays.isEmpty else { return 0 }

        var longest = 1
        var current = 1

        for i in 1..<uniqueDays.count {
            let previous = uniqueDays[i - 1]
            let next = uniqueDays[i]
            let dayDiff = calendar.dateComponents([.day], from: previous, to: next).day ?? 0

            if dayDiff == 1 {
                current += 1
                longest = max(longest, current)
            } else if dayDiff > 1 {
                current = 1
            }
        }

        return longest
    }

    /// Check if a streak milestone was reached.
    static func milestoneReached(streak: Int) -> Int? {
        let milestones = [7, 14, 21, 30, 50, 75, 100, 150, 200, 365]
        return milestones.contains(streak) ? streak : nil
    }
}
