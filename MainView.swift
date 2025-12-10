import SwiftUI

struct MainView: View {
    @StateObject var vm = TimerViewModel()  // Shared TimerViewModel for timer

    var body: some View {
        TabView {
            // Home tab
            HomeView()
                .tabItem { Label("Home", systemImage: "house.fill") }

            // Timer tab
            TimerView(vm: vm)
                .tabItem { Label("Timer", systemImage: "timer") }

            // Settings tab, passes vm to allow Apply button to reset timer
            SettingsView(vm: vm)
                .tabItem { Label("Settings", systemImage: "gear") }

            // Stats tab shows completed sessions
            StatsView()
                .tabItem { Label("Stats", systemImage: "chart.bar") }

            // Achievements tab
            AchievementsView()
                .tabItem { Label("Achievements", systemImage: "star.fill") }

            // Presentation card tab
            PresentationCardView()
                .tabItem { Label("Card", systemImage: "person.crop.square") }
        }
    }
}
