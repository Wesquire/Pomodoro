import SwiftUI
import MessageUI

struct SessionDetailView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var dataController = DataController.shared

    let session: PomodoroSession

    @State private var pomodoros: [PomodoroRecord] = []
    @State private var showMailComposer: Bool = false
    @State private var showMailError: Bool = false
    @State private var showDeleteConfirmation: Bool = false

    private var dateString: String {
        guard let date = session.date else { return "Unknown" }
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }

    private var completedCount: Int {
        pomodoros.filter { $0.wasCompleted }.count
    }

    var body: some View {
        ZStack {
            BrutalistStyle.primaryBackground
                .ignoresSafeArea()

            VStack(spacing: 0) {
                headerSection

                ScrollView {
                    VStack(spacing: BrutalistStyle.spacing) {
                        sessionInfoCard

                        pomodorosList

                        actionButtons
                    }
                    .padding(BrutalistStyle.spacing)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            loadPomodoros()
        }
        .sheet(isPresented: $showMailComposer) {
            MailComposerView(
                subject: emailSubject,
                body: emailBody,
                isPresented: $showMailComposer
            )
        }
        .alert("MAIL NOT AVAILABLE", isPresented: $showMailError) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Please configure a mail account in Settings to export sessions.")
        }
        .alert("DELETE SESSION?", isPresented: $showDeleteConfirmation) {
            Button("CANCEL", role: .cancel) { }
            Button("DELETE", role: .destructive) {
                deleteSession()
            }
        } message: {
            Text("This will permanently delete this session and all its pomodoros.")
        }
    }

    private var headerSection: some View {
        HStack {
            Button(action: {
                dismiss()
            }) {
                HStack(spacing: 8) {
                    Image(systemName: "chevron.left")
                    Text("BACK")
                }
                .font(.system(.body, design: .monospaced).bold())
                .foregroundColor(BrutalistStyle.primaryText)
                .frame(height: BrutalistStyle.minTouchTarget)
            }

            Spacer()

            Text("SESSION")
                .font(.system(.title2, design: .monospaced).bold())
                .foregroundColor(BrutalistStyle.primaryText)

            Spacer()

            Color.clear
                .frame(width: 80, height: BrutalistStyle.minTouchTarget)
        }
        .padding(BrutalistStyle.spacing)
        .background(BrutalistStyle.primaryBackground)
        .overlay(
            Rectangle()
                .frame(height: BrutalistStyle.borderWidth)
                .foregroundColor(BrutalistStyle.primaryText),
            alignment: .bottom
        )
    }

    private var sessionInfoCard: some View {
        VStack(spacing: BrutalistStyle.spacing) {
            if let topic = session.focusTopic, !topic.isEmpty {
                Text(topic.uppercased())
                    .font(.system(.title3, design: .monospaced).bold())
                    .foregroundColor(BrutalistStyle.primaryText)
                    .multilineTextAlignment(.center)
            }

            Text(dateString)
                .font(.system(.body, design: .monospaced))
                .foregroundColor(BrutalistStyle.primaryText.opacity(0.7))

            HStack(spacing: BrutalistStyle.largeSpacing) {
                VStack(spacing: 4) {
                    Text("\(completedCount)")
                        .font(.system(.largeTitle, design: .monospaced).bold())
                        .foregroundColor(BrutalistStyle.primaryText)
                    Text("COMPLETED")
                        .font(.system(.caption, design: .monospaced))
                        .foregroundColor(BrutalistStyle.primaryText.opacity(0.6))
                }

                Rectangle()
                    .fill(BrutalistStyle.primaryText)
                    .frame(width: BrutalistStyle.borderWidth, height: 50)

                VStack(spacing: 4) {
                    Text("\(pomodoros.count)")
                        .font(.system(.largeTitle, design: .monospaced).bold())
                        .foregroundColor(BrutalistStyle.primaryText)
                    Text("TOTAL")
                        .font(.system(.caption, design: .monospaced))
                        .foregroundColor(BrutalistStyle.primaryText.opacity(0.6))
                }
            }

            if session.isActive {
                Text("SESSION ACTIVE")
                    .font(.system(.caption, design: .monospaced).bold())
                    .foregroundColor(BrutalistStyle.secondaryText)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(BrutalistStyle.secondaryBackground)
            }
        }
        .padding(BrutalistStyle.largeSpacing)
        .brutalistCard()
    }

    private var pomodorosList: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("POMODOROS")
                .font(.system(.caption, design: .monospaced))
                .foregroundColor(BrutalistStyle.primaryText)
                .padding(.leading, 4)

            if pomodoros.isEmpty {
                Text("No pomodoros recorded.")
                    .font(.system(.body, design: .monospaced))
                    .foregroundColor(BrutalistStyle.primaryText.opacity(0.5))
                    .padding(BrutalistStyle.spacing)
                    .frame(maxWidth: .infinity)
                    .brutalistCard()
            } else {
                ForEach(Array(pomodoros.enumerated()), id: \.element.id) { index, pomodoro in
                    PomodoroRowView(index: index + 1, pomodoro: pomodoro)
                }
            }
        }
    }

    private var actionButtons: some View {
        VStack(spacing: BrutalistStyle.spacing) {
            Button(action: {
                if MFMailComposeViewController.canSendMail() {
                    showMailComposer = true
                } else {
                    showMailError = true
                }
            }) {
                HStack {
                    Image(systemName: "envelope")
                    Text("EXPORT TO EMAIL")
                }
            }
            .buttonStyle(BrutalistButtonStyle())

            Button(action: {
                showDeleteConfirmation = true
            }) {
                HStack {
                    Image(systemName: "trash")
                    Text("DELETE SESSION")
                }
            }
            .buttonStyle(BrutalistSecondaryButtonStyle())
        }
        .padding(.top, BrutalistStyle.spacing)
    }

    private var emailSubject: String {
        let topic = session.focusTopic ?? "Pomodoro Session"
        return "Pomodoro Session: \(topic)"
    }

    private var emailBody: String {
        var body = "POMODORO SESSION SUMMARY\n"
        body += "========================\n\n"

        if let topic = session.focusTopic, !topic.isEmpty {
            body += "Focus Topic: \(topic)\n"
        }

        body += "Date: \(dateString)\n"
        body += "Completed: \(completedCount) of \(pomodoros.count) pomodoros\n\n"

        body += "POMODORO NOTES\n"
        body += "--------------\n\n"

        for (index, pomodoro) in pomodoros.enumerated() {
            let status = pomodoro.wasCompleted ? "Completed" : "Voided"
            body += "Pomodoro \(index + 1) (\(status)):\n"

            if let note = pomodoro.note, !note.isEmpty {
                body += "\(note)\n"
            } else {
                body += "(No note)\n"
            }

            body += "\n"
        }

        body += "========================\n"
        body += "Generated by Pomodoro App"

        return body
    }

    private func loadPomodoros() {
        pomodoros = dataController.getPomodorosForSession(session)
    }

    private func deleteSession() {
        dataController.deleteSession(session)
        dismiss()
    }
}

struct PomodoroRowView: View {
    let index: Int
    let pomodoro: PomodoroRecord

    private var timeString: String {
        guard let startTime = pomodoro.startTime else { return "" }
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: startTime)
    }

    var body: some View {
        HStack(alignment: .top, spacing: BrutalistStyle.spacing) {
            VStack(spacing: 4) {
                Text("#\(index)")
                    .font(.system(.headline, design: .monospaced).bold())
                    .foregroundColor(BrutalistStyle.primaryText)

                Image(systemName: pomodoro.wasCompleted ? "checkmark.circle.fill" : "xmark.circle")
                    .foregroundColor(pomodoro.wasCompleted ? BrutalistStyle.primaryText : BrutalistStyle.primaryText.opacity(0.4))
            }
            .frame(width: 50)

            VStack(alignment: .leading, spacing: 8) {
                Text(timeString)
                    .font(.system(.caption, design: .monospaced))
                    .foregroundColor(BrutalistStyle.primaryText.opacity(0.6))

                if let note = pomodoro.note, !note.isEmpty {
                    Text(note)
                        .font(.system(.body, design: .monospaced))
                        .foregroundColor(BrutalistStyle.primaryText)
                } else {
                    Text("No note recorded")
                        .font(.system(.body, design: .monospaced))
                        .foregroundColor(BrutalistStyle.primaryText.opacity(0.4))
                        .italic()
                }
            }

            Spacer()
        }
        .padding(BrutalistStyle.spacing)
        .brutalistCard()
    }
}

#Preview {
    NavigationStack {
        SessionDetailView(session: PomodoroSession())
    }
}
