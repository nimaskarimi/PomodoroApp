import SwiftUI

struct PresentationCardView: View {
    var body: some View {
        ZStack {
            LinearGradient(colors: [.red.opacity(0.8), .orange.opacity(0.7)], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()

            VStack(spacing: 25) {
                Text("Project Presentation")
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .padding(.top, 40)

                VStack(spacing: 20) {
                    Text("Pomodoro Timer App")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)

                    Text("Created by: Nima Karimi")
                        .font(.title3)
                        .foregroundColor(.white.opacity(0.9))

                    Divider()
                        .background(Color.white.opacity(0.3))
                        .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 10) {
                        Text("Design Process:")
                            .font(.headline)
                            .foregroundColor(.white)

                        Text("• Empathize: Understand target user needs")
                        Text("• Define: Outline problem & solution")
                        Text("• Ideate: Wireframes & storyboards")
                        Text("• Prototype: SwiftUI mobile app")
                        Text("• Evaluate: Feedback & heuristics")
                    }
                    .foregroundColor(.white.opacity(0.9))
                    .font(.subheadline)
                }
                .padding()
                .background(Color.white.opacity(0.15))
                .cornerRadius(25)
                .shadow(color: .black.opacity(0.25), radius: 10, y: 5)
                .padding(.horizontal)

                Spacer()
            }
            .padding()
        }
    }
}
