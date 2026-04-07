import SwiftUI

struct ThemePickerView: View {
    @EnvironmentObject private var settings: AppSettings

    var body: some View {
        Form {
            Section {
                ForEach(AppTheme.allCases) { theme in
                    Button {
                        settings.selectedTheme = theme
                    } label: {
                        HStack {
                            themeIcon(theme)
                                .frame(width: 32, height: 32)

                            Text(theme.displayName)
                                .foregroundStyle(.primary)

                            Spacer()

                            if settings.selectedTheme == theme {
                                Image(systemName: "checkmark")
                                    .foregroundStyle(.accentOrange)
                                    .bold()
                            }
                        }
                    }
                }
            } footer: {
                Text("Choose how DailyBoost looks. System follows your device settings.")
            }
        }
        .navigationTitle("Appearance")
        .navigationBarTitleDisplayMode(.inline)
    }

    @ViewBuilder
    private func themeIcon(_ theme: AppTheme) -> some View {
        switch theme {
        case .system:
            Image(systemName: "circle.lefthalf.filled")
                .font(.title3)
                .foregroundStyle(.primary)
        case .light:
            Image(systemName: "sun.max.fill")
                .font(.title3)
                .foregroundStyle(.yellow)
        case .dark:
            Image(systemName: "moon.fill")
                .font(.title3)
                .foregroundStyle(.indigo)
        }
    }
}

#Preview {
    NavigationStack {
        ThemePickerView()
            .environmentObject(AppSettings())
    }
}
