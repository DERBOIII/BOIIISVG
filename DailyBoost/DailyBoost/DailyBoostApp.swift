import SwiftUI
import SwiftData

@main
struct DailyBoostApp: App {
    @StateObject private var settings = AppSettings()

    init() {
        AdManager.shared.configure()
    }

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(settings)
                .preferredColorScheme(settings.selectedTheme.colorScheme)
                .modelContainer(for: [
                    Habit.self,
                    DayRecord.self,
                    Challenge.self,
                    UserProgress.self
                ])
                .task {
                    await setupOnLaunch()
                }
        }
    }

    private func setupOnLaunch() async {
        // Request notification permissions
        if settings.notificationsEnabled {
            let granted = await NotificationService.shared.requestAuthorization()
            if granted {
                NotificationService.shared.scheduleDailyReminder(
                    hour: settings.notificationHour,
                    minute: settings.notificationMinute
                )
            }
        }
    }
}
