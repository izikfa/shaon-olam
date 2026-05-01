import SwiftUI

struct ContentView: View {
    @State private var now: Date = Date()
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        ZStack {
            // Background
            RadialGradient(
                colors: [Color(red: 0.05, green: 0.10, blue: 0.28),
                         Color(red: 0.02, green: 0.04, blue: 0.10)],
                center: .center, startRadius: 5, endRadius: 200
            )
            .ignoresSafeArea()

            GeometryReader { geo in
                let size = min(geo.size.width, geo.size.height)
                AnalogClockView(now: now, size: size)
                    .frame(width: size, height: size)
                    .position(x: geo.size.width / 2, y: geo.size.height / 2)
            }
        }
        .onReceive(timer) { now = $0 }
    }
}

#Preview {
    ContentView()
}
