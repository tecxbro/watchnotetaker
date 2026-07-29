import Foundation

enum PreviewData {
    static let conversationID = UUID(uuidString: "00000000-0000-0000-0000-000000000001")!
    static let celineID = UUID(uuidString: "00000000-0000-0000-0000-000000000011")!
    static let alexID = UUID(uuidString: "00000000-0000-0000-0000-000000000012")!
    static let unknownID = UUID(uuidString: "00000000-0000-0000-0000-000000000013")!

    static let conversation = ConversationSummary(
        id: conversationID,
        personName: "Celine",
        meetingTitle: "Coffee catch up",
        duration: 24 * 60,
        primaryMemory: "You said you’ll send the Watch prototype.",
        followUp: "Send Celine the prototype.",
        memoriesCount: 3,
        followUpsCount: 2
    )

    static let today = TodaySummary(
        date: {
            var components = DateComponents()
            components.calendar = Calendar(identifier: .gregorian)
            components.year = 2026
            components.month = 7
            components.day = 28
            return components.date ?? Date(timeIntervalSince1970: 1_785_225_600)
        }(),
        memoriesSaved: 6,
        followUpsReady: 2,
        peopleRemembered: 3
    )

    static let emptyToday = TodaySummary(
        date: today.date,
        memoriesSaved: 0,
        followUpsReady: 0,
        peopleRemembered: 0
    )

    static let people: [PersonSummary] = [
        PersonSummary(
            id: celineID,
            name: "Celine",
            initial: "C",
            kind: .known,
            avatarColorToken: .celine
        ),
        PersonSummary(
            id: alexID,
            name: "Alex",
            initial: "A",
            kind: .known,
            avatarColorToken: .alex
        ),
        PersonSummary(
            id: unknownID,
            name: "Unknown",
            initial: "?",
            kind: .unknown,
            avatarColorToken: .unknown
        )
    ]

    static let emptyPeople: [PersonSummary] = []
}
