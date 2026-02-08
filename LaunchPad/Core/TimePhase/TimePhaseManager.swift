import Foundation
import SwiftUI

@Observable
final class TimePhaseManager {
    private(set) var currentPhase: TimePhase
    private var timer: Timer?

    init() {
        self.currentPhase = TimePhase.current()
        startMonitoring()
    }

    private func startMonitoring() {
        timer = Timer.scheduledTimer(withTimeInterval: 30, repeats: true) { [weak self] _ in
            let newPhase = TimePhase.current()
            if self?.currentPhase != newPhase {
                withAnimation(.easeInOut(duration: 1.0)) {
                    self?.currentPhase = newPhase
                }
            }
        }
    }

    var phaseProgress: Double {
        let hour = Calendar.current.component(.hour, from: .now)
        let minute = Calendar.current.component(.minute, from: .now)
        let totalMinutes = Double(hour * 60 + minute)

        switch currentPhase {
        case .morning: return min(max((totalMinutes - 300) / 360, 0), 1)
        case .midday:  return min(max((totalMinutes - 660) / 360, 0), 1)
        case .evening: return min(max((totalMinutes - 1020) / 300, 0), 1)
        case .night:
            if totalMinutes < 300 {
                return min(max((totalMinutes + 120) / 420, 0), 1)
            } else {
                return min(max((totalMinutes - 1320) / 420, 0), 1)
            }
        }
    }

    deinit {
        timer?.invalidate()
    }
}
