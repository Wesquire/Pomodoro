import SwiftUI

struct TimerView: View {
    @EnvironmentObject var appState: AppState
    @StateObject private var timerService = TimerService()
    @StateObject private var focusService = FocusService()
    @StateObject private var alertService = AlertService()

    @State private var showVoidConfirmation: Bool = false

    var body: some View {
        ZStack {
            BrutalistStyle.secondaryBackground
                .ignoresSafeArea()

            VStack(spacing: 0) {
                if !appState.currentFocusTopic.isEmpty {
                    focusTopicHeader
                }

                Spacer()

                timerDisplay

                Spacer()

                voidButton
            }
            .padding(BrutalistStyle.spacing)
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            startTimer()
        }
        .onDisappear {
            cleanup()
        }
        .onChange(of: timerService.isCompleted) { _, completed in
            if completed {
                handleTimerComplete()
            }
        }
        .alert("VOID POMODORO?", isPresented: $showVoidConfirmation) {
            Button("CANCEL", role: .cancel) { }
            Button("VOID", role: .destructive) {
                voidPomodoro()
            }
        } message: {
            Text("This pomodoro will not be counted.")
        }
    }

    private var focusTopicHeader: some View {
        VStack(spacing: 8) {
            Text("FOCUSING ON")
                .font(.system(.caption, design: .monospaced))
                .foregroundColor(BrutalistStyle.secondaryText.opacity(0.7))

            Text(appState.currentFocusTopic.uppercased())
                .font(.system(.headline, design: .monospaced).bold())
                .foregroundColor(BrutalistStyle.secondaryText)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .padding(BrutalistStyle.spacing)
    }

    private var timerDisplay: some View {
        VStack(spacing: BrutalistStyle.largeSpacing) {
            Text(timerService.timeString)
                .font(.system(size: 96, weight: .bold, design: .monospaced))
                .foregroundColor(BrutalistStyle.secondaryText)
                .monospacedDigit()

            progressBar
        }
    }

    private var progressBar: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                Rectangle()
                    .fill(BrutalistStyle.secondaryText.opacity(0.3))
                    .frame(height: 8)

                Rectangle()
                    .fill(BrutalistStyle.secondaryText)
                    .frame(width: geometry.size.width * timerService.progress, height: 8)
            }
        }
        .frame(height: 8)
        .padding(.horizontal, BrutalistStyle.largeSpacing)
    }

    private var voidButton: some View {
        Button(action: {
            showVoidConfirmation = true
        }) {
            HStack {
                Image(systemName: "xmark")
                Text("VOID POMODORO")
            }
        }
        .buttonStyle(BrutalistButtonStyle(inverted: true))
        .padding(.horizontal, BrutalistStyle.largeSpacing)
        .padding(.bottom, BrutalistStyle.largeSpacing)
    }

    private func startTimer() {
        UIApplication.shared.isIdleTimerDisabled = true
        timerService.start(duration: appState.currentPomodoroDuration)
        focusService.enableFocus()
    }

    private func cleanup() {
        UIApplication.shared.isIdleTimerDisabled = false
        timerService.stop()
        focusService.disableFocus()
    }

    private func handleTimerComplete() {
        alertService.playCompletionAlert()
        focusService.disableFocus()
        UIApplication.shared.isIdleTimerDisabled = false
        appState.completePomodoro()
    }

    private func voidPomodoro() {
        cleanup()
        appState.voidPomodoro()
    }
}

#Preview {
    TimerView()
        .environmentObject(AppState())
}
