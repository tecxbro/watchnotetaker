import Foundation
import Combine
#if os(watchOS)
import WatchKit
#endif

@MainActor
final class NotetakerDemoStore: ObservableObject {
    @Published var state: NotetakerState
    @Published var elapsedTime: TimeInterval
    @Published var selectedConversation: ConversationSummary?
    @Published var today: TodaySummary
    @Published var people: [PersonSummary]

    private var recordingStartedAt: Date?
    private var accumulatedBeforePause: TimeInterval
    private var startingTask: Task<Void, Never>?
    private var transcribingTask: Task<Void, Never>?
    private let recordingController: RecordingControlling
    private let completedConversation: ConversationSummary

    init(
        state: NotetakerState = .idle,
        elapsedTime: TimeInterval = 0,
        today: TodaySummary = PreviewData.today,
        people: [PersonSummary] = PreviewData.people,
        completedConversation: ConversationSummary = PreviewData.conversation,
        recordingController: RecordingControlling? = nil
    ) {
        self.state = state
        self.elapsedTime = elapsedTime
        self.today = today
        self.people = people
        self.selectedConversation = nil
        self.accumulatedBeforePause = elapsedTime
        self.completedConversation = completedConversation
        self.recordingController = recordingController ?? DemoRecordingController()
    }

    var formattedElapsedTime: String {
        Self.formatElapsed(elapsedTime)
    }

    var isPaused: Bool {
        if case .paused = state { return true }
        return false
    }

    var isRecordingLike: Bool {
        switch state {
        case .recording, .paused, .starting:
            return true
        case .idle, .transcribing, .completed, .permissionDenied, .recordingFailed, .saveFailed:
            return false
        }
    }

    func tick(now: Date = .now) {
        guard case .recording = state, let recordingStartedAt else { return }
        elapsedTime = accumulatedBeforePause + now.timeIntervalSince(recordingStartedAt)
    }

    func startRecording() {
        guard case .idle = state else { return }
        cancelTasks()
        state = .starting
        elapsedTime = 0
        accumulatedBeforePause = 0
        recordingStartedAt = nil
        playHaptic(.start)

        startingTask = Task { [weak self] in
            try? await Task.sleep(nanoseconds: UInt64(WatchMotion.startingDuration * 1_000_000_000))
            guard let self, !Task.isCancelled else { return }
            try? await self.recordingController.start()
            self.state = .recording
            self.recordingStartedAt = .now
            self.accumulatedBeforePause = 0
            self.elapsedTime = 0
        }
    }

    func togglePause() {
        switch state {
        case .recording:
            pauseRecording()
        case .paused:
            resumeRecording()
        case .idle, .starting, .transcribing, .completed, .permissionDenied, .recordingFailed, .saveFailed:
            break
        }
    }

    func pauseRecording() {
        guard case .recording = state else { return }
        tick()
        accumulatedBeforePause = elapsedTime
        recordingStartedAt = nil
        state = .paused
        playHaptic(.click)
        Task { try? await recordingController.pause() }
    }

    func resumeRecording() {
        guard case .paused = state else { return }
        recordingStartedAt = .now
        state = .recording
        playHaptic(.click)
        Task { try? await recordingController.resume() }
    }

    func finishRecording() {
        switch state {
        case .recording, .paused:
            break
        case .idle, .starting, .transcribing, .completed, .permissionDenied, .recordingFailed, .saveFailed:
            return
        }
        tick()
        recordingStartedAt = nil
        cancelTasks()
        state = .transcribing(progress: 0)
        playHaptic(.success)
        Task { try? await recordingController.stop() }
        beginTranscribing()
    }

    func resetToIdle() {
        cancelTasks()
        state = .idle
        elapsedTime = 0
        accumulatedBeforePause = 0
        recordingStartedAt = nil
        selectedConversation = nil
    }

    func presentPermissionDenied() {
        cancelTasks()
        state = .permissionDenied
        playHaptic(.failure)
    }

    func presentRecordingFailed() {
        cancelTasks()
        state = .recordingFailed
        playHaptic(.failure)
    }

    func presentSaveFailed() {
        cancelTasks()
        state = .saveFailed
        playHaptic(.failure)
    }

    func recoverFromFailure() {
        resetToIdle()
    }

    func selectConversation(_ conversation: ConversationSummary?) {
        selectedConversation = conversation
    }

    private func beginTranscribing() {
        transcribingTask = Task { [weak self] in
            let steps = 28
            let total = WatchMotion.transcribingDuration
            for step in 1...steps {
                try? await Task.sleep(nanoseconds: UInt64((total / Double(steps)) * 1_000_000_000))
                guard let self, !Task.isCancelled else { return }
                let progress = Double(step) / Double(steps)
                self.state = .transcribing(progress: progress)
            }
            guard let self, !Task.isCancelled else { return }
            let summary = self.completedConversation
            self.selectedConversation = summary
            self.state = .completed(summary)
            self.playHaptic(.success)
        }
    }

    private func cancelTasks() {
        startingTask?.cancel()
        startingTask = nil
        transcribingTask?.cancel()
        transcribingTask = nil
    }

    private enum HapticKind {
        case start
        case click
        case success
        case failure
    }

    private func playHaptic(_ kind: HapticKind) {
        #if os(watchOS)
        let device = WKInterfaceDevice.current()
        switch kind {
        case .start:
            device.play(.start)
        case .click:
            device.play(.click)
        case .success:
            device.play(.success)
        case .failure:
            device.play(.failure)
        }
        #endif
    }

    static func formatElapsed(_ interval: TimeInterval) -> String {
        let total = max(0, Int(interval.rounded(.down)))
        let hours = total / 3600
        let minutes = (total % 3600) / 60
        let seconds = total % 60
        return String(format: "%d:%02d:%02d", hours, minutes, seconds)
    }
}
