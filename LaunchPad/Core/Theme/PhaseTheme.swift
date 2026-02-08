import SwiftUI

struct PhaseTheme {
    let backgroundGradient: [Color]
    let accentColor: Color
    let cardBackground: Color
    let secondaryText: Color

    static func theme(for phase: TimePhase) -> PhaseTheme {
        switch phase {
        case .morning:
            return PhaseTheme(
                backgroundGradient: [Color(hex: "1a1a2e"), Color(hex: "16213e")],
                accentColor: .orange,
                cardBackground: Color(hex: "1e293b"),
                secondaryText: Color(hex: "94a3b8")
            )
        case .midday:
            return PhaseTheme(
                backgroundGradient: [Color(hex: "0f172a"), Color(hex: "1e293b")],
                accentColor: .blue,
                cardBackground: Color(hex: "1e293b"),
                secondaryText: Color(hex: "94a3b8")
            )
        case .evening:
            return PhaseTheme(
                backgroundGradient: [Color(hex: "1a1a2e"), Color(hex: "2d1b69")],
                accentColor: .purple,
                cardBackground: Color(hex: "2d1b4e"),
                secondaryText: Color(hex: "a78bfa")
            )
        case .night:
            return PhaseTheme(
                backgroundGradient: [Color(hex: "0a0a0a"), Color(hex: "111111")],
                accentColor: Color(hex: "4a4a4a"),
                cardBackground: Color(hex: "1a1a1a"),
                secondaryText: Color(hex: "666666")
            )
        }
    }
}
