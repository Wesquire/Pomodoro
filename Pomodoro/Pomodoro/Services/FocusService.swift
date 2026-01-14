import Foundation
import Intents

@MainActor
final class FocusService: ObservableObject {
    @Published var isFocusEnabled: Bool = false
    @Published var authorizationStatus: INFocusStatusAuthorizationStatus = .notDetermined

    init() {
        checkAuthorization()
    }

    func checkAuthorization() {
        let status = INFocusStatusCenter.default.authorizationStatus
        authorizationStatus = status
    }

    func requestAuthorization() async {
        let status = await withCheckedContinuation { continuation in
            INFocusStatusCenter.default.requestAuthorization { status in
                continuation.resume(returning: status)
            }
        }
        authorizationStatus = status
    }

    func enableFocus() {
        guard authorizationStatus == .authorized else {
            Task {
                await requestAuthorization()
                if authorizationStatus == .authorized {
                    activateFocusMode()
                }
            }
            return
        }
        activateFocusMode()
    }

    func disableFocus() {
        deactivateFocusMode()
    }

    private func activateFocusMode() {
        // Note: iOS doesn't provide a direct API to enable DND programmatically.
        // INFocusStatusCenter only allows reading focus status, not setting it.
        // The app can integrate with Shortcuts to trigger a Focus mode,
        // or use Local Notifications with interruption levels.
        // For now, we'll use the focus status to inform the user.
        // A full implementation would require:
        // 1. User creates a Shortcut that enables a Focus mode
        // 2. App triggers that shortcut via URL scheme
        // Or using the newer Focus Filter API with app intents.

        isFocusEnabled = true

        // Request the user to enable Focus via system settings on first run
        if !UserDefaults.standard.bool(forKey: "focusInstructionsShown") {
            UserDefaults.standard.set(true, forKey: "focusInstructionsShown")
        }
    }

    private func deactivateFocusMode() {
        isFocusEnabled = false
    }
}
