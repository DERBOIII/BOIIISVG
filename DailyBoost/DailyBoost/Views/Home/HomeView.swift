import SwiftUI
import SwiftData

struct HomeView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(filter: #Predicate<Habit> { $0.archivedAt == nil },
           sort: \Habit.createdAt) private var habits: [Habit]
    @Query private var progressRecords: [UserProgress]
    @EnvironmentObject private var settings: AppSettings

    @State private var showConfetti = false
    @State private var showSettings = false

    private var todayQuote: Quote? {
        QuoteService.shared.quoteOfTheDay()
    }

    private var todayHabits: [Habit] {
        HabitService.shared.habitsForDate(Date.now, allHabits: habits)
    }

    private var todayProgress: Double {
        guard !todayHabits.isEmpty else { return 0 }
        let completed = todayHabits.filter { $0.isCompletedToday }.count
        return Double(completed) / Double(todayHabits.count)
    }

    private var userProgress: UserProgress {
        if let existing = progressRecords.first {
            return existing
        }
        let newProgress = UserProgress()
        modelContext.insert(newProgress)
        try? modelContext.save()
        return newProgress
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Greeting
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(Date.now.timeGreeting)
                                .font(.title2.bold())
                            Text(Date.now.formatted(.dateTime.weekday(.wide).month(.wide).day()))
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                    }

                    // Streak badge
                    StreakBadgeView(
                        streak: userProgress.appOpenStreak,
                        todayProgress: todayProgress
                    )

                    // Quote of the day
                    QuoteCardView(quote: todayQuote)

                    // Today's habits
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Today's Habits")
                                .font(.headline)

                            Spacer()

                            let completed = todayHabits.filter { $0.isCompletedToday }.count
                            Text("\(completed) of \(todayHabits.count)")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }

                        if todayHabits.isEmpty {
                            VStack(spacing: 8) {
                                Image(systemName: "plus.circle.fill")
                                    .font(.largeTitle)
                                    .foregroundStyle(.accentOrange)
                                Text("No habits yet")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                Text("Go to the Habits tab to add your first habit!")
                                    .font(.caption)
                                    .foregroundStyle(.tertiary)
                                    .multilineTextAlignment(.center)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 24)
                        } else {
                            ForEach(todayHabits) { habit in
                                TodayHabitRow(habit: habit) {
                                    toggleHabit(habit)
                                }
                            }
                        }
                    }
                    .padding(16)
                    .background(Color.secondaryCardBackground)
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                    // Banner ad
                    BannerAdContainer()
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
            .navigationTitle("DailyBoost")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showSettings = true
                    } label: {
                        Image(systemName: "gearshape.fill")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .sheet(isPresented: $showSettings) {
                SettingsView()
            }
            .confetti(isActive: $showConfetti)
            .onAppear {
                userProgress.recordAppOpen()
                try? modelContext.save()
            }
        }
    }

    private func toggleHabit(_ habit: Habit) {
        let result = HabitService.shared.toggleCompletion(for: habit, context: modelContext)

        if result.completed {
            userProgress.totalHabitsCompleted += 1

            if result.milestone != nil {
                showConfetti = true
            }

            // Check if all habits are done
            if HabitService.shared.allCompletedToday(habits: habits) {
                showConfetti = true
            }

            AdManager.shared.trackCompletionAndShowAd()
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(AppSettings())
        .modelContainer(for: [Habit.self, DayRecord.self, Challenge.self, UserProgress.self], inMemory: true)
}
