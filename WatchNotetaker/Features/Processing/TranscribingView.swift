import SwiftUI

struct TranscribingView: View {
    let progress: Double
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        ZStack {
            WatchColors.beige
                .ignoresSafeArea()

            VStack(spacing: WatchSpacing.lg) {
                Spacer(minLength: 0)

                ZStack {
                    Circle()
                        .stroke(WatchColors.ink.opacity(0.12), lineWidth: 5)
                        .frame(width: 82, height: 82)

                    Circle()
                        .trim(from: 0, to: max(0.04, min(1, progress)))
                        .stroke(
                            WatchColors.progressRing,
                            style: StrokeStyle(lineWidth: 5, lineCap: .round)
                        )
                        .rotationEffect(.degrees(-90))
                        .frame(width: 82, height: 82)
                        .animation(reduceMotion ? nil : .easeInOut(duration: 0.2), value: progress)

                    RecordingWaveform(
                        isAnimating: !reduceMotion,
                        barColor: WatchColors.ink.opacity(0.95)
                    )
                    .scaleEffect(0.55)
                }
                .accessibilityHidden(true)

                VStack(spacing: 6) {
                    Text("Transcribing")
                        .font(WatchTypography.title(21, weight: .semibold))
                        .foregroundStyle(WatchColors.ink)
                    Text("You can leave the app")
                        .font(WatchTypography.body(13, weight: .regular))
                        .foregroundStyle(WatchColors.contentSecondary)
                }

                Spacer(minLength: 0)
            }
            .padding(.horizontal, WatchSpacing.md)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Transcribing")
        .accessibilityValue("\(Int((progress * 100).rounded())) percent")
        .accessibilityHint("You can leave the app")
    }
}
