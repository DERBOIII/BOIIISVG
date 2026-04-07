import Foundation

final class QuoteService {
    static let shared = QuoteService()

    private let quotes: [Quote]

    private init() {
        guard let url = Bundle.main.url(forResource: "quotes", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let decoded = try? JSONDecoder().decode([Quote].self, from: data) else {
            self.quotes = []
            return
        }
        self.quotes = decoded
    }

    /// Returns a deterministic quote for the given date.
    /// All users see the same quote on the same day.
    func quoteOfTheDay(for date: Date = .now) -> Quote? {
        guard !quotes.isEmpty else { return nil }
        let index = date.dayOfEra % quotes.count
        return quotes[index]
    }

    /// Returns a random quote from a specific category.
    func quote(for category: QuoteCategory) -> Quote? {
        quotes.filter { $0.category == category }.randomElement()
    }

    /// Returns all quotes for a specific category.
    func quotes(for category: QuoteCategory) -> [Quote] {
        quotes.filter { $0.category == category }
    }

    /// Returns all available categories.
    var categories: [QuoteCategory] {
        QuoteCategory.allCases
    }

    /// Total number of quotes.
    var count: Int {
        quotes.count
    }
}
