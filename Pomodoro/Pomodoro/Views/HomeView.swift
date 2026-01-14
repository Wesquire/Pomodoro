import SwiftUI

struct HomeView: View {
    @EnvironmentObject var appState: AppState
    @State private var focusTopic: String = ""
    @State private var showFocusInput: Bool = false
    @State private var showHistory: Bool = false
    @State private var showSettings: Bool = false

    var body: some View {
        NavigationStack {
            ZStack {
                BrutalistStyle.primaryBackground
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    headerSection

                    Spacer()

                    streakSection

                    Spacer()

                    if showFocusInput {
                        focusInputSection
                    } else {
                        startButtonSection
                    }

                    Spacer()

                    footerSection
                }
                .padding(BrutalistStyle.spacing)
            }
            .navigationDestination(isPresented: Binding(
                get: { appState.currentScreen == .timer },
                set: { if !$0 { appState.currentScreen = .home } }
            )) {
                TimerView()
                    .environmentObject(appState)
            }
            .navigationDestination(isPresented: Binding(
                get: { appState.currentScreen == .logEntry },
                set: { if !$0 { appState.currentScreen = .home } }
            )) {
                LogEntryView { note in
                    appState.saveNote(note: note)
                }
                .environmentObject(appState)
            }
            .navigationDestination(isPresented: Binding(
                get: { appState.currentScreen == .breakTimer },
                set: { if !$0 { appState.currentScreen = .home } }
            )) {
                BreakView(isLongBreak: appState.isLongBreak) { continueSession in
                    appState.handleBreakComplete(continueSession: continueSession)
                    if continueSession {
                        showFocusInput = false
                        focusTopic = ""
                    }
                }
                .environmentObject(appState)
            }
            .navigationDestination(isPresented: $showHistory) {
                HistoryView()
            }
            .navigationDestination(isPresented: $showSettings) {
                SettingsView()
            }
            .onAppear {
                if appState.currentSession != nil && !appState.currentFocusTopic.isEmpty {
                    focusTopic = appState.currentFocusTopic
                }
            }
        }
    }

    private var headerSection: some View {
        HStack {
            Text("POMODORO")
                .font(.system(.title2, design: .monospaced).bold())
                .foregroundColor(BrutalistStyle.primaryText)

            Spacer()

            Button(action: {
                showSettings = true
            }) {
                Image(systemName: "gearshape")
                    .font(.title2)
                    .foregroundColor(BrutalistStyle.primaryText)
                    .frame(width: BrutalistStyle.minTouchTarget, height: BrutalistStyle.minTouchTarget)
            }
        }
        .padding(.bottom, BrutalistStyle.spacing)
    }

    private var streakSection: some View {
        VStack(spacing: BrutalistStyle.spacing) {
            Text("CURRENT STREAK")
                .font(.system(.caption, design: .monospaced))
                .foregroundColor(BrutalistStyle.primaryText)

            HStack(spacing: 12) {
                ForEach(0..<appState.pomodorosPerCycle, id: \.self) { index in
                    Rectangle()
                        .fill(index < appState.completedPomodoros
                              ? BrutalistStyle.secondaryBackground
                              : BrutalistStyle.primaryBackground)
                        .frame(width: 40, height: 40)
                        .overlay(
                            Rectangle()
                                .stroke(BrutalistStyle.primaryText, lineWidth: BrutalistStyle.borderWidth)
                        )
                }
            }

            Text("\(appState.completedPomodoros)/\(appState.pomodorosPerCycle)")
                .font(.system(.title3, design: .monospaced).bold())
                .foregroundColor(BrutalistStyle.primaryText)

            if appState.currentSession != nil {
                Text("SESSION ACTIVE")
                    .font(.system(.caption, design: .monospaced))
                    .foregroundColor(BrutalistStyle.primaryText.opacity(0.6))
            }
        }
        .padding(BrutalistStyle.largeSpacing)
        .brutalistCard()
    }

    private var startButtonSection: some View {
        VStack(spacing: BrutalistStyle.spacing) {
            if appState.currentSession != nil {
                Button(action: {
                    appState.startPomodoro(focusTopic: appState.currentFocusTopic)
                }) {
                    Text("CONTINUE SESSION")
                }
                .buttonStyle(BrutalistButtonStyle(isLarge: true))

                Button(action: {
                    appState.endSession()
                }) {
                    Text("END SESSION")
                }
                .buttonStyle(BrutalistSecondaryButtonStyle())
            } else {
                Button(action: {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        showFocusInput = true
                    }
                }) {
                    Text("START POMODORO")
                }
                .buttonStyle(BrutalistButtonStyle(isLarge: true))
            }
        }
    }

    private var focusInputSection: some View {
        VStack(spacing: BrutalistStyle.spacing) {
            Text("WHAT ARE YOU FOCUSING ON?")
                .font(.system(.caption, design: .monospaced))
                .foregroundColor(BrutalistStyle.primaryText)

            TextField("Optional: Enter focus topic", text: $focusTopic)
                .brutalistTextField()
                .autocorrectionDisabled()

            HStack(spacing: BrutalistStyle.spacing) {
                Button(action: {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        showFocusInput = false
                        focusTopic = ""
                    }
                }) {
                    Text("CANCEL")
                }
                .buttonStyle(BrutalistSecondaryButtonStyle())

                Button(action: {
                    appState.startPomodoro(focusTopic: focusTopic)
                    showFocusInput = false
                }) {
                    Text("BEGIN")
                }
                .buttonStyle(BrutalistButtonStyle())
            }
        }
        .padding(BrutalistStyle.spacing)
        .brutalistCard()
    }

    private var footerSection: some View {
        Button(action: {
            showHistory = true
        }) {
            HStack {
                Image(systemName: "clock.arrow.circlepath")
                Text("HISTORY")
            }
            .font(.system(.body, design: .monospaced))
            .foregroundColor(BrutalistStyle.primaryText)
            .frame(height: BrutalistStyle.minTouchTarget)
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(AppState())
}
