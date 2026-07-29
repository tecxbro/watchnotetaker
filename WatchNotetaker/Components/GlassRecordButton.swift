import SwiftUI

struct SerifTimerText: View {
    let text: String
    var size: CGFloat = 34
    var color: Color = WatchColors.contentPrimary

    var body: some View {
        Text(text)
            .font(WatchTypography.serifDisplay(size, weight: .regular))
            .monospacedDigit()
            .foregroundStyle(color)
            .minimumScaleFactor(0.7)
            .lineLimit(1)
    }
}

struct WatchStatusPill: View {
    let timeText: String

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: "mic.fill")
                .font(.system(size: 9, weight: .bold))
                .foregroundStyle(WatchColors.recordingAccent)
            Text(timeText)
                .font(WatchTypography.caption(13, weight: .medium))
                .monospacedDigit()
                .foregroundStyle(WatchColors.cream)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .background {
            Capsule()
                .fill(WatchColors.statusPill)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Recording")
        .accessibilityValue(timeText)
    }
}

struct GlassRecordButton: View {
    let action: () -> Void
    var isStarting: Bool = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var pressed = false

    var body: some View {
        Button(action: action) {
            ZStack {
                // Soft pulse / depth ring
                Circle()
                    .fill(WatchColors.ink.opacity(0.08))
                    .frame(width: WatchSpacing.recordHaloSize + 16, height: WatchSpacing.recordHaloSize + 16)
                    .blur(radius: reduceMotion ? 0 : 6)
                    .opacity(isStarting ? 0.5 : 0.85)
                    .scaleEffect(isStarting && !reduceMotion ? 1.06 : 1.0)

                // Cream glass outer surface
                if #available(watchOS 26.0, iOS 26.0, *) {
                    Circle()
                        .fill(WatchColors.idleRecordOuter)
                        .frame(width: WatchSpacing.recordHaloSize, height: WatchSpacing.recordHaloSize)
                        .glassEffect(.regular.tint(WatchColors.glassTint).interactive(), in: .circle)
                } else {
                    Circle()
                        .fill(WatchColors.idleRecordOuter)
                        .frame(width: WatchSpacing.recordHaloSize, height: WatchSpacing.recordHaloSize)
                        .shadow(color: WatchColors.ink.opacity(0.12), radius: 10, y: 4)
                }

                Circle()
                    .fill(WatchColors.ink)
                    .frame(width: WatchSpacing.recordButtonSize, height: WatchSpacing.recordButtonSize)

                Image(systemName: "mic.fill")
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundStyle(WatchColors.cream)
            }
            .scaleEffect(pressed ? 0.94 : 1.0)
        }
        .buttonStyle(.plain)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in
                    withAnimation(WatchMotion.press) { pressed = true }
                }
                .onEnded { _ in
                    withAnimation(WatchMotion.press) { pressed = false }
                }
        )
        .accessibilityLabel("Start recording")
        .accessibilityHint("Starts a new conversation recording")
        .accessibilityAddTraits(.isButton)
    }
}

struct RecordingWaveform: View {
    var isAnimating: Bool
    var isReducedLuminance: Bool = false
    var barColor: Color = WatchColors.ink
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var phase: CGFloat = 0

    /// Heights matching Figma bar proportions (normalized).
    private let barHeights: [CGFloat] = [10, 18, 30, 16, 26, 36, 22, 12]

    var body: some View {
        HStack(alignment: .center, spacing: 4) {
            ForEach(Array(barHeights.enumerated()), id: \.offset) { index, base in
                Capsule()
                    .fill(barColor)
                    .frame(width: 4, height: height(for: index, base: base))
            }
        }
        .frame(height: 36)
        .onAppear { updateAnimation() }
        .onChange(of: isAnimating) { _, _ in updateAnimation() }
        .onChange(of: reduceMotion) { _, _ in updateAnimation() }
        .accessibilityHidden(true)
    }

    private func height(for index: Int, base: CGFloat) -> CGFloat {
        guard isAnimating && !reduceMotion && !isReducedLuminance else {
            return base * (isReducedLuminance ? 0.85 : 0.7)
        }
        let wave = (sin(phase + CGFloat(index) * 0.7) + 1) / 2
        return base * (0.55 + wave * 0.45)
    }

    private func updateAnimation() {
        guard isAnimating && !reduceMotion && !isReducedLuminance else {
            phase = 0
            return
        }
        withAnimation(WatchMotion.calm) {
            phase = .pi * 2
        }
    }
}
