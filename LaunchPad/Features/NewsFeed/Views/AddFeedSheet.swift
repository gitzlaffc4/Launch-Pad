import SwiftUI
import SwiftData

struct AddFeedSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @State private var title = ""
    @State private var urlString = ""

    private var isValid: Bool {
        !title.trimmed.isEmpty && !urlString.trimmed.isEmpty && URL(string: urlString) != nil
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Feed Details") {
                    TextField("Feed Name", text: $title)
                        #if !os(macOS)
                        .textInputAutocapitalization(.words)
                        #endif

                    TextField("Feed URL", text: $urlString)
                        #if !os(macOS)
                        .textInputAutocapitalization(.never)
                        .keyboardType(.URL)
                        #endif
                }

                Section {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Popular Feeds")
                            .font(Theme.captionFont)
                            .foregroundStyle(.secondary)

                        Button("Hacker News") {
                            title = "Hacker News"
                            urlString = "https://hnrss.org/frontpage"
                        }
                        Button("Ars Technica") {
                            title = "Ars Technica"
                            urlString = "https://feeds.arstechnica.com/arstechnica/index"
                        }
                        Button("TechCrunch") {
                            title = "TechCrunch"
                            urlString = "https://techcrunch.com/feed/"
                        }
                        Button("The Verge") {
                            title = "The Verge"
                            urlString = "https://www.theverge.com/rss/index.xml"
                        }
                        Button("Self-Hosted Reddit") {
                            title = "r/selfhosted"
                            urlString = "https://www.reddit.com/r/selfhosted/.rss"
                        }
                    }
                }
            }
            .navigationTitle("Add Feed")
            #if !os(macOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        let feed = RSSFeed(title: title.trimmed, urlString: urlString.trimmed)
                        modelContext.insert(feed)
                        dismiss()
                    }
                    .disabled(!isValid)
                }
            }
        }
    }
}
