# Pomodoro App - Master Todo List

## Project Overview
- **Platform:** iOS 17+ (iPhone 15+)
- **Architecture:** SwiftUI + Core Data
- **Design:** Brutalist (no rounded corners, thick borders, monospace fonts, high contrast)

---

## Phase 1: Core Timer
Status: COMPLETE

- [x] 1.1 Project Setup
  - [x] Create new Xcode project (SwiftUI, iOS 17+)
  - [x] Configure project settings and bundle identifier
  - [x] Set up folder structure (Views, Models, Services, Utilities)
  - [x] Add SF Mono font configuration (using system monospaced)

- [x] 1.2 Home Screen
  - [x] Create HomeView with large "Start Pomodoro" button
  - [x] Display current streak (X/4 pomodoros)
  - [x] Add History button (bottom corner)
  - [x] Add Settings button (top corner)
  - [x] Apply brutalist styling (thick borders, no rounded corners)

- [x] 1.3 Timer Screen
  - [x] Create TimerView with large countdown display
  - [x] Implement countdown timer logic (25 min default)
  - [x] Add optional "Focus Topic" input at start
  - [x] Display focus topic during timer
  - [x] Add "Void Pomodoro" button (manual interrupt)
  - [x] Keep screen awake during timer

- [x] 1.4 Do Not Disturb Integration
  - [x] Request Focus Mode authorization
  - [x] Activate DND when pomodoro starts
  - [x] Deactivate DND when pomodoro ends or is voided
  - [x] Handle authorization denied gracefully

- [x] 1.5 Sound & Vibration Alerts
  - [x] Add completion sound (system fallback + custom support)
  - [x] Trigger haptic vibration on completion
  - [x] Ensure alerts work when app is in background

---

## Phase 2: Logging & Breaks
Status: COMPLETE

- [x] 2.1 Core Data Setup
  - [x] Create Core Data model
  - [x] Define Session entity (id, date, focusTopic)
  - [x] Define Pomodoro entity (id, startTime, endTime, note, wasCompleted, sessionId)
  - [x] Create DataController with versioned migration support
  - [x] Add persistence container configuration

- [x] 2.2 Post-Pomodoro Log Entry
  - [x] Create LogEntryView
  - [x] Add text field for "What did you accomplish?"
  - [x] Add "Done" button to save and start break
  - [x] Save pomodoro record to Core Data
  - [x] Apply brutalist styling

- [x] 2.3 Break Timer
  - [x] Create BreakView (reuse timer components)
  - [x] Implement short break countdown (5 min default)
  - [x] Implement long break countdown (20 min default)
  - [x] Add "Skip Break" button
  - [x] Show break completion alert

- [x] 2.4 Pomodoro Cycle Logic
  - [x] Track completed pomodoros in current cycle (0-4)
  - [x] Trigger long break prompt after 4th pomodoro
  - [x] Show "Ready for another?" prompt after break
  - [x] Reset cycle after long break or user declines
  - [x] Persist cycle state if app closes

- [x] 2.5 Session Management
  - [x] Create new session when starting first pomodoro
  - [x] Associate pomodoros with current session
  - [x] Close session when user declines to continue

---

## Phase 3: History & Export
Status: COMPLETE

- [x] 3.1 History List View
  - [x] Create HistoryView with list of past sessions
  - [x] Display date, focus topic, pomodoro count per session
  - [x] Sort by most recent first
  - [x] Apply brutalist styling (thick borders, no rounded corners)

- [x] 3.2 Session Detail View
  - [x] Create SessionDetailView
  - [x] Show session date and focus topic
  - [x] List all pomodoros with their notes
  - [x] Show completion status for each pomodoro
  - [x] Add export button

- [x] 3.3 Email Export
  - [x] Format session data as readable text
  - [x] Include session name, date, all pomodoro notes
  - [x] Integrate with iOS Mail composer
  - [x] Handle mail not configured gracefully

---

## Phase 4: Settings & Polish
Status: COMPLETE

- [x] 4.1 Settings Screen
  - [x] Create SettingsView
  - [x] Add pomodoro length picker (default 25)
  - [x] Add short break length picker (default 5)
  - [x] Add long break length picker (default 20)
  - [x] Persist settings in UserDefaults
  - [x] Apply brutalist styling

- [x] 4.2 Settings Integration
  - [x] Read timer durations from settings
  - [x] Apply settings to all timer screens
  - [x] Ensure defaults work on first launch

- [x] 4.3 Core Data Migration
  - [x] Set up versioned data model
  - [x] Configure lightweight migration
  - [x] Test migration with sample data

- [x] 4.4 Edge Cases & Error Handling
  - [x] Handle app going to background during timer
  - [x] Handle phone restart during session
  - [x] Graceful error messages (no force unwraps)
  - [x] Test boundary conditions

- [x] 4.5 Final Testing & Polish
  - [x] Run all unit tests
  - [x] Complete manual test checklist
  - [x] Verify accessibility (44pt touch targets)
  - [x] Final UI review against brutalist rules
  - [x] Clean up any dead code

---

## Notes
- Ask user for approval before starting each phase
- Update progress_log.md after completing each phase
- Review the_rules.md before each phase
