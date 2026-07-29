import SwiftUI

enum WatchColors {
    /// Canvas / idle beige from Figma (`Screen/01`).
    static let canvas = Color(red: 0.914, green: 0.875, blue: 0.765) // #e9dfc3-adjacent idle wash
    /// Soft beige foundation swatch.
    static let beige = Color(red: 0.914, green: 0.875, blue: 0.765) // #e9dfc3
    /// Recording sage (`#b8c867`).
    static let sage = Color(red: 0.722, green: 0.784, blue: 0.404)
    /// Always On moss (`#252d20`).
    static let moss = Color(red: 0.145, green: 0.176, blue: 0.125)
    /// Near-black ink (`#15150f`).
    static let ink = Color(red: 0.082, green: 0.082, blue: 0.059)
    /// Cream (`#f8f2e2`).
    static let cream = Color(red: 0.973, green: 0.949, blue: 0.886)
    /// Muted recording accent for AOD dot / mic tint.
    static let recordingAccent = Color(red: 0.820, green: 0.420, blue: 0.275)
    /// Active recording fill (`#b8c867`).
    static let recordingBackground = sage
    static let recordingBackgroundEnd = sage
    static let contentPrimary = ink
    static let contentSecondary = Color(red: 0.427, green: 0.416, blue: 0.376) // #6d6a60
    static let contentOnInk = cream
    static let contentSecondaryOnInk = Color(red: 0.659, green: 0.667, blue: 0.620) // #a8aa9e
    static let glassTint = cream.opacity(0.55)
    static let followUpAccent = sage // #b8c867
    static let peopleAccent = Color(red: 0.843, green: 0.651, blue: 0.416) // #d7a66a
    static let avatarCeline = Color(red: 0.722, green: 0.784, blue: 0.404)
    static let avatarAlex = Color(red: 0.843, green: 0.651, blue: 0.416)
    static let avatarUnknown = Color(red: 0.420, green: 0.430, blue: 0.400)
    static let progressRing = Color(red: 0.396, green: 0.447, blue: 0.231) // olive segments
    static let savedDisc = Color(red: 0.757, green: 0.827, blue: 0.510) // ~#c1d382
    static let savedFollowUps = Color(red: 0.396, green: 0.447, blue: 0.231) // #65723b
    static let lightCard = Color.white.opacity(0.58)
    static let darkCard = Color(red: 0.141, green: 0.149, blue: 0.125) // #242620
    static let statusPill = Color(red: 0.082, green: 0.082, blue: 0.059).opacity(0.94)
    static let idleRecordOuter = cream
}
