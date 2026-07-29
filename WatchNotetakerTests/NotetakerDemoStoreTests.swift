import XCTest
@testable import WatchNotetakerWatchApp

@MainActor
final class NotetakerDemoStoreTests: XCTestCase {
    func testIdleToStarting() {
        let store = NotetakerDemoStore()
        store.startRecording()
        XCTAssertEqual(store.state, .starting)
    }

    func testStartingToRecording() async {
        let store = NotetakerDemoStore()
        store.startRecording()
        try? await Task.sleep(nanoseconds: 550_000_000)
        XCTAssertEqual(store.state, .recording)
    }

    func testRecordingToPausedAndResume() async {
        let store = NotetakerDemoStore()
        store.startRecording()
        try? await Task.sleep(nanoseconds: 550_000_000)
        store.pauseRecording()
        XCTAssertEqual(store.state, .paused)
        let pausedElapsed = store.elapsedTime
        try? await Task.sleep(nanoseconds: 200_000_000)
        XCTAssertEqual(store.elapsedTime, pausedElapsed, accuracy: 0.05)
        store.resumeRecording()
        XCTAssertEqual(store.state, .recording)
    }

    func testRecordingToTranscribingToCompleted() async {
        let store = NotetakerDemoStore()
        store.startRecording()
        try? await Task.sleep(nanoseconds: 550_000_000)
        store.finishRecording()
        guard case .transcribing = store.state else {
            return XCTFail("Expected transcribing state")
        }
        try? await Task.sleep(nanoseconds: 3_200_000_000)
        guard case .completed(let summary) = store.state else {
            return XCTFail("Expected completed state")
        }
        XCTAssertEqual(summary.personName, "Celine")
        XCTAssertEqual(summary.id, PreviewData.conversationID)
    }

    func testTimerDoesNotAccumulateWhilePaused() async {
        let store = NotetakerDemoStore(state: .recording, elapsedTime: 10)
        store.pauseRecording()
        let before = store.elapsedTime
        store.tick(now: Date().addingTimeInterval(30))
        XCTAssertEqual(store.elapsedTime, before, accuracy: 0.01)
    }

    func testResetReturnsToIdle() {
        let store = NotetakerDemoStore(state: .recordingFailed, elapsedTime: 12)
        store.resetToIdle()
        XCTAssertEqual(store.state, .idle)
        XCTAssertEqual(store.elapsedTime, 0)
    }

    func testFailureStatesCanRecover() {
        let store = NotetakerDemoStore(state: .permissionDenied)
        store.recoverFromFailure()
        XCTAssertEqual(store.state, .idle)

        store.presentRecordingFailed()
        XCTAssertEqual(store.state, .recordingFailed)
        store.recoverFromFailure()
        XCTAssertEqual(store.state, .idle)

        store.presentSaveFailed()
        XCTAssertEqual(store.state, .saveFailed)
        store.recoverFromFailure()
        XCTAssertEqual(store.state, .idle)
    }

    func testMockDataIsStable() {
        XCTAssertEqual(PreviewData.conversation.personName, "Celine")
        XCTAssertEqual(PreviewData.today.memoriesSaved, 6)
        XCTAssertEqual(PreviewData.people.count, 3)
        XCTAssertEqual(PreviewData.people.last?.kind, .unknown)
        XCTAssertEqual(
            NotetakerDemoStore.formatElapsed(446),
            "0:07:26"
        )
    }

    func testPausedToRecordingViaToggle() async {
        let store = NotetakerDemoStore()
        store.startRecording()
        try? await Task.sleep(nanoseconds: 550_000_000)
        store.togglePause()
        XCTAssertEqual(store.state, .paused)
        store.togglePause()
        XCTAssertEqual(store.state, .recording)
    }
}
