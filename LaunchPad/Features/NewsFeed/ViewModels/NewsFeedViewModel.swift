import Foundation
import SwiftUI

@Observable
final class NewsFeedViewModel {
    var articles: [RSSItem] = []
    var isLoading = false
    var errorMessage: String?

    private let client = HTTPClient.shared
    private let parser = RSSParser()

    func fetchFeeds(from feeds: [RSSFeed]) async {
        isLoading = true
        errorMessage = nil

        var allArticles: [RSSItem] = []

        await withTaskGroup(of: [RSSItem].self) { group in
            for feed in feeds {
                guard let url = URL(string: feed.urlString) else { continue }
                group.addTask { [parser] in
                    do {
                        let data = try await HTTPClient.shared.getData(from: url)
                        return parser.parse(data: data, feedName: feed.title)
                    } catch {
                        return []
                    }
                }
            }

            for await items in group {
                allArticles.append(contentsOf: items)
            }
        }

        // Sort by date, newest first
        articles = allArticles.sorted { ($0.pubDate ?? .distantPast) > ($1.pubDate ?? .distantPast) }

        if articles.isEmpty && !feeds.isEmpty {
            errorMessage = "No articles loaded. Check your feed URLs."
        }

        isLoading = false
    }
}
