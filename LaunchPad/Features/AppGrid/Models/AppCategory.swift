import Foundation

enum AppCategory: String, CaseIterable, Codable, Identifiable {
    case media
    case monitoring
    case productivity
    case networking
    case security
    case storage
    case automation
    case communication
    case utility

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .media: return "Media"
        case .monitoring: return "Monitoring"
        case .productivity: return "Productivity"
        case .networking: return "Networking"
        case .security: return "Security"
        case .storage: return "Storage"
        case .automation: return "Automation"
        case .communication: return "Communication"
        case .utility: return "Utility"
        }
    }

    var iconName: String {
        switch self {
        case .media: return "play.rectangle.fill"
        case .monitoring: return "chart.line.uptrend.xyaxis"
        case .productivity: return "checklist"
        case .networking: return "network"
        case .security: return "lock.shield.fill"
        case .storage: return "externaldrive.fill"
        case .automation: return "gearshape.2.fill"
        case .communication: return "bubble.left.fill"
        case .utility: return "wrench.and.screwdriver.fill"
        }
    }
}
