import SwiftUI
import SwiftData

struct HomeView: View {
    @Query var sessions: [SessionModel]
    @ObservedObject var vm = TimerViewModel()   // For starting timer from Home

    var body: some View {
        ZStack {
            LinearGradient(colors: [.red.opacity(0.8), .orange.opacity(0.7)], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()

            VStack(spacing: 30) {
                Text("Welcome Back!")
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .padding(.top, 40)

                // Show total completed sessions
                VStack(spacing: 15) {
                    Text("Total Pomodoros Completed")
                        .font(.headline)
                        .foregroundColor(.white.opacity(0.9))

                    Text("\(sessions.count)")
                        .font(.system(size: 50, weight: .heavy, design: .rounded))
                        .foregroundColor(.yellow)
                }
                .padding()
                .background(Color.white.opacity(0.15))
                .cornerRadius(25)
                .shadow(radius: 10)

                // Start Pomodoro button
                Button(action: {
                    vm.reset()
                    vm.start()
                }) {
                    Text("Start Pomodoro")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(width: 220)
                        .background(Color.white.opacity(0.25))
                        .cornerRadius(15)
                        .shadow(radius: 6)
                }

                Spacer()

                Text("Focus on progress, not perfection.")
                    .multilineTextAlignment(.center)
                    .foregroundColor(.white.opacity(0.9))
                    .padding(.horizontal, 30)

                Spacer()
            }
            .padding()
        }
    }
}
