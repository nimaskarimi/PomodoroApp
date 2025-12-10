import SwiftUI
import SwiftData

@main
struct PomodoroApp: App {
    // Entry point of the app
    var body: some Scene {
        WindowGroup {
            // Launch MainView inside a model container for SwiftData
            MainView()
                .modelContainer(for: SessionModel.self)
        }
    }
}
