import Foundation
import UserNotifications

final class NotificationService {
    static let shared = NotificationService()

    private let center = UNUserNotificationCenter.current()

    private init() {}

    /// Request notification authorization.
    func requestAuthorization() async -> Bool {
        do {
            return try await center.requestAuthorization(options: [.alert, .badge, .sound])
        } catch {
            return false
        }
    }

    /// Schedule a daily reminder notification.
    func scheduleDailyReminder(hour: Int, minute: Int) {
        // Remove existing daily reminders
        center.removePendingNotificationRequests(withIdentifiers: ["dailyReminder"])

        let content = UNMutableNotificationContent()
        content.title = "DailyBoost"
        content.body = dailyReminderMessage()
        content.sound = .default
        content.badge = 1

        var dateComponents = DateComponents()
        dateComponents.hour = hour
        dateComponents.minute = minute

        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(identifier: "dailyReminder", content: content, trigger: trigger)

        center.add(request)
    }

    /// Schedule a streak warning notification for the evening.
    func scheduleStreakWarning(currentStreak: Int) {
        guard currentStreak > 1 else { return }

        center.removePendingNotificationRequests(withIdentifiers: ["streakWarning"])

        let content = UNMutableNotificationContent()
        content.title = "Don't Break Your Streak! 🔥"
        content.body = "You have a \(currentStreak)-day streak going. Complete your habits before the day ends!"
        content.sound = .default

        var dateComponents = DateComponents()
        dateComponents.hour = 20
        dateComponents.minute = 0

        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(identifier: "streakWarning", content: content, trigger: trigger)

        center.add(request)
    }

    /// Cancel all pending notifications.
    func cancelAll() {
        center.removeAllPendingNotificationRequests()
    }

    /// Check if notifications are authorized.
    func checkAuthorizationStatus() async -> UNAuthorizationStatus {
        let settings = await center.notificationSettings()
        return settings.authorizationStatus
    }

    // MARK: - Private

    private func dailyReminderMessage() -> String {
        let messages = [
            "Time to build great habits! Your daily boost awaits. ✨",
            "A new day, a new opportunity to grow. Check your habits! 🌱",
            "Your habits are waiting for you. Let's make today count! 💪",
            "Rise and shine! Your daily challenge is ready. 🔥",
            "Small steps every day lead to big changes. Let's go! 🚀",
            "Don't forget your habits today. Consistency is key! 🎯",
            "Your future self will thank you. Open DailyBoost! ⭐",
        ]
        return messages.randomElement() ?? messages[0]
    }
}
