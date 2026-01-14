import SwiftUI

struct HistoryView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var dataController = DataController.shared
    @State private var sessions: [PomodoroSession] = []
    @State private var selectedSession: PomodoroSession?

    var body: some View {
        ZStack {
            BrutalistStyle.primaryBackground
                .ignoresSafeArea()

            VStack(spacing: 0) {
                headerSection

                if sessions.isEmpty {
                    emptyState
                } else {
                    sessionList
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            loadSessions()
        }
        .navigationDestination(item: $selectedSession) { session in
            SessionDetailView(session: session)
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

            Text("HISTORY")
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

    private var emptyState: some View {
        VStack(spacing: BrutalistStyle.spacing) {
            Spacer()

            Image(systemName: "clock")
                .font(.system(size: 64))
                .foregroundColor(BrutalistStyle.primaryText.opacity(0.3))

            Text("NO SESSIONS YET")
                .font(.system(.title3, design: .monospaced).bold())
                .foregroundColor(BrutalistStyle.primaryText)

            Text("Complete a pomodoro to see your history here.")
                .font(.system(.body, design: .monospaced))
                .foregroundColor(BrutalistStyle.primaryText.opacity(0.6))
                .multilineTextAlignment(.center)

            Spacer()
        }
        .padding(BrutalistStyle.largeSpacing)
    }

    private var sessionList: some View {
        ScrollView {
            LazyVStack(spacing: 0) {
                ForEach(sessions, id: \.id) { session in
                    SessionRowView(session: session)
                        .onTapGesture {
                            selectedSession = session
                        }
                }
            }
            .padding(.vertical, BrutalistStyle.spacing)
        }
    }

    private func loadSessions() {
        sessions = dataController.getAllSessions()
    }
}

struct SessionRowView: View {
    let session: PomodoroSession
    @StateObject private var dataController = DataController.shared

    private var pomodoroCount: Int {
        dataController.getCompletedPomodorosCount(in: session)
    }

    private var dateString: String {
        guard let date = session.date else { return "Unknown" }
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }

    var body: some View {
        HStack(spacing: BrutalistStyle.spacing) {
            VStack(alignment: .leading, spacing: 8) {
                if let topic = session.focusTopic, !topic.isEmpty {
                    Text(topic.uppercased())
                        .font(.system(.headline, design: .monospaced).bold())
                        .foregroundColor(BrutalistStyle.primaryText)
                        .lineLimit(1)
                }

                Text(dateString)
                    .font(.system(.caption, design: .monospaced))
                    .foregroundColor(BrutalistStyle.primaryText.opacity(0.6))
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                HStack(spacing: 4) {
                    Text("\(pomodoroCount)")
                        .font(.system(.title2, design: .monospaced).bold())
                        .foregroundColor(BrutalistStyle.primaryText)

                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(BrutalistStyle.primaryText)
                }

                if session.isActive {
                    Text("ACTIVE")
                        .font(.system(.caption2, design: .monospaced).bold())
                        .foregroundColor(BrutalistStyle.secondaryText)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(BrutalistStyle.secondaryBackground)
                }
            }

            Image(systemName: "chevron.right")
                .foregroundColor(BrutalistStyle.primaryText.opacity(0.4))
        }
        .padding(BrutalistStyle.spacing)
        .background(BrutalistStyle.primaryBackground)
        .overlay(
            Rectangle()
                .stroke(BrutalistStyle.primaryText, lineWidth: BrutalistStyle.borderWidth)
        )
        .padding(.horizontal, BrutalistStyle.spacing)
        .padding(.vertical, 4)
    }
}

#Preview {
    NavigationStack {
        HistoryView()
    }
}
