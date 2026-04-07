import SwiftUI

struct QuoteCardView: View {
    let quote: Quote?

    @State private var appeared = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            if let quote {
                // Category pill
                HStack {
                    Text("\(quote.category.emoji) \(quote.category.displayName)")
                        .font(.caption.bold())
                        .foregroundStyle(.white.opacity(0.8))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Capsule().fill(.white.opacity(0.15)))

                    Spacer()

                    ShareLink(item: "\"\(quote.text)\" — \(quote.author)") {
                        Image(systemName: "square.and.arrow.up")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.7))
                    }
                }

                // Quote text
                Text("\"\(quote.text)\"")
                    .font(.body.italic())
                    .foregroundStyle(.white)
                    .lineSpacing(4)
                    .fixedSize(horizontal: false, vertical: true)

                // Author
                Text("— \(quote.author)")
                    .font(.subheadline.bold())
                    .foregroundStyle(.white.opacity(0.7))
            } else {
                Text("Loading quote...")
                    .foregroundStyle(.white.opacity(0.5))
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            LinearGradient(
                colors: [
                    Color(hex: "667eea"),
                    Color(hex: "764ba2")
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: Color(hex: "764ba2").opacity(0.3), radius: 15, x: 0, y: 8)
        .scaleEffect(appeared ? 1 : 0.95)
        .opacity(appeared ? 1 : 0)
        .onAppear {
            withAnimation(.smooth) {
                appeared = true
            }
        }
    }
}

#Preview {
    QuoteCardView(quote: Quote(
        id: 1,
        text: "The secret of getting ahead is getting started.",
        author: "Mark Twain",
        category: .motivation
    ))
    .padding()
}
