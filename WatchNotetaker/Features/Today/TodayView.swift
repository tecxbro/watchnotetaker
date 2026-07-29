import SwiftUI

struct TodayView: View {
    let summary: TodaySummary

    var body: some View {
        ZStack {
            WatchColors.ink
                .ignoresSafeArea()

            if summary.isEmpty {
                EmptyStateView(
                    title: "No memories yet",
                    message: "Record a conversation to start today’s notes.",
                    systemImage: "waveform",
                    onInk: true
                )
            } else {
                ScrollView {
                    VStack(alignment: .leading, spacing: WatchSpacing.md) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Today")
                                .font(WatchTypography.title(20, weight: .semibold))
                                .foregroundStyle(WatchColors.cream)
                            Text(summary.formattedDate)
                                .font(WatchTypography.caption(12, weight: .regular))
                                .foregroundStyle(WatchColors.contentSecondaryOnInk)
                        }

                        HStack(alignment: .lastTextBaseline, spacing: 8) {
                            Text("\(summary.memoriesSaved)")
                                .font(WatchTypography.serifDisplay(52, weight: .regular))
                                .foregroundStyle(WatchColors.cream)
                                .monospacedDigit()
                            Text("memories saved")
                                .font(WatchTypography.body(15, weight: .medium))
                                .foregroundStyle(WatchColors.cream)
                        }
                        .accessibilityElement(children: .combine)
                        .accessibilityLabel("\(summary.memoriesSaved) memories saved")

                        VStack(spacing: WatchSpacing.sm) {
                            OutcomeMetricView(
                                value: summary.followUpsReady,
                                label: "follow-ups ready",
                                style: .row(accent: WatchColors.followUpAccent)
                            )
                            OutcomeMetricView(
                                value: summary.peopleRemembered,
                                label: "people remembered",
                                style: .row(accent: WatchColors.peopleAccent)
                            )
                        }
                    }
                    .padding(.horizontal, WatchSpacing.sm)
                    .padding(.vertical, WatchSpacing.xs)
                }
            }
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Today")
    }
}

struct OutcomeMetricView: View {
    enum Style {
        case hero
        case row(accent: Color)
    }

    let value: Int
    let label: String
    let style: Style

    var body: some View {
        switch style {
        case .hero:
            HStack(alignment: .lastTextBaseline, spacing: 8) {
                Text("\(value)")
                    .font(WatchTypography.serifDisplay(52, weight: .regular))
                    .foregroundStyle(WatchColors.cream)
                    .monospacedDigit()
                Text(label)
                    .font(WatchTypography.body(15, weight: .medium))
                    .foregroundStyle(WatchColors.cream)
            }
            .accessibilityElement(children: .combine)
            .accessibilityLabel("\(value) \(label)")

        case .row(let accent):
            HStack(spacing: 10) {
                Text("\(value)")
                    .font(WatchTypography.body(17, weight: .semibold))
                    .foregroundStyle(accent)
                    .monospacedDigit()
                Text(label)
                    .font(WatchTypography.body(13, weight: .medium))
                    .foregroundStyle(WatchColors.cream)
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(WatchColors.darkCard)
            }
            .accessibilityElement(children: .combine)
            .accessibilityLabel("\(value) \(label)")
        }
    }
}
