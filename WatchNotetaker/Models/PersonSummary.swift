import Foundation
import SwiftUI

struct PersonSummary: Equatable, Identifiable, Hashable {
    enum Kind: Equatable, Hashable {
        case known
        case unknown
    }

    let id: UUID
    let name: String
    let initial: String
    let kind: Kind
    let avatarColorToken: AvatarColorToken

    enum AvatarColorToken: String, Equatable, Hashable {
        case celine
        case alex
        case unknown

        var color: Color {
            switch self {
            case .celine: return WatchColors.avatarCeline
            case .alex: return WatchColors.avatarAlex
            case .unknown: return WatchColors.avatarUnknown
            }
        }
    }
}
