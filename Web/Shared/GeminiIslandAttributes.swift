import ActivityKit
import Foundation

struct GeminiIslandAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var phase: String
        var summary: String
        var progress: Double
    }
    var sessionTitle: String
}
