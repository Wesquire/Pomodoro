import SwiftUI

struct BreakView: View {
    @EnvironmentObject var appState: AppState
    @StateObject private var timerService = TimerService()
    @StateObject private var alertService = AlertService()

    @State private var showContinuePrompt: Bool = false

    let isLongBreak: Bool
    var onBreakComplete: (Bool) -> Void // true = continue, false = stop

    var body: some View {
        ZStack {
            BrutalistStyle.primaryBackground
                .ignoresSafeArea()

            VStack(spacing: 0) {
                headerSection

                Spacer()

                timerDisplay

                Spacer()

                skipButton
            }
            .padding(BrutalistStyle.spacing)
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            startBreak()
        }
        .onDisappear {
            timerService.stop()
        }
        .onChange(of: timerService.isCompleted) { _, completed in
            if completed {
                handleBreakComplete()
            }
        }
        .alert("READY FOR ANOTHER?", isPresented: $showContinuePrompt) {
            Button("YES") {
                onBreakComplete(true)
            }
            Button("NO", role: .cancel) {
                onBreakComplete(false)
            }
        } message: {
            Text(isLongBreak ? "You've completed 4 pomodoros. Great work!" : "Start another pomodoro?")
        }
    }

    private var headerSection: some View {
        VStack(spacing: 8) {
            Text(isLongBreak ? "LONG BREAK" : "SHORT BREAK")
                .font(.system(.title2, design: .monospaced).bold())
                .foregroundColor(BrutalistStyle.primaryText)

            Text("RELAX AND RECHARGE")
                .font(.system(.caption, design: .monospaced))
                .foregroundColor(BrutalistStyle.primaryText.opacity(0.7))
        }
        .padding(.top, BrutalistStyle.largeSpacing)
    }

    private var timerDisplay: some View {
        VStack(spacing: BrutalistStyle.largeSpacing) {
            ZStack {
                Circle()
                    .stroke(BrutalistStyle.primaryText.opacity(0.2), lineWidth: 8)

                Circle()
                    .trim(from: 0, to: timerService.progress)
                    .stroke(BrutalistStyle.primaryText, lineWidth: 8)
                    .rotationEffect(.degrees(-90))

                Text(timerService.timeString)
                    .font(.system(size: 64, weight: .bold, design: .monospaced))
                    .foregroundColor(BrutalistStyle.primaryText)
                    .monospacedDigit()
            }
            .frame(width: 250, height: 250)
            .overlay(
                Rectangle()
                    .stroke(BrutalistStyle.primaryText, lineWidth: BrutalistStyle.borderWidth)
                    .frame(width: 270, height: 270)
            )
        }
    }

    private var skipButton: some View {
        Button(action: {
            timerService.stop()
            showContinuePrompt = true
        }) {
            Text("SKIP BREAK")
        }
        .buttonStyle(BrutalistSecondaryButtonStyle())
        .padding(.horizontal, BrutalistStyle.largeSpacing)
        .padding(.bottom, BrutalistStyle.largeSpacing)
    }

    private func startBreak() {
        let duration = isLongBreak ? appState.currentLongBreakDuration : appState.currentShortBreakDuration
        timerService.start(duration: duration)
    }

    private func handleBreakComplete() {
        alertService.playCompletionAlert()
        showContinuePrompt = true
    }
}

#Preview {
    BreakView(isLongBreak: false) { continueSession in
        print("Continue: \(continueSession)")
    }
    .environmentObject(AppState())
}
