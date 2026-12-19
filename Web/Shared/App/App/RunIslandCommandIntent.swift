import ActivityKit
import AppIntents
import Foundation

struct RunIslandCommandIntent: AppIntent {
    static var title: LocalizedStringResource = "Запустить команду Gemini Island"
    static var description = IntentDescription("Обновляет или завершает Live Activity в Dynamic Island.")

    @Parameter(title: "Команда")
    var command: String

    @MainActor
    func perform() async throws -> some IntentResult {
        let trimmed = command.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed == "/island end" {
            for activity in Activity<GeminiIslandAttributes>.activities {
                await activity.end(dismissalPolicy: .immediate)
            }
            return .result()
        }

        let isRadio = trimmed.lowercased().hasPrefix("/island radio")
        let title = isRadio ? "Радио Звезда — рассказы" : "Gemini Island"
        let phase = isRadio ? "LIVE" : "Команда"
        let state = GeminiIslandAttributes.ContentState(
            phase: phase,
            summary: String(trimmed.prefix(40)),
            progress: isRadio ? 0.7 : 0.5
        )
        let content = ActivityContent(state: state, staleDate: Date().addingTimeInterval(300))

        if let existing = Activity<GeminiIslandAttributes>.activities.first {
            await existing.update(content)
        } else if ActivityAuthorizationInfo().areActivitiesEnabled {
            let attrs = GeminiIslandAttributes(sessionTitle: title)
            _ = try? Activity.request(attributes: attrs, content: content)
        }
        return .result()
    }
}
