import Foundation
import SwiftUI
import AVFoundation

class TimerViewModel: ObservableObject {
    @Published var timeRemaining = 1500 // 25-minute default Pomodoro
    @Published var isRunning = false    // Tracks whether timer is active
    
    var timer = Timer()                 // Timer object for countdown
    var onTimerComplete: (() -> Void)?  // Callback executed when timer finishes
    
    var player: AVAudioPlayer?          // Optional sound player

    // Start the timer countdown
    func start() {
        isRunning = true
        timer.invalidate()              // Cancel any existing timers
        
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            if self.timeRemaining > 0 {
                self.timeRemaining -= 1 // Reduce remaining time by 1 second
            } else {
                self.isRunning = false
                self.timer.invalidate()
                self.onTimerComplete?() // Call completion callback
            }
        }
    }

    // Stop/pause the timer
    func stop() {
        isRunning = false
        timer.invalidate()
    }

    // Reset timer to a new value or default
    func reset(newTime: Int = 1500) {
        timer.invalidate()
        timeRemaining = newTime
        isRunning = false
    }

    // Convert remaining seconds to "MM:SS" string format
    func timeString() -> String {
        let minutes = timeRemaining / 60
        let seconds = timeRemaining % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    // Play sound when timer completes
    func playSound() {
        guard let url = Bundle.main.url(forResource: "ding", withExtension: "mp3") else { return }
        do {
            player = try AVAudioPlayer(contentsOf: url)
            player?.play()
        } catch {
            print("Error playing sound: \(error)")
        }
    }
}
