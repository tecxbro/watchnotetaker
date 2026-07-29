import Foundation

enum NotetakerState: Equatable {
    case idle
    case starting
    case recording
    case paused
    case transcribing(progress: Double)
    case completed(ConversationSummary)
    case permissionDenied
    case recordingFailed
    case saveFailed

    var isActivelyCapturing: Bool {
        switch self {
        case .starting, .recording, .paused, .transcribing:
            return true
        case .idle, .completed, .permissionDenied, .recordingFailed, .saveFailed:
            return false
        }
    }

    var allowsSecondaryNavigation: Bool {
        switch self {
        case .idle, .completed, .permissionDenied, .recordingFailed, .saveFailed:
            return true
        case .starting, .recording, .paused, .transcribing:
            return false
        }
    }
}
