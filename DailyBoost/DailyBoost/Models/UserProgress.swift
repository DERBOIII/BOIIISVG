import Foundation
import SwiftData

@Model
final class UserProgress {
    var id: UUID
    var appOpenStreak: Int
    var lastOpenDate: Date
    var totalHabitsCompleted: Int
    var totalChallengesCompleted: Int
    var longestOverallStreak: Int
    var joinDate: Date

    init() {
        self.id = UUID()
        self.appOpenStreak = 1
        self.lastOpenDate = Calendar.current.startOfDay(for: Date.now)
        self.totalHabitsCompleted = 0
        self.totalChallengesCompleted = 0
        self.longestOverallStreak = 1
        self.joinDate = Date.now
    }

    func recordAppOpen() {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date.now)
        let lastOpen = calendar.startOfDay(for: lastOpenDate)

        if today == lastOpen {
            return
        }

        if let yesterday = calendar.date(byAdding: .day, value: -1, to: today),
           calendar.startOfDay(for: yesterday) == lastOpen {
            appOpenStreak += 1
        } else {
            appOpenStreak = 1
        }

        if appOpenStreak > longestOverallStreak {
            longestOverallStreak = appOpenStreak
        }

        lastOpenDate = today
    }

    var daysSinceJoining: Int {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.day], from: joinDate, to: Date.now)
        return max(1, (components.day ?? 0) + 1)
    }
}
