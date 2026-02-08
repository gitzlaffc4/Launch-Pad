import SwiftUI

struct RSSArticleRow: View {
    let article: RSSItem

    var body: some View {
        Link(destination: article.url ?? URL(string: "about:blank")!) {
            VStack(alignment: .leading, spacing: 6) {
                Text(article.title)
                    .font(Theme.bodyFont)
                    .foregroundStyle(.white)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)

                if !article.description.isEmpty {
                    Text(article.description)
                        .font(Theme.captionFont)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                }

                HStack {
                    Text(article.feedTitle)
                        .font(.caption2)
                        .foregroundStyle(.tertiary)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(.ultraThinMaterial)
                        .clipShape(Capsule())

                    if let date = article.pubDate {
                        Text(date.timeAgo)
                            .font(.caption2)
                            .foregroundStyle(.tertiary)
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .contentShape(Rectangle())
        }
    }
}
