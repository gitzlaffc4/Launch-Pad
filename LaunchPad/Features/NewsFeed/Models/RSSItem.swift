import Foundation

struct RSSItem: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let link: String
    let pubDate: Date?
    let feedTitle: String

    var url: URL? { URL(string: link) }
}
