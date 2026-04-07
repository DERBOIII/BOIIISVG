import SwiftUI
import SwiftData

struct HabitListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Habit.createdAt) private var allHabits: [Habit]

    @State private var showAddSheet = false

    private var activeHabits: [Habit] {
        allHabits.filter { !$0.isArchived }
    }

    private var archivedHabits: [Habit] {
        allHabits.filter { $0.isArchived }
    }

    var body: some View {
        NavigationStack {
            Group {
                if allHabits.isEmpty {
                    emptyState
                } else {
                    habitList
                }
            }
            .navigationTitle("My Habits")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                            .bold()
                    }
                }
            }
            .sheet(isPresented: $showAddSheet) {
                AddHabitView()
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "sparkles")
                .font(.system(size: 48))
                .foregroundStyle(.accentOrange)

            Text("Start Building Great Habits")
                .font(.title3.bold())

            Text("Tap the + button to create your first habit and begin your journey.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)

            Button {
                showAddSheet = true
            } label: {
                Label("Add First Habit", systemImage: "plus.circle.fill")
                    .font(.headline)
                    .padding()
                    .background(Color.accentOrange)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
            }
            .padding(.top, 8)
        }
    }

    private var habitList: some View {
        List {
            if !activeHabits.isEmpty {
                Section("Active") {
                    ForEach(activeHabits) { habit in
                        NavigationLink(destination: HabitDetailView(habit: habit)) {
                            HabitListRow(habit: habit)
                        }
                        .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                            Button(role: .destructive) {
                                HabitService.shared.deleteHabit(habit, context: modelContext)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }

                            Button {
                                HabitService.shared.archiveHabit(habit, context: modelContext)
                            } label: {
                                Label("Archive", systemImage: "archivebox")
                            }
                            .tint(.orange)
                        }
                    }
                }
            }

            if !archivedHabits.isEmpty {
                Section("Archived") {
                    ForEach(archivedHabits) { habit in
                        HabitListRow(habit: habit)
                            .opacity(0.6)
                            .swipeActions(edge: .trailing) {
                                Button {
                                    HabitService.shared.unarchiveHabit(habit, context: modelContext)
                                } label: {
                                    Label("Unarchive", systemImage: "arrow.uturn.backward")
                                }
                                .tint(.blue)

                                Button(role: .destructive) {
                                    HabitService.shared.deleteHabit(habit, context: modelContext)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                    }
                }
            }

            // Banner ad section
            Section {
                BannerAdContainer()
                    .listRowInsets(EdgeInsets())
            }
        }
    }
}

struct HabitListRow: View {
    let habit: Habit

    var body: some View {
        HStack(spacing: 12) {
            Text(habit.emoji)
                .font(.title2)
                .frame(width: 40, height: 40)
                .background(habit.color.opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 10))

            VStack(alignment: .leading, spacing: 2) {
                Text(habit.name)
                    .font(.body.bold())

                Text(habit.frequency.displayName)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            if habit.currentStreak > 0 {
                HStack(spacing: 2) {
                    Image(systemName: "flame.fill")
                        .font(.caption)
                        .foregroundStyle(.orange)
                    Text("\(habit.currentStreak)")
                        .font(.subheadline.bold())
                        .foregroundStyle(.orange)
                }
            }

            Circle()
                .fill(habit.isCompletedToday ? Color.green : Color.gray.opacity(0.2))
                .frame(width: 12, height: 12)
        }
    }
}

#Preview {
    HabitListView()
        .modelContainer(for: [Habit.self, DayRecord.self], inMemory: true)
}
