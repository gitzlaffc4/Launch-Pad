import SwiftUI
import SwiftData

struct AppManagementView: View {
    @Query(sort: \HomelabApp.sortOrder) private var apps: [HomelabApp]
    @Environment(\.modelContext) private var modelContext
    @State private var showAddApp = false
    @State private var editingApp: HomelabApp?

    var body: some View {
        List {
            if apps.isEmpty {
                ContentUnavailableView(
                    "No Apps",
                    systemImage: "server.rack",
                    description: Text("Add your homelab apps to get started")
                )
            } else {
                ForEach(apps, id: \.id) { app in
                    Button {
                        editingApp = app
                    } label: {
                        HStack(spacing: 12) {
                            Image(systemName: app.iconName)
                                .font(.title3)
                                .frame(width: 32, height: 32)
                                .background(Color.accentColor.opacity(0.15))
                                .clipShape(RoundedRectangle(cornerRadius: 6))

                            VStack(alignment: .leading, spacing: 2) {
                                Text(app.name)
                                    .font(Theme.bodyFont)

                                Text(app.urlString)
                                    .font(Theme.captionFont)
                                    .foregroundStyle(.secondary)
                                    .lineLimit(1)
                            }

                            Spacer()

                            Text(app.category.displayName)
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 2)
                                .background(.ultraThinMaterial)
                                .clipShape(Capsule())
                        }
                    }
                    .buttonStyle(.plain)
                }
                .onDelete(perform: deleteApps)
            }
        }
        .navigationTitle("Manage Apps")
        .toolbar {
            ToolbarItem(placement: .automatic) {
                Button {
                    showAddApp = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showAddApp) {
            AddAppSheet()
        }
        .sheet(item: $editingApp) { app in
            AddAppSheet(editingApp: app)
        }
    }

    private func deleteApps(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(apps[index])
        }
    }
}
