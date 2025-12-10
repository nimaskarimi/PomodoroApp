import SwiftUI
import SwiftData

struct AchievementsView: View {
    @Query var sessions: [SessionModel]  // Track session counts for achievements

    var body: some View {
        ZStack {
            LinearGradient(colors: [.red.opacity(0.8), .orange.opacity(0.7)], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()

            VStack(spacing: 25) {
                Text("Achievements")
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .padding(.top, 40)

                ScrollView {
                    VStack(spacing: 15) {
                        achievementCard(title: "First Pomodoro", description: "Complete 1 session", unlocked: sessions.count >= 1)
                        achievementCard(title: "Getting Serious", description: "Complete 5 sessions", unlocked: sessions.count >= 5)
                        achievementCard(title: "Pomodoro Master", description: "Complete 10 sessions", unlocked: sessions.count >= 10)
                        achievementCard(title: "Consistency", description: "Complete 20 sessions", unlocked: sessions.count >= 20)
                    }
                    .padding(.horizontal)
                }

                Spacer()
            }
        }
    }

    // Card view for each achievement
    func achievementCard(title: String, description: String, unlocked: Bool) -> some View {
        HStack(spacing: 15) {
            Image(systemName: unlocked ? "star.fill" : "star")
                .font(.largeTitle)
                .foregroundColor(unlocked ? .yellow : .white.opacity(0.5))

            VStack(alignment: .leading, spacing: 5) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(.white)
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.8))
            }

            Spacer()
        }
        .padding()
        .background(Color.white.opacity(0.15))
        .cornerRadius(20)
        .shadow(radius: 6)
    }
}
