import Foundation
import SwiftData

@Model
final class HomelabApp {
    var id: UUID
    var name: String
    var urlString: String
    var iconName: String
    var categoryRaw: String
    var displayPhasesRaw: [String]
    var sortOrder: Int
    var dateAdded: Date

    var category: AppCategory {
        get { AppCategory(rawValue: categoryRaw) ?? .utility }
        set { categoryRaw = newValue.rawValue }
    }

    var displayPhases: Set<TimePhase> {
        get { Set(displayPhasesRaw.compactMap { TimePhase(rawValue: $0) }) }
        set { displayPhasesRaw = newValue.map(\.rawValue) }
    }

    var url: URL? { URL(string: urlString) }

    init(
        name: String,
        urlString: String,
        iconName: String = "server.rack",
        category: AppCategory = .utility,
        displayPhases: Set<TimePhase> = Set(TimePhase.allCases),
        sortOrder: Int = 0
    ) {
        self.id = UUID()
        self.name = name
        self.urlString = urlString
        self.iconName = iconName
        self.categoryRaw = category.rawValue
        self.displayPhasesRaw = displayPhases.map(\.rawValue)
        self.sortOrder = sortOrder
        self.dateAdded = .now
    }
}
