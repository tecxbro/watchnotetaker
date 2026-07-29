import SwiftUI

struct EmptyStateView: View {
    let title: String
    let message: String
    let systemImage: String
    var onInk: Bool = false

    var body: some View {
        VStack(spacing: WatchSpacing.sm) {
            Image(systemName: systemImage)
                .font(.system(size: 22, weight: .semibold))
                .foregroundStyle(onInk ? WatchColors.contentSecondaryOnInk : WatchColors.contentSecondary)
            Text(title)
                .font(WatchTypography.title(16, weight: .semibold))
                .foregroundStyle(onInk ? WatchColors.contentOnInk : WatchColors.contentPrimary)
            Text(message)
                .font(WatchTypography.body(12, weight: .regular))
                .foregroundStyle(onInk ? WatchColors.contentSecondaryOnInk : WatchColors.contentSecondary)
                .multilineTextAlignment(.center)
        }
        .padding(WatchSpacing.md)
        .accessibilityElement(children: .combine)
    }
}

struct PermissionDeniedView: View {
    let onRetry: () -> Void

    var body: some View {
        FailureChrome(
            systemImage: "exclamationmark.triangle.fill",
            title: "Microphone off",
            message: "Allow microphone access to capture conversations.",
            actionTitle: "Try again",
            action: onRetry
        )
    }
}

struct FailureView: View {
    enum Kind {
        case recording
        case save

        var title: String {
            switch self {
            case .recording: return "Recording failed"
            case .save: return "Couldn’t save"
            }
        }

        var message: String {
            switch self {
            case .recording: return "Something went wrong while capturing."
            case .save: return "Your notes couldn’t be saved."
            }
        }
    }

    let kind: Kind
    let onRetry: () -> Void

    var body: some View {
        FailureChrome(
            systemImage: "arrow.clockwise",
            title: kind.title,
            message: kind.message,
            actionTitle: "Try again",
            action: onRetry
        )
    }
}

private struct FailureChrome: View {
    let systemImage: String
    let title: String
    let message: String
    let actionTitle: String
    let action: () -> Void

    var body: some View {
        ZStack {
            WatchColors.canvas
                .ignoresSafeArea()

            VStack(spacing: WatchSpacing.md) {
                Image(systemName: systemImage)
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundStyle(WatchColors.recordingAccent)
                Text(title)
                    .font(WatchTypography.title(18, weight: .semibold))
                    .foregroundStyle(WatchColors.contentPrimary)
                Text(message)
                    .font(WatchTypography.body(12, weight: .regular))
                    .foregroundStyle(WatchColors.contentSecondary)
                    .multilineTextAlignment(.center)
                Button(actionTitle, action: action)
                    .font(WatchTypography.body(14, weight: .semibold))
                    .foregroundStyle(WatchColors.moss)
            }
            .padding(WatchSpacing.md)
        }
        .accessibilityElement(children: .contain)
    }
}
