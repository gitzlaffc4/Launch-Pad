import SwiftUI
import SwiftData

struct ServiceStatusView: View {
    @Query(sort: \HomelabApp.sortOrder) private var apps: [HomelabApp]
    @State private var viewModel = MonitoringViewModel()

    var body: some View {
        CardView {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    SectionHeader(title: "Services", icon: "waveform.path.ecg")

                    Spacer()

                    if !viewModel.statuses.isEmpty {
                        Text("\(viewModel.onlineCount)/\(viewModel.totalCount) online")
                            .font(Theme.captionFont)
                            .foregroundStyle(.secondary)
                    }
                }

                if apps.isEmpty {
                    Text("Add apps to monitor their status")
                        .font(Theme.captionFont)
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                } else if viewModel.isLoading && viewModel.statuses.isEmpty {
                    ProgressView()
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.vertical, 8)
                } else {
                    ForEach(viewModel.statuses) { status in
                        HStack {
                            Image(systemName: appIcon(for: status))
                                .font(.body)
                                .foregroundStyle(.secondary)
                                .frame(width: 24)

                            Text(status.name)
                                .font(Theme.bodyFont)
                                .foregroundStyle(.white)

                            Spacer()

                            if status.latencyMs > 0 {
                                Text("\(status.latencyMs)ms")
                                    .font(.caption2)
                                    .foregroundStyle(.tertiary)
                            }

                            StatusBadge(health: status.health)
                        }

                        if status.id != viewModel.statuses.last?.id {
                            Divider().opacity(0.3)
                        }
                    }
                }
            }
        }
        .task {
            viewModel.startMonitoring(apps: apps)
        }
        .onDisappear {
            viewModel.stopMonitoring()
        }
    }

    private func appIcon(for status: ServiceStatus) -> String {
        apps.first(where: { $0.id == status.id })?.iconName ?? "server.rack"
    }
}
