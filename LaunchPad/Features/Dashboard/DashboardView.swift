import SwiftUI
import SwiftData

struct DashboardView: View {
    @Environment(TimePhaseManager.self) private var phaseManager
    @State private var showSettings = false

    var body: some View {
        let phase = phaseManager.currentPhase
        let theme = PhaseTheme.theme(for: phase)

        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Header
                    headerView(phase: phase, theme: theme)

                    // Phase-driven content sections
                    ForEach(DashboardSection.sections(for: phase)) { section in
                        sectionView(for: section, phase: phase)
                            .transition(.asymmetric(
                                insertion: .move(edge: .trailing).combined(with: .opacity),
                                removal: .move(edge: .leading).combined(with: .opacity)
                            ))
                    }
                }
                .padding(.horizontal, Theme.paddingMedium)
                .padding(.bottom, Theme.paddingLarge)
            }
            .background(
                LinearGradient(
                    colors: theme.backgroundGradient,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
            )
            .animation(.easeInOut(duration: 0.8), value: phase)
            .navigationTitle("")
            .toolbar {
                ToolbarItem(placement: .automatic) {
                    Button {
                        showSettings = true
                    } label: {
                        Image(systemName: "gear")
                            .foregroundStyle(.white.opacity(0.8))
                    }
                }
            }
            .sheet(isPresented: $showSettings) {
                SettingsView()
            }
        }
    }

    private func headerView(phase: TimePhase, theme: PhaseTheme) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 12) {
                Image(systemName: phase.iconName)
                    .font(.system(size: 28))
                    .symbolRenderingMode(.multicolor)

                VStack(alignment: .leading, spacing: 2) {
                    Text(phase.greeting)
                        .font(Theme.titleFont)
                        .foregroundStyle(.white)

                    Text(phase.subtitle)
                        .font(Theme.bodyFont)
                        .foregroundStyle(theme.secondaryText)
                }
            }

            // Phase indicator dots
            HStack(spacing: 8) {
                ForEach(TimePhase.allCases) { p in
                    Capsule()
                        .fill(p == phase ? theme.accentColor : .white.opacity(0.2))
                        .frame(width: p == phase ? 24 : 8, height: 4)
                }
            }
            .padding(.top, 4)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, 8)
    }

    @ViewBuilder
    private func sectionView(for section: DashboardSection, phase: TimePhase) -> some View {
        switch section {
        case .weather:
            WeatherWidgetView()
        case .newsFeed:
            NewsFeedView()
        case .appGrid:
            AppGridView()
        case .monitoring:
            ServiceStatusView()
        case .mediaApps:
            AppGridView(category: .media)
        case .quickLinks:
            AppGridView()
        }
    }
}
