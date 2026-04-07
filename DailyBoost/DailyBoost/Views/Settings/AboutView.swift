import SwiftUI

struct AboutView: View {
    var body: some View {
        List {
            Section {
                VStack(spacing: 12) {
                    Text("🔥")
                        .font(.system(size: 64))

                    Text("DailyBoost")
                        .font(.title2.bold())

                    Text("Version 1.0.0")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Text("Build great habits, one day at a time.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical)
            }

            Section {
                Link(destination: URL(string: "https://apps.apple.com/app/id0000000000")!) {
                    Label("Rate on App Store", systemImage: "star.fill")
                }

                Link(destination: URL(string: "https://example.com/privacy")!) {
                    Label("Privacy Policy", systemImage: "hand.raised.fill")
                }

                Link(destination: URL(string: "https://example.com/terms")!) {
                    Label("Terms of Use", systemImage: "doc.text.fill")
                }
            }

            Section {
                HStack {
                    Text("Made with")
                    Image(systemName: "heart.fill")
                        .foregroundStyle(.red)
                        .font(.caption)
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .listRowBackground(Color.clear)
            }
        }
        .navigationTitle("About")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        AboutView()
    }
}
