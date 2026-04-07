import Foundation
import SwiftData

@Model
final class DayRecord {
    var id: UUID
    var date: Date
    var completed: Bool
    var habit: Habit?
    var challenge: Challenge?

    init(date: Date, completed: Bool = true, habit: Habit? = nil, challenge: Challenge? = nil) {
        self.id = UUID()
        self.date = Calendar.current.startOfDay(for: date)
        self.completed = completed
        self.habit = habit
        self.challenge = challenge
    }
}
