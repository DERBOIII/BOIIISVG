import SwiftUI

struct TimerView: View {
    let totalMinutes: Int
    let onComplete: () -> Void

    @State private var timeRemaining: Int
    @State private var isRunning = false
    @State private var timer: Timer?

    init(totalMinutes: Int, onComplete: @escaping () -> Void) {
        self.totalMinutes = totalMinutes
        self.onComplete = onComplete
        self._timeRemaining = State(initialValue: totalMinutes * 60)
    }

    private var progress: Double {
        let total = Double(totalMinutes * 60)
        let remaining = Double(timeRemaining)
        return 1.0 - (remaining / total)
    }

    var body: some View {
        VStack(spacing: 20) {
            // Timer ring
            ZStack {
                ProgressRingView(
                    progress: progress,
                    lineWidth: 10,
                    size: 140,
                    gradientColors: [.accentOrange, .red]
                )

                VStack(spacing: 2) {
                    Text(timeString)
                        .font(.system(size: 36, weight: .bold, design: .monospaced))

                    Text(isRunning ? "Focus..." : "Tap to start")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

            // Controls
            HStack(spacing: 20) {
                Button {
                    resetTimer()
                } label: {
                    Image(systemName: "arrow.counterclockwise")
                        .font(.title3)
                        .frame(width: 50, height: 50)
                        .background(Color.gray.opacity(0.15))
                        .clipShape(Circle())
                }

                Button {
                    toggleTimer()
                } label: {
                    Image(systemName: isRunning ? "pause.fill" : "play.fill")
                        .font(.title2)
                        .foregroundStyle(.white)
                        .frame(width: 60, height: 60)
                        .background(Color.accentOrange)
                        .clipShape(Circle())
                }
            }
        }
    }

    private var timeString: String {
        let minutes = timeRemaining / 60
        let seconds = timeRemaining % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    private func toggleTimer() {
        if isRunning {
            pauseTimer()
        } else {
            startTimer()
        }
    }

    private func startTimer() {
        isRunning = true
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            if timeRemaining > 0 {
                timeRemaining -= 1
            } else {
                pauseTimer()
                onComplete()
            }
        }
    }

    private func pauseTimer() {
        isRunning = false
        timer?.invalidate()
        timer = nil
    }

    private func resetTimer() {
        pauseTimer()
        withAnimation(.smooth) {
            timeRemaining = totalMinutes * 60
        }
    }
}

#Preview {
    TimerView(totalMinutes: 5) {
        print("Timer complete!")
    }
}
