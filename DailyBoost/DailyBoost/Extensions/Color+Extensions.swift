import SwiftUI

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }

    static let habitColors: [String] = [
        "FF6B6B", "FF8E72", "FFA94D", "FFD93D",
        "6BCB77", "4D96FF", "9B59B6", "E91E63",
        "00BCD4", "FF7043", "8BC34A", "7C4DFF"
    ]

    static let accentOrange = Color(hex: "FF7E6B")
    static let accentBlue = Color(hex: "4D96FF")
    static let accentGreen = Color(hex: "6BCB77")
    static let accentPurple = Color(hex: "9B59B6")
    static let accentYellow = Color(hex: "FFD93D")

    static let cardBackground = Color(.systemBackground)
    static let secondaryCardBackground = Color(.secondarySystemBackground)
}
