import SwiftUI
import SwiftData

struct NewsFeedView: View {
    @Query(sort: \RSSFeed.dateAdded) private var feeds: [RSSFeed]
    @State private var viewModel = NewsFeedViewModel()
    @State private var showAddFeed = false
    var limit: Int = 5

    var body: some View {
        CardView {
            VStack(alignment: .leading, spacing: 12) {
                SectionHeader(title: "News", icon: "newspaper.fill") {
                    showAddFeed = true
                }

                if feeds.isEmpty {
                    VStack(spacing: 8) {
                        Image(systemName: "newspaper")
                            .font(.largeTitle)
                            .foregroundStyle(.secondary)
                        Text("No feeds configured")
                            .font(Theme.bodyFont)
                            .foregroundStyle(.secondary)
                        Button("Add Feed") { showAddFeed = true }
                            .buttonStyle(.bordered)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                } else if viewModel.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.vertical, 8)
                } else if let error = viewModel.errorMessage {
                    Label(error, systemImage: "exclamationmark.triangle")
                        .font(Theme.captionFont)
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(Array(viewModel.articles.prefix(limit))) { article in
                        RSSArticleRow(article: article)

                        if article.id != viewModel.articles.prefix(limit).last?.id {
                            Divider().opacity(0.3)
                        }
                    }
                }
            }
        }
        .task {
            await viewModel.fetchFeeds(from: feeds)
        }
        .refreshable {
            await viewModel.fetchFeeds(from: feeds)
        }
        .sheet(isPresented: $showAddFeed) {
            AddFeedSheet()
        }
        .onChange(of: feeds.count) {
            Task { await viewModel.fetchFeeds(from: feeds) }
        }
    }
}
