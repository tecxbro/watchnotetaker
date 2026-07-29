import SwiftUI

enum WatchMotion {
    static let startingDuration: TimeInterval = 0.45
    static let transcribingDuration: TimeInterval = 2.8
    static let press: Animation = .spring(response: 0.28, dampingFraction: 0.72)
    static let stateChange: Animation = .easeInOut(duration: 0.28)
    static let calm: Animation = .easeInOut(duration: 0.9).repeatForever(autoreverses: true)
}

enum WatchGlassStyles {
    @ViewBuilder
    static func recordHalo<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        if #available(watchOS 26.0, iOS 26.0, *) {
            content()
                .glassEffect(.regular.tint(WatchColors.glassTint).interactive(), in: .circle)
        } else {
            content()
                .background {
                    Circle()
                        .fill(WatchColors.sage.opacity(0.35))
                        .blur(radius: 8)
                }
        }
    }
}
