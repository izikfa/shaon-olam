import SwiftUI

struct HoursCounterView: View {
    let now: Date
    let size: CGFloat

    private var components: (hours: Int64, minutes: Int, seconds: Int) {
        CreationTime.componentsNow(at: now)
    }

    var body: some View {
        let r = size / 2

        VStack(spacing: 1) {
            Text("מאז בריאת העולם")
                .font(.system(size: r * 0.07, weight: .semibold, design: .rounded))
                .foregroundStyle(Color(red: 0.71, green: 0.58, blue: 0.24).opacity(0.85))
                .tracking(0.5)

            HStack(spacing: 1) {
                Text(CreationTime.formattedHours(components.hours))
                    .foregroundStyle(Color(red: 0.95, green: 0.88, blue: 0.53))
                    .contentTransition(.numericText())

                Text(":")
                    .foregroundStyle(Color(red: 0.79, green: 0.66, blue: 0.30).opacity(0.7))

                Text(String(format: "%02d", components.minutes))
                    .foregroundStyle(Color(red: 0.66, green: 0.85, blue: 0.94))
                    .contentTransition(.numericText())

                Text(":")
                    .foregroundStyle(Color(red: 0.79, green: 0.66, blue: 0.30).opacity(0.7))

                Text(String(format: "%02d", components.seconds))
                    .foregroundStyle(Color(red: 1.0, green: 0.60, blue: 0.42))
                    .contentTransition(.numericText())
            }
            .font(.system(size: r * 0.10, weight: .bold, design: .rounded))
            .monospacedDigit()
        }
        .padding(.horizontal, r * 0.06)
        .padding(.vertical, r * 0.04)
        .background(
            RoundedRectangle(cornerRadius: r * 0.05)
                .fill(Color.black.opacity(0.55))
                .overlay(
                    RoundedRectangle(cornerRadius: r * 0.05)
                        .strokeBorder(Color(red: 0.79, green: 0.66, blue: 0.30).opacity(0.45), lineWidth: 0.7)
                )
        )
        .animation(.easeInOut(duration: 0.4), value: components.seconds)
    }
}
