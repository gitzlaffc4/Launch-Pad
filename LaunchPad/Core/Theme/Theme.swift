import SwiftUI

enum Theme {
    // MARK: - Spacing
    static let paddingSmall: CGFloat = 8
    static let paddingMedium: CGFloat = 16
    static let paddingLarge: CGFloat = 24

    // MARK: - Corner Radius
    static let cornerRadiusSmall: CGFloat = 8
    static let cornerRadiusMedium: CGFloat = 12
    static let cornerRadiusLarge: CGFloat = 16

    // MARK: - Fonts
    static let titleFont: Font = .system(.title, design: .rounded, weight: .bold)
    static let headlineFont: Font = .system(.headline, design: .rounded, weight: .semibold)
    static let bodyFont: Font = .system(.body, design: .rounded)
    static let captionFont: Font = .system(.caption, design: .rounded)

    // MARK: - Grid
    static let gridSpacing: CGFloat = 12

    static func columns(for width: CGFloat) -> [GridItem] {
        let count: Int
        if width > 1000 {
            count = 6
        } else if width > 700 {
            count = 4
        } else if width > 400 {
            count = 3
        } else {
            count = 2
        }
        return Array(repeating: GridItem(.flexible(), spacing: gridSpacing), count: count)
    }
}
