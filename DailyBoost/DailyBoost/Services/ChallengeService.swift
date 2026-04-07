import Foundation
import SwiftData

final class ChallengeService {
    static let shared = ChallengeService()

    private let templates: [ChallengeTemplate]

    private init() {
        guard let url = Bundle.main.url(forResource: "challenges", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let decoded = try? JSONDecoder().decode([ChallengeTemplate].self, from: data) else {
            self.templates = []
            return
        }
        self.templates = decoded
    }

    /// Get or create today's challenge.
    func challengeForToday(context: ModelContext) -> Challenge? {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date.now)

        // Check if a challenge already exists for today
        let predicate = #Predicate<Challenge> { challenge in
            challenge.assignedDate == today
        }
        let descriptor = FetchDescriptor<Challenge>(predicate: predicate)

        if let existing = try? context.fetch(descriptor).first {
            return existing
        }

        // Create a new challenge from templates
        guard !templates.isEmpty else { return nil }
        let index = Date.now.dayOfEra % templates.count
        let template = templates[index]

        let challenge = Challenge(from: template, date: today)
        context.insert(challenge)
        try? context.save()

        return challenge
    }

    /// Mark a challenge as completed.
    func completeChallenge(_ challenge: Challenge, context: ModelContext) {
        challenge.completedAt = Date.now
        let record = DayRecord(date: Date.now, completed: true, challenge: challenge)
        context.insert(record)
        try? context.save()
    }

    /// Get past challenges.
    func pastChallenges(context: ModelContext, limit: Int = 30) -> [Challenge] {
        let today = Calendar.current.startOfDay(for: Date.now)
        let predicate = #Predicate<Challenge> { challenge in
            challenge.assignedDate < today
        }
        var descriptor = FetchDescriptor<Challenge>(
            predicate: predicate,
            sortBy: [SortDescriptor(\.assignedDate, order: .reverse)]
        )
        descriptor.fetchLimit = limit
        return (try? context.fetch(descriptor)) ?? []
    }

    var templateCount: Int {
        templates.count
    }
}
