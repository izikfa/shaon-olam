import Foundation

/// חישוב זמן מאז בריאת העולם — לוגיקה משותפת לאפליקציה ולוידג'ט.
/// בסיס: 50,685,360 שעות נכון ל-27/04/2026 00:00 שעון ישראל (IDT = UTC+3).
enum CreationTime {
    /// שעות מאז בריאת העולם בנקודת הייחוס.
    static let baseHours: Int64 = 50_685_360

    /// 27/04/2026 00:00 IDT  →  2026-04-26 21:00:00 UTC  →  Unix epoch:
    /// (computed: Date.UTC(2026, 3, 26, 21, 0, 0) / 1000 = 1777582800)
    static let referenceDate = Date(timeIntervalSince1970: 1_777_582_800)

    /// מחזיר את הזמן הכולל שעבר מאז בריאת העולם — שעות, דקות, שניות.
    static func componentsNow(at date: Date = Date()) -> (hours: Int64, minutes: Int, seconds: Int) {
        let elapsed = date.timeIntervalSince(referenceDate)
        let totalSec = baseHours * 3600 + Int64(elapsed)
        let h = totalSec / 3600
        let rem = totalSec % 3600
        return (h, Int(rem / 60), Int(rem % 60))
    }

    // ── 6,000 Hebrew years progress ──

    /// Total hours in 6,000 Hebrew years (Metonic cycle: 235 months / 19 years).
    /// 6000 = 315×19 + 15 → 315×235 + 185 = 74,210 months.
    /// Month = 765,433 chalakim (29d 12h 793hl). Hours = 74,210 × 765,433 / 1080.
    static let totalHoursIn6000Years: Double = {
        let chalakimPerMonth: Int64 = 765_433
        let totalMonths: Int64 = 74_210
        return Double(totalMonths * chalakimPerMonth) / 1080.0
    }()

    static func progressToward6000(at date: Date = Date()) -> Double {
        let c = componentsNow(at: date)
        let currentHours = Double(c.hours) + Double(c.minutes) / 60.0 + Double(c.seconds) / 3600.0
        return min(currentHours / totalHoursIn6000Years, 1.0)
    }

    /// פורמט מספר עם פסיקים: 50,685,395
    static func formattedHours(_ h: Int64) -> String {
        let f = NumberFormatter()
        f.numberStyle = .decimal
        f.groupingSeparator = ","
        return f.string(from: NSNumber(value: h)) ?? String(h)
    }
}
