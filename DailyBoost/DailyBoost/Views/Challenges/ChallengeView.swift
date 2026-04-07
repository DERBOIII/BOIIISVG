import SwiftUI
import SwiftData

struct ChallengeView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var progressRecords: [UserProgress]
    @EnvironmentObject private var settings: AppSettings

    @State private var todayChallenge: Challenge?
    @State private var showConfetti = false
    @State private var showHistory = false

    private var userProgress: UserProgress? {
        progressRecords.first
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    if let challenge = todayChallenge {
                        // Challenge card
                        VStack(spacing: 20) {
                            // Category badge
                            HStack {
                                Text("\(challenge.category.emoji) \(challenge.category.displayName)")
                                    .font(.caption.bold())
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(Capsule().fill(Color.accentOrange.opacity(0.15)))
                                    .foregroundStyle(.accentOrange)

                                Spacer()

                                if challenge.isCompleted {
                                    Label("Done", systemImage: "checkmark.circle.fill")
                                        .font(.caption.bold())
                                        .foregroundStyle(.green)
                                }
                            }

                            // Title and description
                            VStack(spacing: 8) {
                                Text(challenge.title)
                                    .font(.title2.bold())
                                    .multilineTextAlignment(.center)

                                Text(challenge.descriptionText)
                                    .font(.body)
                                    .foregroundStyle(.secondary)
                                    .multilineTextAlignment(.center)
                                    .lineSpacing(4)
                            }

                            // Timer (if applicable)
                            if let minutes = challenge.durationMinutes, !challenge.isCompleted {
                                TimerView(totalMinutes: minutes) {
                                    completeChallenge(challenge)
                                }
                            }

                            // Complete button
                            if !challenge.isCompleted {
                                Button {
                                    completeChallenge(challenge)
                                } label: {
                                    HStack {
                                        Image(systemName: "checkmark.circle.fill")
                                        Text("Complete Challenge")
                                    }
                                    .font(.headline)
                                    .foregroundStyle(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(
                                        LinearGradient(
                                            colors: [.accentOrange, .orange],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .clipShape(RoundedRectangle(cornerRadius: 14))
                                }
                            } else {
                                VStack(spacing: 8) {
                                    Image(systemName: "star.fill")
                                        .font(.largeTitle)
                                        .foregroundStyle(.yellow)

                                    Text("Challenge Completed!")
                                        .font(.headline)
                                        .foregroundStyle(.green)

                                    Text("Come back tomorrow for a new challenge.")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                .padding()
                            }
                        }
                        .padding(24)
                        .background(Color.secondaryCardBackground)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                    } else {
                        ProgressView("Loading today's challenge...")
                    }

                    // History link
                    Button {
                        showHistory = true
                    } label: {
                        HStack {
                            Image(systemName: "clock.arrow.circlepath")
                            Text("Past Challenges")
                            Spacer()
                            Image(systemName: "chevron.right")
                        }
                        .font(.subheadline)
                        .foregroundStyle(.primary)
                        .padding()
                        .background(Color.secondaryCardBackground)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }

                    // Banner ad
                    BannerAdContainer()
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
            .navigationTitle("Daily Challenge")
            .navigationDestination(isPresented: $showHistory) {
                ChallengeHistoryView()
            }
            .confetti(isActive: $showConfetti)
            .onAppear {
                loadTodayChallenge()
            }
        }
    }

    private func loadTodayChallenge() {
        todayChallenge = ChallengeService.shared.challengeForToday(context: modelContext)
    }

    private func completeChallenge(_ challenge: Challenge) {
        ChallengeService.shared.completeChallenge(challenge, context: modelContext)
        userProgress?.totalChallengesCompleted += 1
        try? modelContext.save()

        showConfetti = true
        AdManager.shared.trackCompletionAndShowAd()

        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
    }
}

#Preview {
    ChallengeView()
        .environmentObject(AppSettings())
        .modelContainer(for: [Habit.self, DayRecord.self, Challenge.self, UserProgress.self], inMemory: true)
}
