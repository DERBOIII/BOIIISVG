import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)

            HabitListView()
                .tabItem {
                    Label("Habits", systemImage: "checkmark.circle.fill")
                }
                .tag(1)

            ChallengeView()
                .tabItem {
                    Label("Challenge", systemImage: "flame.fill")
                }
                .tag(2)

            StatsView()
                .tabItem {
                    Label("Stats", systemImage: "chart.bar.fill")
                }
                .tag(3)
        }
        .tint(.accentOrange)
    }
}

#Preview {
    MainTabView()
        .environmentObject(AppSettings())
        .modelContainer(for: [Habit.self, DayRecord.self, Challenge.self, UserProgress.self], inMemory: true)
}
