import SwiftUI
import Combine

@MainActor
final class TimerService: ObservableObject {
    @Published var remainingSeconds: Int = 0
    @Published var isRunning: Bool = false
    @Published var isCompleted: Bool = false

    private var timer: Timer?
    private var totalSeconds: Int = 0

    var progress: Double {
        guard totalSeconds > 0 else { return 0 }
        return Double(totalSeconds - remainingSeconds) / Double(totalSeconds)
    }

    var timeString: String {
        let minutes = remainingSeconds / 60
        let seconds = remainingSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    func start(duration: Int) {
        totalSeconds = duration
        remainingSeconds = duration
        isRunning = true
        isCompleted = false

        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            Task { @MainActor in
                self?.tick()
            }
        }
    }

    func stop() {
        timer?.invalidate()
        timer = nil
        isRunning = false
    }

    func reset() {
        stop()
        remainingSeconds = 0
        totalSeconds = 0
        isCompleted = false
    }

    private func tick() {
        guard remainingSeconds > 0 else {
            complete()
            return
        }
        remainingSeconds -= 1

        if remainingSeconds == 0 {
            complete()
        }
    }

    private func complete() {
        stop()
        isCompleted = true
    }
}
