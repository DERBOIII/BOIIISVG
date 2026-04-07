import Foundation
import SwiftUI

enum AppTheme: String, CaseIterable, Identifiable {
    case system
    case light
    case dark

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .system: return "System"
        case .light: return "Light"
        case .dark: return "Dark"
        }
    }

    var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }
}

final class AppSettings: ObservableObject {
    @AppStorage("notificationsEnabled") var notificationsEnabled = true
    @AppStorage("notificationHour") var notificationHour = 8
    @AppStorage("notificationMinute") var notificationMinute = 0
    @AppStorage("selectedTheme") var selectedThemeRaw = AppTheme.system.rawValue
    @AppStorage("hasCompletedOnboarding") var hasCompletedOnboarding = false
    @AppStorage("lastQuoteIndex") var lastQuoteIndex = 0
    @AppStorage("lastQuoteDate") var lastQuoteDate: Double = 0
    @AppStorage("habitCompletionCount") var habitCompletionCount = 0
    @AppStorage("interstitialCounter") var interstitialCounter = 0

    var selectedTheme: AppTheme {
        get { AppTheme(rawValue: selectedThemeRaw) ?? .system }
        set { selectedThemeRaw = newValue.rawValue }
    }

    func shouldShowInterstitial() -> Bool {
        interstitialCounter += 1
        return interstitialCounter % 3 == 0
    }
}
