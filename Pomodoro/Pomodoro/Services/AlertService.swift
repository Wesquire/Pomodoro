import AVFoundation
import UIKit

@MainActor
final class AlertService: ObservableObject {
    private var audioPlayer: AVAudioPlayer?

    init() {
        configureAudioSession()
    }

    private func configureAudioSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(
                .playback,
                mode: .default,
                options: [.mixWithOthers]
            )
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Failed to configure audio session: \(error.localizedDescription)")
        }
    }

    func playCompletionAlert() {
        playSound()
        triggerHaptic()
    }

    private func playSound() {
        // Try to load custom sound first, fall back to system sound
        if let soundURL = Bundle.main.url(forResource: "completion", withExtension: "wav") {
            do {
                audioPlayer = try AVAudioPlayer(contentsOf: soundURL)
                audioPlayer?.play()
            } catch {
                playSystemSound()
            }
        } else {
            playSystemSound()
        }
    }

    private func playSystemSound() {
        // Use system notification sound as fallback
        AudioServicesPlaySystemSound(1007) // Standard notification sound
    }

    private func triggerHaptic() {
        let generator = UINotificationFeedbackGenerator()
        generator.prepare()
        generator.notificationOccurred(.success)

        // Add a second haptic after a short delay for emphasis
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            let impactGenerator = UIImpactFeedbackGenerator(style: .heavy)
            impactGenerator.prepare()
            impactGenerator.impactOccurred()
        }
    }
}
