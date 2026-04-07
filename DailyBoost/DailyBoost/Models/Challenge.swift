import Foundation
import SwiftData

enum ChallengeCategory: String, Codable, CaseIterable, Identifiable {
    case mindfulness
    case fitness
    case social
    case creativity
    case selfCare
    case learning

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .mindfulness: return "Mindfulness"
        case .fitness: return "Fitness"
        case .social: return "Social"
        case .creativity: return "Creativity"
        case .selfCare: return "Self Care"
        case .learning: return "Learning"
        }
    }

    var emoji: String {
        switch self {
        case .mindfulness: return "🧘"
        case .fitness: return "💪"
        case .social: return "👥"
        case .creativity: return "🎨"
        case .selfCare: return "🛁"
        case .learning: return "📚"
        }
    }
}

struct ChallengeTemplate: Codable, Identifiable {
    let id: Int
    let title: String
    let description: String
    let category: ChallengeCategory
    let durationMinutes: Int?
}

@Model
final class Challenge {
    var id: UUID
    var title: String
    var descriptionText: String
    var category: ChallengeCategory
    var durationMinutes: Int?
    var assignedDate: Date
    var completedAt: Date?

    @Relationship(deleteRule: .cascade, inverse: \DayRecord.challenge)
    var records: [DayRecord] = []

    init(from template: ChallengeTemplate, date: Date) {
        self.id = UUID()
        self.title = template.title
        self.descriptionText = template.description
        self.category = template.category
        self.durationMinutes = template.durationMinutes
        self.assignedDate = Calendar.current.startOfDay(for: date)
        self.completedAt = nil
    }

    var isCompleted: Bool {
        completedAt != nil
    }

    var isToday: Bool {
        Calendar.current.isDateInToday(assignedDate)
    }
}
