import SwiftUI
import SwiftData

struct StatsView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(filter: #Predicate<Habit> { $0.archivedAt == nil },
           sort: \Habit.createdAt) private var habits: [Habit]
    @Query private var progressRecords: [UserProgress]

    private var userProgress: UserProgress? {
        progressRecords.first
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Overview stat cards
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                        StatCard(
                            title: "Days Tracked",
                            value: "\(userProgress?.daysSinceJoining ?? 0)",
                            icon: "calendar",
                            color: .accentBlue
                        )
                        StatCard(
                            title: "App Streak",
                            value: "\(userProgress?.appOpenStreak ?? 0)",
                            icon: "flame.fill",
                            color: .orange
                        )
                        StatCard(
                            title: "Habits Done",
                            value: "\(userProgress?.totalHabitsCompleted ?? 0)",
                            icon: "checkmark.circle.fill",
                            color: .accentGreen
                        )
                        StatCard(
                            title: "Challenges",
                            value: "\(userProgress?.totalChallengesCompleted ?? 0)",
                            icon: "star.fill",
                            color: .accentPurple
                        )
                    }

                    // Weekly chart
                    WeeklyChartView(habits: habits)

                    // Per-habit completion rates
                    if !habits.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Completion Rates (30 Days)")
                                .font(.headline)

                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    ForEach(habits) { habit in
                                        CompletionRateView(habit: habit)
                                    }
                                }
                                .padding(.horizontal, 4)
                            }
                        }
                        .padding()
                        .background(Color.secondaryCardBackground)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }

                    // 30-day streak timeline
                    StreakTimelineView(habits: habits)

                    // Banner ad
                    BannerAdContainer()
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
            .navigationTitle("Statistics")
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    @State private var appeared = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: icon)
                    .font(.title3)
                    .foregroundStyle(color)
                Spacer()
            }

            Text(value)
                .font(.system(size: 28, weight: .bold, design: .rounded))

            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
        .background(Color.secondaryCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .scaleEffect(appeared ? 1 : 0.9)
        .opacity(appeared ? 1 : 0)
        .onAppear {
            withAnimation(.bouncy) {
                appeared = true
            }
        }
    }
}

#Preview {
    StatsView()
        .modelContainer(for: [Habit.self, DayRecord.self, Challenge.self, UserProgress.self], inMemory: true)
}
