import ActivityKit
import Foundation
import WebKit

final class IslandBridgeHandler: NSObject, WKScriptMessageHandler {
    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        guard message.name == "islandBridge",
              let body = message.body as? [String: Any] else { return }

        let action = body["action"] as? String ?? "update"
        let title = (body["sessionTitle"] as? String ?? "Gemini Island").prefix(32)
        let phase = (body["phase"] as? String ?? "LIVE").prefix(16)
        let summary = (body["summary"] as? String ?? "Активно").prefix(40)
        let progress = min(1.0, max(0.0, body["progress"] as? Double ?? 0.5))

        Task {
            if action == "end" {
                for activity in Activity<GeminiIslandAttributes>.activities {
                    await activity.end(dismissalPolicy: .immediate)
                }
                return
            }

            let state = GeminiIslandAttributes.ContentState(
                phase: String(phase),
                summary: String(summary),
                progress: progress
            )
            let content = ActivityContent(state: state, staleDate: Date().addingTimeInterval(300))

            if let existing = Activity<GeminiIslandAttributes>.activities.first {
                await existing.update(content)
            } else if ActivityAuthorizationInfo().areActivitiesEnabled {
                let attrs = GeminiIslandAttributes(sessionTitle: String(title))
                _ = try? Activity.request(attributes: attrs, content: content)
            }
        }
    }
}
