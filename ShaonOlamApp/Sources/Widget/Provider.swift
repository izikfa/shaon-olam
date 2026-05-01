import WidgetKit
import SwiftUI

struct CreationEntry: TimelineEntry {
    let date: Date
    let hours: Int64
}

struct CreationProvider: TimelineProvider {
    func placeholder(in context: Context) -> CreationEntry {
        CreationEntry(date: Date(), hours: CreationTime.componentsNow().hours)
    }

    func getSnapshot(in context: Context, completion: @escaping (CreationEntry) -> Void) {
        let now = Date()
        completion(CreationEntry(date: now, hours: CreationTime.componentsNow(at: now).hours))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<CreationEntry>) -> Void) {
        // Build entries for the next 60 minutes — one per minute.
        let now = Date()
        var entries: [CreationEntry] = []
        let cal = Calendar.current
        let startOfMinute = cal.date(bySetting: .second, value: 0, of: now) ?? now

        for i in 0..<60 {
            if let date = cal.date(byAdding: .minute, value: i, to: startOfMinute) {
                let comps = CreationTime.componentsNow(at: date)
                entries.append(CreationEntry(date: date, hours: comps.hours))
            }
        }

        let reload = cal.date(byAdding: .minute, value: 55, to: startOfMinute) ?? now
        completion(Timeline(entries: entries, policy: .after(reload)))
    }
}
