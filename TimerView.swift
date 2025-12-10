import SwiftUI
import SwiftData

struct TimerView: View {
    @ObservedObject var vm: TimerViewModel         // Timer logic
    @Environment(\.modelContext) private var context // SwiftData context
    @State private var animate = false             // For text breathing animation

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(colors: [.red.opacity(0.8), .orange.opacity(0.7)], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()

            VStack(spacing: 40) {
                // Title
                Text("Pomodoro")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.top, 20)

                // Circular progress ring
                ZStack {
                    Circle()
                        .stroke(Color.white.opacity(0.15), lineWidth: 20)
                        .frame(width: 250, height: 250)

                    Circle()
                        .trim(from: 0, to: progress)
                        .stroke(
                            AngularGradient(gradient: Gradient(colors: [.white, .yellow]), center: .center),
                            style: StrokeStyle(lineWidth: 20, lineCap: .round)
                        )
                        .rotationEffect(.degrees(-90))
                        .frame(width: 250, height: 250)
                        .animation(.easeInOut(duration: 0.3), value: vm.timeRemaining)

                    // Timer label with breathing animation
                    Text(vm.timeString())
                        .font(.system(size: 60, weight: .heavy, design: .rounded))
                        .foregroundColor(.white)
                        .scaleEffect(animate ? 1.05 : 1.0)
                        .animation(.easeInOut(duration: 0.8).repeatForever(), value: animate)
                }
                .onAppear {
                    animate = true
                    // Assign completion callback to save session
                    vm.onTimerComplete = {
                        let newSession = SessionModel()
                        context.insert(newSession)
                        try? context.save()
                    }
                }

                // Timer control buttons
                HStack(spacing: 30) {
                    Button(vm.isRunning ? "Pause" : "Start") {
                        vm.isRunning ? vm.stop() : vm.start()
                    }
                    .buttonStyle(.borderedProminent)

                    Button("Reset") {
                        vm.reset()
                    }
                    .buttonStyle(.bordered)
                }
            }
            .padding()
        }
    }

    // Calculate progress ratio for circular ring
    var progress: CGFloat {
        let total = 1500.0
        return CGFloat(1 - (Double(vm.timeRemaining) / total))
    }
}
