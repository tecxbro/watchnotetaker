import Foundation

/// Thin seam for a future real recorder. Demo implementation only.
protocol RecordingControlling: AnyObject {
    func start() async throws
    func pause() async throws
    func resume() async throws
    func stop() async throws
}

enum RecordingControlError: Error, Equatable {
    case unavailable
    case failed
}

@MainActor
final class DemoRecordingController: RecordingControlling {
    func start() async throws {}
    func pause() async throws {}
    func resume() async throws {}
    func stop() async throws {}
}
