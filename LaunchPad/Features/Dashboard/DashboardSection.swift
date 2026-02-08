import Foundation

enum DashboardSection: String, CaseIterable, Identifiable {
    case weather
    case newsFeed
    case appGrid
    case monitoring
    case mediaApps
    case quickLinks

    var id: String { rawValue }

    var title: String {
        switch self {
        case .weather: return "Weather"
        case .newsFeed: return "News Feed"
        case .appGrid: return "Apps"
        case .monitoring: return "Service Status"
        case .mediaApps: return "Media"
        case .quickLinks: return "Quick Links"
        }
    }

    /// Defines which sections appear in each time phase and their order
    static func sections(for phase: TimePhase) -> [DashboardSection] {
        switch phase {
        case .morning:
            return [.weather, .newsFeed, .appGrid, .monitoring]
        case .midday:
            return [.appGrid, .monitoring, .newsFeed, .weather]
        case .evening:
            return [.mediaApps, .appGrid, .monitoring, .weather]
        case .night:
            return [.monitoring]
        }
    }
}
