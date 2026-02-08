import SwiftUI
import SwiftData

struct AppGridView: View {
    @Environment(TimePhaseManager.self) private var phaseManager
    @Query(sort: \HomelabApp.sortOrder) private var allApps: [HomelabApp]
    @State private var viewModel = AppGridViewModel()
    @State private var showAddApp = false
    var category: AppCategory? = nil

    private var sectionTitle: String {
        if let category {
            return category.displayName
        }
        return "Apps"
    }

    private var sectionIcon: String {
        if let category {
            return category.iconName
        }
        return "square.grid.2x2.fill"
    }

    var body: some View {
        let theme = PhaseTheme.theme(for: phaseManager.currentPhase)
        let apps = viewModel.filteredApps(allApps, phase: phaseManager.currentPhase, category: category)

        CardView {
            VStack(alignment: .leading, spacing: 12) {
                SectionHeader(title: sectionTitle, icon: sectionIcon) {
                    showAddApp = true
                }

                if apps.isEmpty && allApps.isEmpty {
                    VStack(spacing: 8) {
                        Image(systemName: "server.rack")
                            .font(.largeTitle)
                            .foregroundStyle(.secondary)
                        Text("No apps added yet")
                            .font(Theme.bodyFont)
                            .foregroundStyle(.secondary)
                        Button("Add App") { showAddApp = true }
                            .buttonStyle(.bordered)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                } else if apps.isEmpty {
                    Text("No apps for this time period")
                        .font(Theme.captionFont)
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                } else {
                    GeometryReader { geometry in
                        let columns = Theme.columns(for: geometry.size.width)
                        LazyVGrid(columns: columns, spacing: Theme.gridSpacing) {
                            ForEach(apps, id: \.id) { app in
                                AppTileView(app: app, accentColor: theme.accentColor)
                            }
                        }
                    }
                    .frame(minHeight: estimatedGridHeight(appCount: apps.count))
                }
            }
        }
        .sheet(isPresented: $showAddApp) {
            AddAppSheet()
        }
    }

    private func estimatedGridHeight(appCount: Int) -> CGFloat {
        let rows = ceil(Double(appCount) / 3.0)
        return CGFloat(rows) * 100
    }
}
