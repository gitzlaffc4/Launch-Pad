import Foundation
import SwiftData

@Model
final class RSSFeed {
    var id: UUID
    var title: String
    var urlString: String
    var dateAdded: Date

    init(title: String, urlString: String) {
        self.id = UUID()
        self.title = title
        self.urlString = urlString
        self.dateAdded = .now
    }
}
