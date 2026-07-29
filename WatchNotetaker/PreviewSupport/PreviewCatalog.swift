import SwiftUI

enum PreviewCatalog {
    @MainActor
    static func store(
        state: NotetakerState,
        elapsed: TimeInterval = 446,
        today: TodaySummary = PreviewData.today,
        people: [PersonSummary] = PreviewData.people
    ) -> NotetakerDemoStore {
        NotetakerDemoStore(
            state: state,
            elapsedTime: elapsed,
            today: today,
            people: people
        )
    }
}

struct IdlePreview: PreviewProvider {
    static var previews: some View {
        IdleRecordView(store: PreviewCatalog.store(state: .idle, elapsed: 0))
            .previewDisplayName("Idle")
        IdleRecordView(store: PreviewCatalog.store(state: .starting, elapsed: 0))
            .previewDisplayName("Starting")
    }
}

struct RecordingPreview: PreviewProvider {
    static var previews: some View {
        RecordingView(store: PreviewCatalog.store(state: .recording))
            .previewDisplayName("Recording")
        RecordingView(store: PreviewCatalog.store(state: .paused))
            .previewDisplayName("Paused")
        RecordingView(store: PreviewCatalog.store(state: .recording))
            .environment(\.isLuminanceReduced, true)
            .previewDisplayName("Always On")
    }
}

struct ProcessingPreview: PreviewProvider {
    static var previews: some View {
        TranscribingView(progress: 0).previewDisplayName("Transcribing 0%")
        TranscribingView(progress: 0.5).previewDisplayName("Transcribing 50%")
        TranscribingView(progress: 1).previewDisplayName("Transcribing 100%")
        CompletedConversationView(conversation: PreviewData.conversation, onDone: {})
            .previewDisplayName("Completed")
    }
}

struct TodayPeoplePreview: PreviewProvider {
    static var previews: some View {
        TodayView(summary: PreviewData.today).previewDisplayName("Today")
        TodayView(summary: PreviewData.emptyToday).previewDisplayName("Today empty")
        PeopleView(people: PreviewData.people).previewDisplayName("People")
        PeopleView(people: PreviewData.emptyPeople).previewDisplayName("People empty")
        PeopleView(people: PreviewData.people.filter { $0.kind == .unknown })
            .previewDisplayName("Unknown person")
    }
}

struct FailurePreview: PreviewProvider {
    static var previews: some View {
        PermissionDeniedView(onRetry: {}).previewDisplayName("Permission denied")
        FailureView(kind: .recording, onRetry: {}).previewDisplayName("Recording failure")
        FailureView(kind: .save, onRetry: {}).previewDisplayName("Save failure")
        RootWatchView(store: PreviewCatalog.store(state: .idle, elapsed: 0))
            .previewDisplayName("Root idle")
        TodayView(summary: PreviewData.today)
            .environment(\.sizeCategory, .accessibilityExtraExtraLarge)
            .previewDisplayName("Large accessibility text")
    }
}
