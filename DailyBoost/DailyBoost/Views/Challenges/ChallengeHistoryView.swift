import SwiftUI
import SwiftData

struct ChallengeHistoryView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Challenge.assignedDate, order: .reverse) private var challenges: [Challenge]

    private var pastChallenges: [Challenge] {
        let today = Calendar.current.startOfDay(for: Date.now)
        return challenges.filter { $0.assignedDate < today }
    }

    var body: some View {
        List {
            if pastChallenges.isEmpty {
                ContentUnavailableView(
                    "No Past Challenges",
                    systemImage: "clock",
                    description: Text("Past challenges will appear here.")
                )
            } else {
                ForEach(pastChallenges) { challenge in
                    ChallengeHistoryRow(challenge: challenge)
                }
            }
        }
        .navigationTitle("Past Challenges")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct ChallengeHistoryRow: View {
    let challenge: Challenge

    var body: some View {
        HStack(spacing: 12) {
            Text(challenge.category.emoji)
                .font(.title2)
                .frame(width: 40, height: 40)
                .background(Color.accentOrange.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 10))

            VStack(alignment: .leading, spacing: 2) {
                Text(challenge.title)
                    .font(.subheadline.bold())

                Text(challenge.assignedDate.shortDateString)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            if challenge.isCompleted {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(.green)
            } else {
                Image(systemName: "xmark.circle.fill")
                    .foregroundStyle(.red.opacity(0.5))
            }
        }
    }
}

#Preview {
    NavigationStack {
        ChallengeHistoryView()
    }
    .modelContainer(for: [Challenge.self, DayRecord.self], inMemory: true)
}
