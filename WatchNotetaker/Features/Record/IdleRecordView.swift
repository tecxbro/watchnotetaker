import SwiftUI

struct IdleRecordView: View {
    @ObservedObject var store: NotetakerDemoStore
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Namespace private var namespace

    var body: some View {
        ZStack {
            WatchColors.beige
                .ignoresSafeArea()

            GlassRecordButton(
                action: {
                    if reduceMotion {
                        store.startRecording()
                    } else {
                        withAnimation(WatchMotion.stateChange) {
                            store.startRecording()
                        }
                    }
                },
                isStarting: store.state == .starting
            )
            .matchedGeometryEffect(id: "recordControl", in: namespace)
        }
        .accessibilityElement(children: .contain)
    }
}

struct RecordingView: View {
    @ObservedObject var store: NotetakerDemoStore
    @Environment(\.isLuminanceReduced) private var isLuminanceReduced

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1.0)) { context in
            let _ = store.tick(now: context.date)
            content(now: context.date)
        }
    }

    @ViewBuilder
    private func content(now: Date) -> some View {
        let clock = Self.clockString(from: now)
        ZStack {
            background
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {
                HStack {
                    Spacer(minLength: 0)
                    if isLuminanceReduced {
                        Text("Recording")
                            .font(WatchTypography.caption(13, weight: .medium))
                            .foregroundStyle(WatchColors.cream.opacity(0.74))
                        Spacer()
                        Circle()
                            .fill(WatchColors.recordingAccent)
                            .frame(width: 7, height: 7)
                    } else {
                        WatchStatusPill(timeText: clock)
                    }
                    Spacer(minLength: 0)
                }
                .padding(.top, 2)

                SerifTimerText(
                    text: store.formattedElapsedTime,
                    size: isLuminanceReduced ? 34 : 36,
                    color: isLuminanceReduced ? WatchColors.cream.opacity(0.86) : WatchColors.ink
                )
                .padding(.top, WatchSpacing.md)
                .accessibilityLabel("Elapsed time")
                .accessibilityValue(store.formattedElapsedTime)

                meetingBlock
                    .padding(.top, WatchSpacing.xs)

                Spacer(minLength: 0)

                RecordingControls(
                    isPaused: store.isPaused,
                    isReducedLuminance: isLuminanceReduced,
                    isWaveformAnimating: store.state == .recording && !isLuminanceReduced,
                    onTogglePause: { store.togglePause() },
                    onFinish: { store.finishRecording() }
                )

                if isLuminanceReduced {
                    Rectangle()
                        .fill(WatchColors.cream.opacity(0.14))
                        .frame(height: 1)
                        .padding(.top, WatchSpacing.sm)
                }
            }
            .padding(.horizontal, WatchSpacing.md)
            .padding(.vertical, WatchSpacing.sm)
        }
    }

    private var meetingBlock: some View {
        let conversation = PreviewData.conversation
        return Group {
            if isLuminanceReduced {
                Text(conversation.alwaysOnMeetingLabel)
                    .font(WatchTypography.body(15, weight: .medium))
                    .foregroundStyle(WatchColors.cream.opacity(0.75))
            } else {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Coffee catch up with")
                        .font(WatchTypography.body(15, weight: .medium))
                        .foregroundStyle(WatchColors.ink)
                    Text(conversation.personName)
                        .font(WatchTypography.title(22, weight: .semibold))
                        .foregroundStyle(WatchColors.ink)
                }
            }
        }
        .accessibilityLabel(isLuminanceReduced ? conversation.alwaysOnMeetingLabel : conversation.shortMeetingLabel)
    }

    private var background: some View {
        Group {
            if isLuminanceReduced {
                WatchColors.moss
            } else {
                WatchColors.recordingBackground
            }
        }
    }

    private static func clockString(from date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "H:mm"
        return formatter.string(from: date)
    }
}

struct RecordingControls: View {
    let isPaused: Bool
    let isReducedLuminance: Bool
    let isWaveformAnimating: Bool
    let onTogglePause: () -> Void
    let onFinish: () -> Void

    var body: some View {
        HStack(alignment: .center, spacing: WatchSpacing.md) {
            if isReducedLuminance {
                Spacer(minLength: 0)
                RecordingWaveform(
                    isAnimating: false,
                    isReducedLuminance: true,
                    barColor: WatchColors.cream.opacity(0.27)
                )
                Spacer(minLength: 0)
            } else {
                Button(action: onTogglePause) {
                    Image(systemName: isPaused ? "play.fill" : "pause.fill")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(WatchColors.ink)
                        .frame(width: 57, height: 57)
                        .background {
                            if #available(watchOS 26.0, iOS 26.0, *) {
                                Circle()
                                    .fill(WatchColors.cream)
                                    .glassEffect(.regular.interactive(), in: .circle)
                            } else {
                                Circle().fill(WatchColors.cream)
                            }
                        }
                }
                .buttonStyle(.plain)
                .accessibilityLabel(isPaused ? "Resume recording" : "Pause recording")
                .accessibilityHint(isPaused ? "Continues the current recording" : "Pauses the current recording")

                Spacer(minLength: 0)

                Button(action: onFinish) {
                    RecordingWaveform(
                        isAnimating: isWaveformAnimating,
                        isReducedLuminance: false,
                        barColor: WatchColors.ink
                    )
                    .padding(.trailing, 4)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Finish recording")
                .accessibilityHint("Stops recording and starts preparing your notes")
            }
        }
        .padding(.bottom, WatchSpacing.xs)
    }
}
