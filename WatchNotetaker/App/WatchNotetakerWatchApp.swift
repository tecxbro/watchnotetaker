import SwiftUI

@main
struct WatchNotetakerWatchApp: App {
    @StateObject private var store = NotetakerDemoStore()

    var body: some Scene {
        WindowGroup {
            RootWatchView(store: store)
        }
    }
}
