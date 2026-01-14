import CoreData
import SwiftUI

@MainActor
final class DataController: ObservableObject {
    static let shared = DataController()

    let container: NSPersistentContainer

    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: "Pomodoro")

        if inMemory {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }

        container.persistentStoreDescriptions.first?.setOption(
            true as NSNumber,
            forKey: NSMigratePersistentStoresAutomaticallyOption
        )
        container.persistentStoreDescriptions.first?.setOption(
            true as NSNumber,
            forKey: NSInferMappingModelAutomaticallyOption
        )

        container.loadPersistentStores { _, error in
            if let error = error {
                print("Core Data failed to load: \(error.localizedDescription)")
            }
        }

        container.viewContext.automaticallyMergesChangesFromParent = true
        container.viewContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
    }

    var viewContext: NSManagedObjectContext {
        container.viewContext
    }

    func save() {
        guard viewContext.hasChanges else { return }

        do {
            try viewContext.save()
        } catch {
            print("Failed to save Core Data context: \(error.localizedDescription)")
        }
    }

    // MARK: - Session Operations

    func createSession(focusTopic: String) -> PomodoroSession {
        let session = PomodoroSession(context: viewContext)
        session.id = UUID()
        session.date = Date()
        session.focusTopic = focusTopic.isEmpty ? nil : focusTopic
        session.isActive = true
        save()
        return session
    }

    func closeSession(_ session: PomodoroSession) {
        session.isActive = false
        save()
    }

    func getActiveSession() -> PomodoroSession? {
        let request: NSFetchRequest<PomodoroSession> = PomodoroSession.fetchRequest()
        request.predicate = NSPredicate(format: "isActive == YES")
        request.fetchLimit = 1

        do {
            return try viewContext.fetch(request).first
        } catch {
            print("Failed to fetch active session: \(error.localizedDescription)")
            return nil
        }
    }

    func getAllSessions() -> [PomodoroSession] {
        let request: NSFetchRequest<PomodoroSession> = PomodoroSession.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \PomodoroSession.date, ascending: false)]

        do {
            return try viewContext.fetch(request)
        } catch {
            print("Failed to fetch sessions: \(error.localizedDescription)")
            return []
        }
    }

    // MARK: - Pomodoro Operations

    func createPomodoro(in session: PomodoroSession, startTime: Date) -> PomodoroRecord {
        let pomodoro = PomodoroRecord(context: viewContext)
        pomodoro.id = UUID()
        pomodoro.startTime = startTime
        pomodoro.wasCompleted = false
        pomodoro.session = session
        save()
        return pomodoro
    }

    func completePomodoro(_ pomodoro: PomodoroRecord, note: String) {
        pomodoro.endTime = Date()
        pomodoro.note = note.isEmpty ? nil : note
        pomodoro.wasCompleted = true
        save()
    }

    func voidPomodoro(_ pomodoro: PomodoroRecord) {
        pomodoro.endTime = Date()
        pomodoro.wasCompleted = false
        save()
    }

    func getPomodorosForSession(_ session: PomodoroSession) -> [PomodoroRecord] {
        let request: NSFetchRequest<PomodoroRecord> = PomodoroRecord.fetchRequest()
        request.predicate = NSPredicate(format: "session == %@", session)
        request.sortDescriptors = [NSSortDescriptor(keyPath: \PomodoroRecord.startTime, ascending: true)]

        do {
            return try viewContext.fetch(request)
        } catch {
            print("Failed to fetch pomodoros: \(error.localizedDescription)")
            return []
        }
    }

    func getCompletedPomodorosCount(in session: PomodoroSession) -> Int {
        let request: NSFetchRequest<PomodoroRecord> = PomodoroRecord.fetchRequest()
        request.predicate = NSPredicate(format: "session == %@ AND wasCompleted == YES", session)

        do {
            return try viewContext.count(for: request)
        } catch {
            print("Failed to count pomodoros: \(error.localizedDescription)")
            return 0
        }
    }

    // MARK: - Delete Operations

    func deleteSession(_ session: PomodoroSession) {
        viewContext.delete(session)
        save()
    }
}
