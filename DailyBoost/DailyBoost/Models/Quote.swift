import Foundation

enum QuoteCategory: String, Codable, CaseIterable, Identifiable {
    case motivation
    case discipline
    case growth
    case resilience
    case success
    case gratitude
    case mindset
    case courage
    case persistence
    case happiness

    var id: String { rawValue }

    var displayName: String {
        rawValue.capitalized
    }

    var emoji: String {
        switch self {
        case .motivation: return "🔥"
        case .discipline: return "🎯"
        case .growth: return "🌱"
        case .resilience: return "💪"
        case .success: return "🏆"
        case .gratitude: return "🙏"
        case .mindset: return "🧠"
        case .courage: return "🦁"
        case .persistence: return "⛰️"
        case .happiness: return "☀️"
        }
    }
}

struct Quote: Codable, Identifiable, Hashable {
    let id: Int
    let text: String
    let author: String
    let category: QuoteCategory
}
