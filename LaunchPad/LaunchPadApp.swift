import SwiftUI
import SwiftData

@main
struct LaunchPadApp: App {
    @State private var phaseManager = TimePhaseManager()

    var body: some Scene {
        WindowGroup {
            DashboardView()
                .environment(phaseManager)
                .preferredColorScheme(.dark)
        }
        .modelContainer(for: [HomelabApp.self, RSSFeed.self])
        #if os(macOS)
        .defaultSize(width: 900, height: 700)
        #endif
    }
}
