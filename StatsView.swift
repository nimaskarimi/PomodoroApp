import SwiftUI
import SwiftData

struct StatsView: View {
    @Query(sort: \SessionModel.timestamp, order: .reverse) var sessions: [SessionModel]

    var body: some View {
        ZStack {
            // Gradient background
            LinearGradient(colors: [.red.opacity(0.8), .orange.opacity(0.7)], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()

            VStack(spacing: 20) {
                Text("Statistics")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)
                    .padding(.top, 40)

                // If no sessions completed
                if sessions.isEmpty {
                    Text("No completed sessions yet.")
                        .foregroundColor(.white.opacity(0.7))
                        .padding(.top, 50)
                } else {
                    // List of completed sessions
                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(sessions) { session in
                                HStack {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(.yellow)
                                        .font(.title2)
                                    Text(session.timestamp.formatted(date: .abbreviated, time: .shortened))
                                        .foregroundColor(.white)
                                    Spacer()
                                }
                                .padding()
                                .background(Color.white.opacity(0.15))
                                .cornerRadius(15)
                                .shadow(radius: 5)
                            }
                        }
                        .padding()
                    }
                }

                Spacer()
            }
            .padding()
        }
    }
}
