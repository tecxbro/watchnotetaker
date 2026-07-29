import SwiftUI

struct RootWatchView: View {
    @ObservedObject var store: NotetakerDemoStore
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        Group {
            if store.state.allowsSecondaryNavigation {
                browseStack
            } else {
                activeFlow
            }
        }
        .animation(reduceMotion ? nil : WatchMotion.stateChange, value: store.state)
    }

    private var browseStack: some View {
        ScrollView {
            LazyVStack(spacing: 0) {
                recordPage
                    .containerRelativeFrame(.vertical)

                TodayView(summary: store.today)
                    .containerRelativeFrame(.vertical)

                PeopleView(people: store.people)
                    .containerRelativeFrame(.vertical)
            }
            .scrollTargetLayout()
        }
        .scrollTargetBehavior(.paging)
        .scrollIndicators(.hidden)
        .background(WatchColors.canvas.ignoresSafeArea())
    }

    @ViewBuilder
    private var recordPage: some View {
        switch store.state {
        case .idle, .starting:
            IdleRecordView(store: store)
        case .completed(let conversation):
            CompletedConversationView(conversation: conversation) {
                store.resetToIdle()
            }
        case .permissionDenied:
            PermissionDeniedView { store.recoverFromFailure() }
        case .recordingFailed:
            FailureView(kind: .recording) { store.recoverFromFailure() }
        case .saveFailed:
            FailureView(kind: .save) { store.recoverFromFailure() }
        case .recording, .paused, .transcribing:
            // Handled by activeFlow — keep idle fallback for exhaustiveness.
            IdleRecordView(store: store)
        }
    }

    @ViewBuilder
    private var activeFlow: some View {
        switch store.state {
        case .starting:
            IdleRecordView(store: store)
        case .recording, .paused:
            RecordingView(store: store)
        case .transcribing(let progress):
            TranscribingView(progress: progress)
        case .idle, .completed, .permissionDenied, .recordingFailed, .saveFailed:
            IdleRecordView(store: store)
        }
    }
}
