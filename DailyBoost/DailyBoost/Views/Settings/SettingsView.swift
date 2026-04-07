import SwiftUI
import SwiftData

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @EnvironmentObject private var settings: AppSettings

    @State private var showResetAlert = false

    var body: some View {
        NavigationStack {
            List {
                Section("Notifications") {
                    NavigationLink {
                        NotificationSettingsView()
                    } label: {
                        Label("Reminders", systemImage: "bell.fill")
                    }
                }

                Section("Appearance") {
                    NavigationLink {
                        ThemePickerView()
                    } label: {
                        Label {
                            HStack {
                                Text("Theme")
                                Spacer()
                                Text(settings.selectedTheme.displayName)
                                    .foregroundStyle(.secondary)
                            }
                        } icon: {
                            Image(systemName: "paintbrush.fill")
                        }
                    }
                }

                Section("About") {
                    NavigationLink {
                        AboutView()
                    } label: {
                        Label("About DailyBoost", systemImage: "info.circle.fill")
                    }
                }

                Section {
                    Button(role: .destructive) {
                        showResetAlert = true
                    } label: {
                        Label("Reset All Data", systemImage: "trash.fill")
                            .foregroundStyle(.red)
                    }
                } footer: {
                    Text("This will delete all your habits, records, and progress. This action cannot be undone.")
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .bold()
                }
            }
            .alert("Reset All Data?", isPresented: $showResetAlert) {
                Button("Cancel", role: .cancel) {}
                Button("Reset", role: .destructive) {
                    resetAllData()
                }
            } message: {
                Text("All your habits, streaks, and progress will be permanently deleted.")
            }
        }
    }

    private func resetAllData() {
        do {
            try modelContext.delete(model: DayRecord.self)
            try modelContext.delete(model: Habit.self)
            try modelContext.delete(model: Challenge.self)
            try modelContext.delete(model: UserProgress.self)
            try modelContext.save()
        } catch {
            print("Failed to reset data: \(error)")
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(AppSettings())
        .modelContainer(for: [Habit.self, DayRecord.self, Challenge.self, UserProgress.self], inMemory: true)
}
