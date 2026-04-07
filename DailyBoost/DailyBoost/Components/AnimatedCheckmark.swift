import SwiftUI

struct AnimatedCheckmark: View {
    let isChecked: Bool
    var size: CGFloat = 28
    var color: Color = .accentGreen
    var onToggle: () -> Void

    @State private var trimEnd: CGFloat = 0

    var body: some View {
        Button(action: {
            let generator = UIImpactFeedbackGenerator(style: .medium)
            generator.impactOccurred()
            onToggle()
        }) {
            ZStack {
                Circle()
                    .fill(isChecked ? color : Color.clear)
                    .overlay(
                        Circle()
                            .stroke(isChecked ? color : Color.gray.opacity(0.3), lineWidth: 2)
                    )

                if isChecked {
                    CheckmarkShape()
                        .trim(from: 0, to: trimEnd)
                        .stroke(Color.white, style: StrokeStyle(lineWidth: 2.5, lineCap: .round, lineJoin: .round))
                        .padding(size * 0.25)
                }
            }
            .frame(width: size, height: size)
        }
        .buttonStyle(.plain)
        .onChange(of: isChecked) { _, newValue in
            if newValue {
                withAnimation(.easeOut(duration: 0.3)) {
                    trimEnd = 1.0
                }
            } else {
                trimEnd = 0
            }
        }
        .onAppear {
            trimEnd = isChecked ? 1.0 : 0
        }
    }
}

struct CheckmarkShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height
        path.move(to: CGPoint(x: w * 0.15, y: h * 0.5))
        path.addLine(to: CGPoint(x: w * 0.4, y: h * 0.75))
        path.addLine(to: CGPoint(x: w * 0.85, y: h * 0.25))
        return path
    }
}

#Preview {
    HStack(spacing: 20) {
        AnimatedCheckmark(isChecked: false) {}
        AnimatedCheckmark(isChecked: true) {}
        AnimatedCheckmark(isChecked: true, color: .accentBlue) {}
    }
}
