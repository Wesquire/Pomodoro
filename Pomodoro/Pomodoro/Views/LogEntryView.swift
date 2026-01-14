import SwiftUI

struct LogEntryView: View {
    @EnvironmentObject var appState: AppState
    @State private var accomplishment: String = ""
    @FocusState private var isTextFieldFocused: Bool

    var onComplete: (String) -> Void

    var body: some View {
        ZStack {
            BrutalistStyle.primaryBackground
                .ignoresSafeArea()

            VStack(spacing: 0) {
                headerSection

                Spacer()

                completionMessage

                Spacer()

                inputSection

                Spacer()

                doneButton
            }
            .padding(BrutalistStyle.spacing)
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            isTextFieldFocused = true
        }
    }

    private var headerSection: some View {
        VStack(spacing: 8) {
            Text("POMODORO COMPLETE")
                .font(.system(.title2, design: .monospaced).bold())
                .foregroundColor(BrutalistStyle.primaryText)

            Text("\(appState.completedPomodoros)/\(appState.pomodorosPerCycle)")
                .font(.system(.title3, design: .monospaced))
                .foregroundColor(BrutalistStyle.primaryText)
        }
        .padding(.top, BrutalistStyle.largeSpacing)
    }

    private var completionMessage: some View {
        VStack(spacing: BrutalistStyle.spacing) {
            Image(systemName: "checkmark")
                .font(.system(size: 48, weight: .bold))
                .foregroundColor(BrutalistStyle.primaryText)

            if !appState.currentFocusTopic.isEmpty {
                Text(appState.currentFocusTopic.uppercased())
                    .font(.system(.headline, design: .monospaced))
                    .foregroundColor(BrutalistStyle.primaryText)
                    .multilineTextAlignment(.center)
            }
        }
        .padding(BrutalistStyle.largeSpacing)
        .brutalistCard()
    }

    private var inputSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("WHAT DID YOU ACCOMPLISH?")
                .font(.system(.caption, design: .monospaced))
                .foregroundColor(BrutalistStyle.primaryText)

            TextField("Enter your accomplishment", text: $accomplishment, axis: .vertical)
                .lineLimit(3...6)
                .brutalistTextField()
                .focused($isTextFieldFocused)
                .autocorrectionDisabled()
        }
    }

    private var doneButton: some View {
        Button(action: {
            onComplete(accomplishment)
        }) {
            HStack {
                Text("DONE")
                Image(systemName: "arrow.right")
            }
        }
        .buttonStyle(BrutalistButtonStyle(isLarge: true))
        .padding(.bottom, BrutalistStyle.largeSpacing)
    }
}

#Preview {
    LogEntryView { note in
        print("Note: \(note)")
    }
    .environmentObject(AppState())
}
