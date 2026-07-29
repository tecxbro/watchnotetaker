import Foundation

struct ConversationSummary: Equatable, Identifiable, Hashable {
    let id: UUID
    let personName: String
    let meetingTitle: String
    let duration: TimeInterval
    let primaryMemory: String
    let followUp: String
    let memoriesCount: Int
    let followUpsCount: Int

    var durationMinutesLabel: String {
        let minutes = max(1, Int((duration / 60.0).rounded()))
        return "\(minutes) min"
    }

    var shortMeetingLabel: String {
        "\(meetingTitle) with \(personName)"
    }

    var alwaysOnMeetingLabel: String {
        "Coffee with \(personName)"
    }
}
