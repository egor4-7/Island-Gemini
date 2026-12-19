import ActivityKit
import SwiftUI
import WidgetKit

struct GeminiIslandLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: GeminiIslandAttributes.self) { context in
            VStack(alignment: .leading, spacing: 6) {
                Text(context.attributes.sessionTitle).font(.headline)
                Text("\(context.state.phase) · \(context.state.summary)").font(.subheadline)
                ProgressView(value: context.state.progress)
            }
            .padding()
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.center) {
                    VStack(spacing: 4) {
                        Text(context.state.phase).font(.caption).foregroundStyle(.secondary)
                        Text(context.state.summary).lineLimit(2)
                        ProgressView(value: context.state.progress)
                    }
                }
            } compactLeading: {
                Image(systemName: "sparkles")
            } compactTrailing: {
                Text(context.state.phase).font(.caption2)
            } minimal: {
                Image(systemName: "sparkles")
            }
        }
    }
}
