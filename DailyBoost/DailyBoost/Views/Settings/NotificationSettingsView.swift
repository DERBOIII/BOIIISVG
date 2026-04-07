import SwiftUI

struct NotificationSettingsView: View {
    @EnvironmentObject private var settings: AppSettings
    @State private var authorizationStatus: String = "Checking..."

    var body: some View {
        Form {
            Section {
                Toggle("Daily Reminder", isOn: $settings.notificationsEnabled)
                    .onChange(of: settings.notificationsEnabled) { _, enabled in
                        if enabled {
                            Task {
                                let granted = await NotificationService.shared.requestAuthorization()
                                if granted {
                                    NotificationService.shared.scheduleDailyReminder(
                                        hour: settings.notificationHour,
                                        minute: settings.notificationMinute
                                    )
                                }
                            }
                        } else {
                            NotificationService.shared.cancelAll()
                        }
                    }
            } footer: {
                Text("Get a daily reminder to complete your habits.")
            }

            if settings.notificationsEnabled {
                Section("Reminder Time") {
                    DatePicker(
                        "Time",
                        selection: reminderTimeBinding,
                        displayedComponents: .hourAndMinute
                    )
                    .onChange(of: settings.notificationHour) { _, _ in
                        updateNotificationSchedule()
                    }
                    .onChange(of: settings.notificationMinute) { _, _ in
                        updateNotificationSchedule()
                    }
                }
            }

            Section("Status") {
                HStack {
                    Text("Permission")
                    Spacer()
                    Text(authorizationStatus)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle("Notifications")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            let status = await NotificationService.shared.checkAuthorizationStatus()
            switch status {
            case .authorized: authorizationStatus = "Authorized"
            case .denied: authorizationStatus = "Denied - Enable in Settings"
            case .notDetermined: authorizationStatus = "Not Requested"
            case .provisional: authorizationStatus = "Provisional"
            case .ephemeral: authorizationStatus = "Ephemeral"
            @unknown default: authorizationStatus = "Unknown"
            }
        }
    }

    private var reminderTimeBinding: Binding<Date> {
        Binding(
            get: {
                var components = DateComponents()
                components.hour = settings.notificationHour
                components.minute = settings.notificationMinute
                return Calendar.current.date(from: components) ?? Date.now
            },
            set: { date in
                let components = Calendar.current.dateComponents([.hour, .minute], from: date)
                settings.notificationHour = components.hour ?? 8
                settings.notificationMinute = components.minute ?? 0
            }
        )
    }

    private func updateNotificationSchedule() {
        NotificationService.shared.scheduleDailyReminder(
            hour: settings.notificationHour,
            minute: settings.notificationMinute
        )
    }
}

#Preview {
    NavigationStack {
        NotificationSettingsView()
            .environmentObject(AppSettings())
    }
}
