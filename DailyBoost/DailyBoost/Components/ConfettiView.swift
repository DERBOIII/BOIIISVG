import SwiftUI

struct ConfettiView: View {
    @Binding var isActive: Bool

    @State private var particles: [ConfettiParticle] = []
    @State private var animationTimer: Timer?

    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 60.0)) { timeline in
            Canvas { context, size in
                for particle in particles {
                    let rect = CGRect(
                        x: particle.x - particle.size / 2,
                        y: particle.y - particle.size / 2,
                        width: particle.size,
                        height: particle.size * 0.6
                    )
                    context.fill(
                        Path(rect.applying(CGAffineTransform(rotationAngle: particle.rotation)
                            .translatedBy(x: particle.x, y: particle.y))),
                        with: .color(particle.color.opacity(particle.opacity))
                    )
                    // Simpler rendering: colored rectangles
                    var rectPath = Path()
                    rectPath.addRoundedRect(in: CGRect(
                        x: particle.x - particle.size / 2,
                        y: particle.y - particle.size / 2,
                        width: particle.size,
                        height: particle.size * 0.6
                    ), cornerSize: CGSize(width: 1, height: 1))
                    context.fill(rectPath, with: .color(particle.color.opacity(particle.opacity)))
                }
            }
        }
        .onChange(of: isActive) { _, newValue in
            if newValue {
                spawnParticles()
                DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                    isActive = false
                    particles.removeAll()
                }
            }
        }
        .allowsHitTesting(false)
    }

    private func spawnParticles() {
        let colors: [Color] = [
            .red, .orange, .yellow, .green, .blue, .purple, .pink,
            .accentOrange, .accentBlue, .accentGreen, .accentPurple
        ]

        particles = (0..<100).map { _ in
            ConfettiParticle(
                x: CGFloat.random(in: 50...350),
                y: CGFloat.random(in: -50...0),
                size: CGFloat.random(in: 4...8),
                color: colors.randomElement()!,
                velocityX: CGFloat.random(in: -3...3),
                velocityY: CGFloat.random(in: 2...8),
                rotation: CGFloat.random(in: 0...(.pi * 2)),
                rotationSpeed: CGFloat.random(in: -0.2...0.2),
                opacity: 1.0
            )
        }

        // Animate particles with gravity
        animationTimer?.invalidate()
        var elapsed: Double = 0
        animationTimer = Timer.scheduledTimer(withTimeInterval: 1.0 / 60.0, repeats: true) { timer in
            elapsed += 1.0 / 60.0
            for i in particles.indices {
                particles[i].x += particles[i].velocityX
                particles[i].y += particles[i].velocityY
                particles[i].velocityY += 0.15 // gravity
                particles[i].rotation += particles[i].rotationSpeed
                particles[i].opacity = max(0, 1.0 - elapsed / 3.0)
            }
            if elapsed >= 3.0 {
                timer.invalidate()
            }
        }
    }
}

struct ConfettiParticle {
    var x: CGFloat
    var y: CGFloat
    var size: CGFloat
    var color: Color
    var velocityX: CGFloat
    var velocityY: CGFloat
    var rotation: CGFloat
    var rotationSpeed: CGFloat
    var opacity: Double
}

#Preview {
    ConfettiView(isActive: .constant(true))
}
