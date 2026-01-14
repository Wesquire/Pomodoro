import SwiftUI
import Combine
import CoreData

enum AppScreen {
    case home
    case timer
    case logEntry
    case breakTimer
}

@MainActor
final class AppState: ObservableObject {
    @Published var currentScreen: AppScreen = .home
    @Published var completedPomodoros: Int = 0
    @Published var currentFocusTopic: String = ""
    @Published var isTimerRunning: Bool = false
    @Published var isLongBreak: Bool = false

    private let dataController = DataController.shared

    var currentSession: PomodoroSession?
    var currentPomodoro: PomodoroRecord?
    var pomodoroStartTime: Date?

    let defaultPomodoroDuration: Int = 25 * 60
    let defaultShortBreakDuration: Int = 5 * 60
    let defaultLongBreakDuration: Int = 20 * 60
    let pomodorosPerCycle: Int = 4

    var currentPomodoroDuration: Int {
        UserDefaults.standard.integer(forKey: "pomodoroDuration").nonZeroOr(defaultPomodoroDuration)
    }

    var currentShortBreakDuration: Int {
        UserDefaults.standard.integer(forKey: "shortBreakDuration").nonZeroOr(defaultShortBreakDuration)
    }

    var currentLongBreakDuration: Int {
        UserDefaults.standard.integer(forKey: "longBreakDuration").nonZeroOr(defaultLongBreakDuration)
    }

    var isLongBreakDue: Bool {
        completedPomodoros > 0 && completedPomodoros % pomodorosPerCycle == 0
    }

    init() {
        restoreActiveSession()
    }

    private func restoreActiveSession() {
        if let session = dataController.getActiveSession() {
            currentSession = session
            currentFocusTopic = session.focusTopic ?? ""
            completedPomodoros = dataController.getCompletedPomodorosCount(in: session)
        }
    }

    func startPomodoro(focusTopic: String) {
        currentFocusTopic = focusTopic
        pomodoroStartTime = Date()

        if currentSession == nil {
            currentSession = dataController.createSession(focusTopic: focusTopic)
        }

        if let session = currentSession {
            currentPomodoro = dataController.createPomodoro(in: session, startTime: pomodoroStartTime ?? Date())
        }

        currentScreen = .timer
        isTimerRunning = true
    }

    func completePomodoro() {
        completedPomodoros += 1
        isTimerRunning = false
        isLongBreak = isLongBreakDue
        currentScreen = .logEntry
    }

    func saveNote(note: String) {
        if let pomodoro = currentPomodoro {
            dataController.completePomodoro(pomodoro, note: note)
        }
        currentPomodoro = nil
        startBreak()
    }

    func voidPomodoro() {
        isTimerRunning = false
        if let pomodoro = currentPomodoro {
            dataController.voidPomodoro(pomodoro)
        }
        currentPomodoro = nil
        currentScreen = .home
    }

    func startBreak() {
        currentScreen = .breakTimer
    }

    func handleBreakComplete(continueSession: Bool) {
        if continueSession {
            currentScreen = .home
        } else {
            endSession()
        }
    }

    func endSession() {
        if let session = currentSession {
            dataController.closeSession(session)
        }
        currentSession = nil
        completedPomodoros = 0
        currentFocusTopic = ""
        isLongBreak = false
        currentScreen = .home
    }

    func resetCycle() {
        completedPomodoros = 0
        currentFocusTopic = ""
        isLongBreak = false
    }
}

extension Int {
    func nonZeroOr(_ defaultValue: Int) -> Int {
        self == 0 ? defaultValue : self
    }
}
