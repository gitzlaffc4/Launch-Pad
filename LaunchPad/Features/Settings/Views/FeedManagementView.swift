import SwiftUI
import SwiftData

struct FeedManagementView: View {
    @Query(sort: \RSSFeed.dateAdded) private var feeds: [RSSFeed]
    @Environment(\.modelContext) private var modelContext
    @State private var showAddFeed = false

    var body: some View {
        List {
            if feeds.isEmpty {
                ContentUnavailableView(
                    "No Feeds",
                    systemImage: "newspaper",
                    description: Text("Add RSS feeds to see news on your dashboard")
                )
            } else {
                ForEach(feeds, id: \.id) { feed in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(feed.title)
                            .font(Theme.bodyFont)

                        Text(feed.urlString)
                            .font(Theme.captionFont)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }
                }
                .onDelete(perform: deleteFeeds)
            }
        }
        .navigationTitle("Manage Feeds")
        .toolbar {
            ToolbarItem(placement: .automatic) {
                Button {
                    showAddFeed = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showAddFeed) {
            AddFeedSheet()
        }
    }

    private func deleteFeeds(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(feeds[index])
        }
    }
}
