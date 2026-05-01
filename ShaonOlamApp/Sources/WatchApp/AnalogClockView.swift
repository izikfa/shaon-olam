import SwiftUI

struct AnalogClockView: View {
    let now: Date
    let size: CGFloat

    @State private var glowScale: CGFloat = 1.0

    private var calendar: Calendar {
        var c = Calendar(identifier: .gregorian)
        c.timeZone = TimeZone(identifier: "Asia/Jerusalem") ?? .current
        return c
    }

    private var seconds: Double {
        Double(calendar.component(.second, from: now))
    }
    private var minutes: Double {
        Double(calendar.component(.minute, from: now)) + seconds / 60
    }
    private var hours: Double {
        Double(calendar.component(.hour, from: now) % 12) + minutes / 60
    }

    var body: some View {
        let r = size / 2

        ZStack {
            // ── Bezel
            Circle()
                .strokeBorder(
                    AngularGradient(
                        colors: [
                            Color(red: 0.83, green: 0.69, blue: 0.31),
                            Color(red: 0.96, green: 0.88, blue: 0.44),
                            Color(red: 0.66, green: 0.49, blue: 0.16),
                            Color(red: 0.79, green: 0.66, blue: 0.30)
                        ],
                        center: .center
                    ),
                    lineWidth: r * 0.04
                )

            // ── Face
            Circle()
                .fill(
                    RadialGradient(
                        colors: [Color(red: 0.10, green: 0.16, blue: 0.34),
                                 Color(red: 0.02, green: 0.05, blue: 0.14)],
                        center: UnitPoint(x: 0.35, y: 0.35),
                        startRadius: 2, endRadius: r
                    )
                )
                .padding(r * 0.05)

            // ── 6,000-year progress arc
            let progress = CreationTime.progressToward6000(at: now)

            // Track (dim background ring)
            Circle()
                .strokeBorder(
                    Color(red: 0.79, green: 0.66, blue: 0.30).opacity(0.12),
                    lineWidth: r * 0.04
                )
                .padding(r * 0.08)

            // Filled arc
            ArcShape(progress: progress)
                .stroke(
                    AngularGradient(
                        stops: [
                            .init(color: Color(red: 0.66, green: 0.49, blue: 0.16), location: 0.0),
                            .init(color: Color(red: 0.91, green: 0.79, blue: 0.42), location: 0.5),
                            .init(color: Color(red: 0.96, green: 0.88, blue: 0.44), location: 1.0)
                        ],
                        center: .center,
                        startAngle: .degrees(-90),
                        endAngle: .degrees(-90 + 360 * progress)
                    ),
                    style: StrokeStyle(lineWidth: r * 0.04, lineCap: .round)
                )
                .padding(r * 0.08)

            // ── Arc tip: pulsing glow
            let tipAngle = CGFloat(-Double.pi / 2 + progress * 2 * Double.pi)
            let tipX = r + cos(tipAngle) * r * 0.90
            let tipY = r + sin(tipAngle) * r * 0.90

            Circle()
                .fill(RadialGradient(
                    colors: [
                        Color(red: 0.96, green: 0.88, blue: 0.44).opacity(0.55),
                        Color(red: 0.96, green: 0.88, blue: 0.44).opacity(0.0)
                    ],
                    center: .center,
                    startRadius: 0,
                    endRadius: r * 0.09
                ))
                .frame(width: r * 0.22 * glowScale, height: r * 0.22 * glowScale)
                .position(x: tipX, y: tipY)

            Circle()
                .fill(Color(red: 1.0, green: 0.97, blue: 0.72))
                .frame(width: r * 0.032, height: r * 0.032)
                .position(x: tipX, y: tipY)

            // ── Traveling spark (sweeps arc start → tip every 60s)
            let secFrac = seconds / 60.0
            let sparkAngle = CGFloat(-Double.pi / 2 + secFrac * progress * 2 * Double.pi)
            let sparkX = r + cos(sparkAngle) * r * 0.90
            let sparkY = r + sin(sparkAngle) * r * 0.90
            let sparkOpacity = secFrac < 0.07 ? secFrac / 0.07
                             : secFrac > 0.90 ? (1.0 - secFrac) / 0.10
                             : 1.0

            Circle()
                .fill(Color(red: 0.96, green: 0.88, blue: 0.44).opacity(sparkOpacity * 0.9))
                .frame(width: r * 0.05, height: r * 0.05)
                .position(x: sparkX, y: sparkY)
                .animation(.linear(duration: 0.9), value: seconds)

            // ── Ticks
            ForEach(0..<60, id: \.self) { i in
                Rectangle()
                    .fill(i % 5 == 0 ? Color(red: 0.79, green: 0.66, blue: 0.30) : Color.white.opacity(0.25))
                    .frame(
                        width: i % 15 == 0 ? r * 0.018 : (i % 5 == 0 ? r * 0.012 : r * 0.005),
                        height: i % 15 == 0 ? r * 0.13 : (i % 5 == 0 ? r * 0.09 : r * 0.04)
                    )
                    .offset(y: -r * 0.83)
                    .rotationEffect(.degrees(Double(i) * 6))
            }

            // ── Hour numerals
            ForEach(1...12, id: \.self) { i in
                let angle = Angle.degrees(Double(i) * 30 - 90)
                Text("\(i)")
                    .font(.system(size: r * (i % 3 == 0 ? 0.18 : 0.13),
                                  weight: i % 3 == 0 ? .bold : .regular,
                                  design: .rounded))
                    .foregroundStyle(Color(red: 0.91, green: 0.79, blue: 0.42))
                    .position(
                        x: r + cos(angle.radians) * r * 0.66,
                        y: r + sin(angle.radians) * r * 0.66
                    )
            }

            // ── Hours counter (inside face)
            HoursCounterView(now: now, size: size)
                .offset(y: r * 0.32)

            // ── Minute hand
            ClockHand(angle: minutes * 6, length: r * 0.72, width: r * 0.025,
                      color: Color(red: 0.79, green: 0.66, blue: 0.30))

            // ── Hour hand
            ClockHand(angle: hours * 30, length: r * 0.50, width: r * 0.04,
                      color: Color(red: 0.87, green: 0.81, blue: 0.62))

            // ── Second hand
            ClockHand(angle: seconds * 6, length: r * 0.82, width: r * 0.012,
                      color: Color(red: 0.91, green: 0.25, blue: 0.25),
                      tailRatio: 0.22)

            // ── Center cap
            Circle()
                .fill(
                    RadialGradient(colors: [Color(red: 0.94, green: 0.85, blue: 0.49),
                                            Color(red: 0.54, green: 0.38, blue: 0.06)],
                                   center: UnitPoint(x: 0.3, y: 0.3),
                                   startRadius: 0, endRadius: r * 0.04)
                )
                .frame(width: r * 0.07, height: r * 0.07)

            Circle()
                .fill(Color(red: 0.91, green: 0.25, blue: 0.25))
                .frame(width: r * 0.025, height: r * 0.025)
        }
        .frame(width: size, height: size)
        .onAppear {
            withAnimation(.easeInOut(duration: 1.4).repeatForever(autoreverses: true)) {
                glowScale = 1.9
            }
        }
    }
}

private struct ArcShape: Shape {
    var progress: Double

    var animatableData: Double {
        get { progress }
        set { progress = newValue }
    }

    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.addArc(
            center: CGPoint(x: rect.midX, y: rect.midY),
            radius: min(rect.width, rect.height) / 2,
            startAngle: .degrees(-90),
            endAngle: .degrees(-90 + 360 * progress),
            clockwise: false
        )
        return p
    }
}

private struct ClockHand: View {
    let angle: Double
    let length: CGFloat
    let width: CGFloat
    let color: Color
    var tailRatio: CGFloat = 0.15

    var body: some View {
        Capsule()
            .fill(color)
            .frame(width: width, height: length + length * tailRatio)
            .offset(y: -(length - length * tailRatio) / 2)
            .rotationEffect(.degrees(angle))
    }
}

#Preview {
    AnalogClockView(now: Date(), size: 180)
        .background(Color.black)
}
