import SwiftUI
import SwiftData

struct AddHabitView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var selectedEmoji = "⭐"
    @State private var selectedColorHex = Color.habitColors[0]
    @State private var frequency: HabitFrequency = .daily
    @State private var customDays: Set<Int> = []

    private let emojis = [
        "⭐", "💧", "📚", "🏃", "🧘", "💪", "🎯", "✍️",
        "🌱", "💤", "🍎", "🧠", "🎨", "🎵", "💊", "🚶",
        "🧹", "📝", "🙏", "❤️", "🥗", "🏋️", "☀️", "🔥"
    ]

    var body: some View {
        NavigationStack {
            Form {
                // Name
                Section("Habit Name") {
                    TextField("e.g. Drink 8 glasses of water", text: $name)
                }

                // Emoji
                Section("Icon") {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 8), spacing: 10) {
                        ForEach(emojis, id: \.self) { emoji in
                            Text(emoji)
                                .font(.title2)
                                .frame(width: 40, height: 40)
                                .background(
                                    selectedEmoji == emoji
                                        ? Color.accentOrange.opacity(0.2)
                                        : Color.clear
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(selectedEmoji == emoji ? Color.accentOrange : Color.clear, lineWidth: 2)
                                )
                                .onTapGesture {
                                    selectedEmoji = emoji
                                }
                        }
                    }
                    .padding(.vertical, 4)
                }

                // Color
                Section("Color") {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 6), spacing: 10) {
                        ForEach(Color.habitColors, id: \.self) { colorHex in
                            Circle()
                                .fill(Color(hex: colorHex))
                                .frame(width: 36, height: 36)
                                .overlay(
                                    Circle()
                                        .stroke(Color.primary, lineWidth: selectedColorHex == colorHex ? 3 : 0)
                                        .padding(2)
                                )
                                .onTapGesture {
                                    selectedColorHex = colorHex
                                }
                        }
                    }
                    .padding(.vertical, 4)
                }

                // Frequency
                Section("Frequency") {
                    Picker("Repeat", selection: $frequency) {
                        Text("Every Day").tag(HabitFrequency.daily)
                        Text("Weekdays").tag(HabitFrequency.weekdays)
                        Text("Weekends").tag(HabitFrequency.weekends)
                        Text("Custom").tag(HabitFrequency.custom(customDays))
                    }
                    .pickerStyle(.segmented)

                    if case .custom = frequency {
                        HStack(spacing: 8) {
                            ForEach(1...7, id: \.self) { day in
                                let symbol = Calendar.current.shortWeekdaySymbols[day - 1]
                                Text(String(symbol.prefix(2)))
                                    .font(.caption.bold())
                                    .frame(width: 36, height: 36)
                                    .background(
                                        customDays.contains(day)
                                            ? Color.accentOrange
                                            : Color.gray.opacity(0.15)
                                    )
                                    .foregroundStyle(customDays.contains(day) ? .white : .primary)
                                    .clipShape(Circle())
                                    .onTapGesture {
                                        if customDays.contains(day) {
                                            customDays.remove(day)
                                        } else {
                                            customDays.insert(day)
                                        }
                                        frequency = .custom(customDays)
                                    }
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("New Habit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveHabit()
                    }
                    .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                    .bold()
                }
            }
        }
    }

    private func saveHabit() {
        let trimmedName = name.trimmingCharacters(in: .whitespaces)
        guard !trimmedName.isEmpty else { return }

        _ = HabitService.shared.addHabit(
            name: trimmedName,
            emoji: selectedEmoji,
            colorHex: selectedColorHex,
            frequency: frequency,
            context: modelContext
        )
        dismiss()
    }
}

#Preview {
    AddHabitView()
        .modelContainer(for: [Habit.self, DayRecord.self], inMemory: true)
}
