# Pomodoro App - Manual Test Checklist

## Phase 1: Core Timer

### Home Screen
- [ ] App launches to home screen
- [ ] "POMODORO" title displays at top left
- [ ] Settings gear icon displays at top right (44pt touch target)
- [ ] Streak section shows 4 empty boxes (0/4)
- [ ] "START POMODORO" button displays with brutalist styling (thick borders, no rounded corners)
- [ ] "HISTORY" button displays at bottom (44pt touch target)

### Focus Topic Input
- [ ] Tapping "START POMODORO" reveals focus topic input
- [ ] Focus topic field is optional (can leave empty)
- [ ] "CANCEL" button hides input and clears text
- [ ] "BEGIN" button starts timer with or without focus topic

### Timer Screen
- [ ] Timer screen displays with inverted colors (white on black)
- [ ] Large 96pt countdown timer displays in monospace font
- [ ] Progress bar shows elapsed time
- [ ] Focus topic displays at top when provided
- [ ] Screen stays awake during timer
- [ ] "VOID POMODORO" button displays
- [ ] Voiding shows confirmation dialog
- [ ] Confirming void returns to home screen
- [ ] Timer completes after 25 minutes (or custom duration)

### Alerts
- [ ] Sound plays on timer completion
- [ ] Haptic feedback triggers on completion
- [ ] Alerts work when app is in background

## Phase 2: Logging & Breaks

### Log Entry Screen
- [ ] "POMODORO COMPLETE" header displays
- [ ] Streak count shows (e.g., "1/4")
- [ ] Focus topic displays if provided
- [ ] Text field for accomplishment notes
- [ ] Keyboard auto-focuses on appear
- [ ] "DONE" button saves note and proceeds to break

### Break Timer
- [ ] Short break shows after pomodoros 1-3 (5 min default)
- [ ] Long break shows after pomodoro 4 (20 min default)
- [ ] Circular progress indicator displays
- [ ] "SKIP BREAK" button available
- [ ] Sound + haptic on break completion
- [ ] "Ready for another?" prompt after break

### Pomodoro Cycle
- [ ] Streak boxes fill as pomodoros complete
- [ ] After 4th pomodoro, long break is offered
- [ ] Declining to continue ends session
- [ ] Cycle resets after long break or decline

### Session Management
- [ ] "SESSION ACTIVE" indicator when session in progress
- [ ] "CONTINUE SESSION" button appears for active session
- [ ] "END SESSION" button allows manual closure
- [ ] Session state persists if app closes during session
- [ ] Reopening app restores active session

## Phase 3: History & Export

### History View
- [ ] Accessible via "HISTORY" button on home
- [ ] Lists all sessions sorted by date (newest first)
- [ ] Each row shows: focus topic, date/time, pomodoro count
- [ ] "ACTIVE" badge for currently active session
- [ ] Empty state message when no sessions exist
- [ ] Tapping row opens session detail

### Session Detail View
- [ ] Header shows focus topic and date
- [ ] Summary card shows completed/total pomodoro counts
- [ ] Scrollable list of all pomodoros in session
- [ ] Each pomodoro shows: index, time, completion status, note
- [ ] "EXPORT TO EMAIL" button available
- [ ] "DELETE SESSION" button available

### Email Export
- [ ] Tapping export opens mail composer
- [ ] Subject includes session info
- [ ] Body formatted as plain text with all notes
- [ ] Error alert if mail not configured

### Delete Session
- [ ] Confirmation dialog before delete
- [ ] Session removed from history after delete

## Phase 4: Settings & Polish

### Settings View
- [ ] Accessible via gear icon on home
- [ ] "SETTINGS" title displays
- [ ] X button dismisses settings
- [ ] "TIMER DURATIONS" section displays

### Duration Pickers
- [ ] Pomodoro picker: 15, 20, 25, 30, 45, 60 min options
- [ ] Default pomodoro: 25 min selected
- [ ] Short break picker: 3, 5, 10, 15 min options
- [ ] Default short break: 5 min selected
- [ ] Long break picker: 15, 20, 25, 30 min options
- [ ] Default long break: 20 min selected
- [ ] Selected option highlighted (inverted colors)

### Settings Persistence
- [ ] "SAVE SETTINGS" button saves to UserDefaults
- [ ] Settings persist after app restart
- [ ] Timer uses custom durations after save
- [ ] Defaults work on fresh install (no saved values)

### About Section
- [ ] Brief explanation of Pomodoro Technique displays

## General UI/UX

### Brutalist Design Compliance
- [ ] No rounded corners anywhere
- [ ] 3pt thick black borders on all cards/buttons
- [ ] Monospace font throughout
- [ ] High contrast (black/white) color scheme
- [ ] All touch targets meet 44pt minimum

### Accessibility
- [ ] All interactive elements are accessible
- [ ] Text is readable at default size

### Edge Cases
- [ ] App handles going to background during timer
- [ ] App recovers gracefully from force quit
- [ ] No crashes or force unwraps
- [ ] Error messages are user-friendly

## Test Scenarios

### Scenario 1: Complete Full Cycle
1. Start pomodoro with focus topic "Test Work"
2. Wait for completion (or adjust timer for testing)
3. Enter note "Completed task A"
4. Complete break
5. Repeat 3 more times
6. Verify long break after 4th pomodoro
7. End session
8. Verify session appears in history with 4 completed pomodoros

### Scenario 2: Void and Resume
1. Start pomodoro
2. Void partway through
3. Verify returned to home
4. Start new pomodoro
5. Verify streak unchanged from void

### Scenario 3: Custom Timer Settings
1. Open settings
2. Set pomodoro to 30 min
3. Set short break to 10 min
4. Save settings
5. Start pomodoro
6. Verify timer shows 30:00
7. Complete pomodoro
8. Verify break shows 10:00

### Scenario 4: Session Persistence
1. Start pomodoro
2. Force quit app
3. Reopen app
4. Verify "SESSION ACTIVE" displays
5. Verify "CONTINUE SESSION" button works
