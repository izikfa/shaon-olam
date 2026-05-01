import WidgetKit
import SwiftUI

struct ShaonOlamWidget: Widget {
    let kind: String = "ShaonOlamWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: CreationProvider()) { entry in
            ShaonOlamWidgetView(entry: entry)
        }
        .configurationDisplayName("שעון בריאת העולם")
        .description("שעות מאז בריאת העולם")
        .supportedFamilies([.accessoryInline])
    }
}

struct ShaonOlamWidgetView: View {
    let entry: CreationEntry

    var body: some View {
        Text("📜 \(CreationTime.formattedHours(entry.hours)) שעות")
    }
}

#Preview(as: .accessoryInline) {
    ShaonOlamWidget()
} timeline: {
    CreationEntry(date: Date(), hours: 50_685_395)
}
