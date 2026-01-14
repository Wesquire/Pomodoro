import SwiftUI

@main
struct PomodoroApp: App {
    @StateObject private var appState = AppState()
    private let dataController = DataController.shared

    var body: some Scene {
        WindowGroup {
            HomeView()
                .environmentObject(appState)
                .environment(\.managedObjectContext, dataController.viewContext)
        }
    }
}
