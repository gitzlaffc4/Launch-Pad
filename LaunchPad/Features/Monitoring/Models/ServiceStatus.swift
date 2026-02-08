import Foundation

struct ServiceStatus: Identifiable {
    let id: UUID
    let name: String
    let url: URL
    var health: ServiceHealth
    var latencyMs: Int
    var lastChecked: Date

    init(app: HomelabApp) {
        self.id = app.id
        self.name = app.name
        self.url = app.url ?? URL(string: "https://localhost")!
        self.health = .unknown
        self.latencyMs = -1
        self.lastChecked = .now
    }
}
