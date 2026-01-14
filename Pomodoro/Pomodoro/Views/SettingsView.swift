import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss

    @State private var pomodoroDuration: Int
    @State private var shortBreakDuration: Int
    @State private var longBreakDuration: Int

    private let pomodoroOptions = [15, 20, 25, 30, 45, 60]
    private let shortBreakOptions = [3, 5, 10, 15]
    private let longBreakOptions = [15, 20, 25, 30]

    init() {
        let defaults = UserDefaults.standard
        let savedPomodoro = defaults.integer(forKey: "pomodoroDuration")
        let savedShortBreak = defaults.integer(forKey: "shortBreakDuration")
        let savedLongBreak = defaults.integer(forKey: "longBreakDuration")

        _pomodoroDuration = State(initialValue: savedPomodoro == 0 ? 25 : savedPomodoro / 60)
        _shortBreakDuration = State(initialValue: savedShortBreak == 0 ? 5 : savedShortBreak / 60)
        _longBreakDuration = State(initialValue: savedLongBreak == 0 ? 20 : savedLongBreak / 60)
    }

    var body: some View {
        ZStack {
            BrutalistStyle.primaryBackground
                .ignoresSafeArea()

            VStack(spacing: 0) {
                headerSection

                ScrollView {
                    VStack(spacing: BrutalistStyle.largeSpacing) {
                        timerSettingsSection
                        aboutSection
                    }
                    .padding(BrutalistStyle.spacing)
                }

                Spacer()

                saveButton
                    .padding(BrutalistStyle.spacing)
            }
        }
        .navigationBarBackButtonHidden(true)
    }

    private var headerSection: some View {
        HStack {
            Button(action: {
                dismiss()
            }) {
                Image(systemName: "xmark")
                    .font(.title2)
                    .foregroundColor(BrutalistStyle.primaryText)
                    .frame(width: BrutalistStyle.minTouchTarget, height: BrutalistStyle.minTouchTarget)
            }

            Spacer()

            Text("SETTINGS")
                .font(.system(.title2, design: .monospaced).bold())
                .foregroundColor(BrutalistStyle.primaryText)

            Spacer()

            Color.clear
                .frame(width: BrutalistStyle.minTouchTarget, height: BrutalistStyle.minTouchTarget)
        }
        .padding(.horizontal, BrutalistStyle.spacing)
        .padding(.vertical, BrutalistStyle.spacing)
    }

    private var timerSettingsSection: some View {
        VStack(spacing: BrutalistStyle.spacing) {
            Text("TIMER DURATIONS")
                .font(.system(.caption, design: .monospaced))
                .foregroundColor(BrutalistStyle.primaryText)
                .frame(maxWidth: .infinity, alignment: .leading)

            durationPicker(
                title: "POMODORO",
                selection: $pomodoroDuration,
                options: pomodoroOptions,
                unit: "MIN"
            )

            durationPicker(
                title: "SHORT BREAK",
                selection: $shortBreakDuration,
                options: shortBreakOptions,
                unit: "MIN"
            )

            durationPicker(
                title: "LONG BREAK",
                selection: $longBreakDuration,
                options: longBreakOptions,
                unit: "MIN"
            )
        }
        .padding(BrutalistStyle.spacing)
        .brutalistCard()
    }

    private func durationPicker(
        title: String,
        selection: Binding<Int>,
        options: [Int],
        unit: String
    ) -> some View {
        VStack(spacing: 8) {
            Text(title)
                .font(.system(.body, design: .monospaced).bold())
                .foregroundColor(BrutalistStyle.primaryText)
                .frame(maxWidth: .infinity, alignment: .leading)

            HStack(spacing: 8) {
                ForEach(options, id: \.self) { option in
                    Button(action: {
                        selection.wrappedValue = option
                    }) {
                        Text("\(option)")
                            .font(.system(.body, design: .monospaced).bold())
                            .foregroundColor(
                                selection.wrappedValue == option
                                    ? BrutalistStyle.secondaryText
                                    : BrutalistStyle.primaryText
                            )
                            .frame(minWidth: BrutalistStyle.minTouchTarget, minHeight: BrutalistStyle.minTouchTarget)
                            .background(
                                selection.wrappedValue == option
                                    ? BrutalistStyle.secondaryBackground
                                    : BrutalistStyle.primaryBackground
                            )
                            .overlay(
                                Rectangle()
                                    .stroke(BrutalistStyle.primaryText, lineWidth: BrutalistStyle.borderWidth)
                            )
                    }
                }

                Spacer()

                Text(unit)
                    .font(.system(.caption, design: .monospaced))
                    .foregroundColor(BrutalistStyle.primaryText.opacity(0.6))
            }
        }
    }

    private var aboutSection: some View {
        VStack(spacing: BrutalistStyle.spacing) {
            Text("ABOUT")
                .font(.system(.caption, design: .monospaced))
                .foregroundColor(BrutalistStyle.primaryText)
                .frame(maxWidth: .infinity, alignment: .leading)

            VStack(spacing: 8) {
                Text("POMODORO TECHNIQUE")
                    .font(.system(.body, design: .monospaced).bold())
                    .foregroundColor(BrutalistStyle.primaryText)
                    .frame(maxWidth: .infinity, alignment: .leading)

                Text("Work in focused intervals with breaks. Complete 4 pomodoros for a long break.")
                    .font(.system(.caption, design: .monospaced))
                    .foregroundColor(BrutalistStyle.primaryText.opacity(0.8))
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .padding(BrutalistStyle.spacing)
        .brutalistCard()
    }

    private var saveButton: some View {
        Button(action: {
            saveSettings()
            dismiss()
        }) {
            Text("SAVE SETTINGS")
        }
        .buttonStyle(BrutalistButtonStyle(isLarge: true))
    }

    private func saveSettings() {
        UserDefaults.standard.set(pomodoroDuration * 60, forKey: "pomodoroDuration")
        UserDefaults.standard.set(shortBreakDuration * 60, forKey: "shortBreakDuration")
        UserDefaults.standard.set(longBreakDuration * 60, forKey: "longBreakDuration")
    }
}

#Preview {
    NavigationStack {
        SettingsView()
    }
}
