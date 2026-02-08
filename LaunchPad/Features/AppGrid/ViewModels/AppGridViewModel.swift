import Foundation
import SwiftUI

@Observable
final class AppGridViewModel {
    var searchText = ""

    func filteredApps(_ apps: [HomelabApp], phase: TimePhase, category: AppCategory? = nil) -> [HomelabApp] {
        var filtered = apps.filter { app in
            app.displayPhases.contains(phase)
        }

        if let category {
            filtered = filtered.filter { $0.category == category }
        }

        if !searchText.isEmpty {
            filtered = filtered.filter {
                $0.name.localizedCaseInsensitiveContains(searchText)
            }
        }

        return filtered.sorted { $0.sortOrder < $1.sortOrder }
    }
}
