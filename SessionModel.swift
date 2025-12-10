import Foundation
import SwiftData

@Model
class SessionModel: Identifiable {
    var id = UUID()              // Unique identifier for each session
    var timestamp: Date          // Time when the session was completed

    // Default initializer sets timestamp to current date/time
    init(timestamp: Date = Date()) {
        self.timestamp = timestamp
    }
}
