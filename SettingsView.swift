import SwiftUI

struct SettingsView: View {
    @ObservedObject var vm: TimerViewModel   // Receive TimerViewModel to update timer
    @State private var customMinutes: Double = 25  // Slider value

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(colors: [.red.opacity(0.8), .orange.opacity(0.7)], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()

            VStack(spacing: 30) {
                Text("Settings")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)
                    .padding(.top, 40)

                // Slider container
                VStack(spacing: 15) {
                    Text("Pomodoro Duration")
                        .font(.headline)
                        .foregroundColor(.white.opacity(0.9))

                    Text("\(Int(customMinutes)) minutes")
                        .font(.title2.bold())
                        .foregroundColor(.white)

                    Slider(value: $customMinutes, in: 10...60, step: 5)
                        .accentColor(.yellow)
                        .padding(.horizontal)
                }
                .padding()
                .background(Color.white.opacity(0.15))
                .cornerRadius(20)
                .shadow(radius: 6)

                // Apply button updates TimerViewModel
                Button(action: {
                    vm.reset(newTime: Int(customMinutes) * 60)
                }) {
                    Text("Apply")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(width: 180)
                        .background(Color.white.opacity(0.25))
                        .cornerRadius(15)
                        .shadow(radius: 5)
                }

                Spacer()
            }
            .padding()
        }
    }
}
