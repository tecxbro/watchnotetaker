import SwiftUI

struct CompletedConversationView: View {
    let conversation: ConversationSummary
    let onDone: () -> Void

    var body: some View {
        ZStack {
            WatchColors.cream
                .ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer(minLength: 0)

                ZStack {
                    Circle()
                        .fill(WatchColors.savedDisc)
                        .frame(width: 64, height: 64)
                    Image(systemName: "checkmark")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(WatchColors.ink)
                }
                .accessibilityHidden(true)

                Text("Saved")
                    .font(WatchTypography.title(27, weight: .semibold))
                    .foregroundStyle(WatchColors.ink)
                    .padding(.top, WatchSpacing.md)

                Text("\(conversation.personName) · \(conversation.durationMinutesLabel)")
                    .font(WatchTypography.body(14, weight: .medium))
                    .foregroundStyle(WatchColors.contentSecondary)
                    .padding(.top, 4)

                Spacer(minLength: 0)

                VStack(alignment: .leading, spacing: 2) {
                    Text("\(conversation.memoriesCount) memories")
                        .font(WatchTypography.body(14, weight: .semibold))
                        .foregroundStyle(WatchColors.ink)
                    Text("\(conversation.followUpsCount) follow-ups")
                        .font(WatchTypography.caption(12, weight: .medium))
                        .foregroundStyle(WatchColors.savedFollowUps)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 13)
                .padding(.vertical, 10)
                .background {
                    RoundedRectangle(cornerRadius: 19, style: .continuous)
                        .fill(WatchColors.lightCard)
                }

                Button("Done", action: onDone)
                    .font(WatchTypography.body(14, weight: .semibold))
                    .foregroundStyle(WatchColors.progressRing)
                    .padding(.top, WatchSpacing.sm)
                    .accessibilityLabel("Done")
                    .accessibilityHint("Returns to the record screen")
            }
            .padding(.horizontal, WatchSpacing.lg)
            .padding(.vertical, WatchSpacing.sm)
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Saved conversation with \(conversation.personName)")
    }
}
