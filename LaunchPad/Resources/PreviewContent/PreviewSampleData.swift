import SwiftData
import Foundation

@MainActor
let previewContainer: ModelContainer = {
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(
            for: HomelabApp.self, RSSFeed.self,
            configurations: config
        )

        // Sample homelab apps
        let sampleApps: [(String, String, String, AppCategory)] = [
            ("Portainer", "https://portainer.local:9443", "cpu", .monitoring),
            ("Proxmox", "https://proxmox.local:8006", "server.rack", .monitoring),
            ("Home Assistant", "http://homeassistant.local:8123", "homekit", .automation),
            ("Plex", "http://plex.local:32400", "play.rectangle.fill", .media),
            ("Jellyfin", "http://jellyfin.local:8096", "film", .media),
            ("Grafana", "http://grafana.local:3000", "chart.line.uptrend.xyaxis", .monitoring),
            ("Pi-hole", "http://pihole.local/admin", "shield.checkered", .networking),
            ("Nginx PM", "http://npm.local:81", "network", .networking),
        ]

        for (index, app) in sampleApps.enumerated() {
            let homelabApp = HomelabApp(
                name: app.0,
                urlString: app.1,
                iconName: app.2,
                category: app.3,
                sortOrder: index
            )
            container.mainContext.insert(homelabApp)
        }

        // Sample RSS feeds
        let sampleFeeds = [
            ("Hacker News", "https://hnrss.org/frontpage"),
            ("Ars Technica", "https://feeds.arstechnica.com/arstechnica/index"),
        ]

        for feed in sampleFeeds {
            container.mainContext.insert(RSSFeed(title: feed.0, urlString: feed.1))
        }

        return container
    } catch {
        fatalError("Failed to create preview container: \(error)")
    }
}()
