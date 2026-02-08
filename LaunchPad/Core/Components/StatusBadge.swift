import SwiftUI

enum ServiceHealth: String {
    case up
    case down
    case unknown

    var color: Color {
        switch self {
        case .up: return .green
        case .down: return .red
        case .unknown: return .yellow
        }
    }

    var label: String {
        switch self {
        case .up: return "Online"
        case .down: return "Offline"
        case .unknown: return "Checking..."
        }
    }
}

struct StatusBadge: View {
    let health: ServiceHealth

    var body: some View {
        HStack(spacing: 6) {
            Circle()
                .fill(health.color)
                .frame(width: 8, height: 8)

            Text(health.label)
                .font(Theme.captionFont)
                .foregroundStyle(health.color)
        }
    }
}
