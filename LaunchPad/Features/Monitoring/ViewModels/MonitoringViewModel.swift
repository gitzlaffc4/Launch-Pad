import Foundation
import SwiftUI

@Observable
final class MonitoringViewModel {
    var statuses: [ServiceStatus] = []
    var isLoading = false
    private var monitorTask: Task<Void, Never>?

    var onlineCount: Int {
        statuses.filter { $0.health == .up }.count
    }

    var totalCount: Int {
        statuses.count
    }

    func checkServices(apps: [HomelabApp]) async {
        isLoading = true

        // Initialize statuses from apps
        statuses = apps.compactMap { app in
            guard app.url != nil else { return nil }
            return ServiceStatus(app: app)
        }

        // Check each service concurrently
        await withTaskGroup(of: (UUID, Bool, Int).self) { group in
            for status in statuses {
                group.addTask {
                    let result = await HTTPClient.shared.head(status.url)
                    return (status.id, result.isReachable, result.latencyMs)
                }
            }

            for await (id, isReachable, latencyMs) in group {
                if let index = statuses.firstIndex(where: { $0.id == id }) {
                    statuses[index].health = isReachable ? .up : .down
                    statuses[index].latencyMs = latencyMs
                    statuses[index].lastChecked = .now
                }
            }
        }

        isLoading = false
    }

    func startMonitoring(apps: [HomelabApp], interval: TimeInterval = 60) {
        monitorTask?.cancel()
        monitorTask = Task {
            while !Task.isCancelled {
                await checkServices(apps: apps)
                try? await Task.sleep(for: .seconds(interval))
            }
        }
    }

    func stopMonitoring() {
        monitorTask?.cancel()
        monitorTask = nil
    }
}
