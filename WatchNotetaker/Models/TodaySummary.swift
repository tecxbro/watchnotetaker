import Foundation

struct TodaySummary: Equatable {
    let date: Date
    let memoriesSaved: Int
    let followUpsReady: Int
    let peopleRemembered: Int

    var isEmpty: Bool {
        memoriesSaved == 0 && followUpsReady == 0 && peopleRemembered == 0
    }

    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "EEE, MMM d"
        return formatter.string(from: date)
    }
}
