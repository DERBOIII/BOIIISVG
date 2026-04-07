import Foundation
import SwiftData

struct HabitCompletionResult {
    let completed: Bool
    let milestone: Int?
}

final class HabitService {
    static let shared = HabitService()

    private init() {}

    /// Create a new habit.
    func addHabit(
        name: String,
        emoji: String,
        colorHex: String,
        frequency: HabitFrequency,
        context: ModelContext
    ) -> Habit {
        let habit = Habit(name: name, emoji: emoji, colorHex: colorHex, frequency: frequency)
        context.insert(habit)
        try? context.save()
        return habit
    }

    /// Delete a habit.
    func deleteHabit(_ habit: Habit, context: ModelContext) {
        context.delete(habit)
        try? context.save()
    }

    /// Archive a habit.
    func archiveHabit(_ habit: Habit, context: ModelContext) {
        habit.archivedAt = Date.now
        try? context.save()
    }

    /// Unarchive a habit.
    func unarchiveHabit(_ habit: Habit, context: ModelContext) {
        habit.archivedAt = nil
        try? context.save()
    }

    /// Toggle habit completion for a given date. Returns whether it's now completed and any milestone.
    func toggleCompletion(for habit: Habit, on date: Date = .now, context: ModelContext) -> HabitCompletionResult {
        let calendar = Calendar.current
        let targetDay = calendar.startOfDay(for: date)

        // Find existing record for this habit and date
        if let existingRecord = habit.records.first(where: {
            calendar.startOfDay(for: $0.date) == targetDay
        }) {
            existingRecord.completed.toggle()
            try? context.save()
            let milestone = existingRecord.completed
                ? StreakCalculator.milestoneReached(streak: habit.currentStreak)
                : nil
            return HabitCompletionResult(completed: existingRecord.completed, milestone: milestone)
        }

        // Create new record
        let record = DayRecord(date: targetDay, completed: true, habit: habit)
        context.insert(record)
        try? context.save()

        let milestone = StreakCalculator.milestoneReached(streak: habit.currentStreak)
        return HabitCompletionResult(completed: true, milestone: milestone)
    }

    /// Get habits applicable for a given date based on their frequency.
    func habitsForDate(_ date: Date, allHabits: [Habit]) -> [Habit] {
        let calendar = Calendar.current
        let weekday = calendar.component(.weekday, from: date)
        let dayStart = calendar.startOfDay(for: date)

        return allHabits.filter { habit in
            !habit.isArchived &&
            calendar.startOfDay(for: habit.createdAt) <= dayStart &&
            habit.frequency.includesWeekday(weekday)
        }
    }

    /// Count habits completed today.
    func completedCountToday(habits: [Habit]) -> Int {
        habits.filter { $0.isCompletedToday }.count
    }

    /// Check if all habits for today are completed.
    func allCompletedToday(habits: [Habit]) -> Bool {
        let todayHabits = habitsForDate(Date.now, allHabits: habits)
        guard !todayHabits.isEmpty else { return false }
        return todayHabits.allSatisfy { $0.isCompletedToday }
    }
}
