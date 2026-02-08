import Foundation

enum TimePhase: String, CaseIterable, Codable, Identifiable {
    case morning
    case midday
    case evening
    case night

    var id: String { rawValue }

    static func current(at date: Date = .now) -> TimePhase {
        let hour = Calendar.current.component(.hour, from: date)
        switch hour {
        case 5..<11:  return .morning
        case 11..<17: return .midday
        case 17..<22: return .evening
        default:      return .night
        }
    }

    var greeting: String {
        switch self {
        case .morning: return "Good Morning"
        case .midday:  return "Good Afternoon"
        case .evening: return "Good Evening"
        case .night:   return "Good Night"
        }
    }

    var subtitle: String {
        switch self {
        case .morning: return "Catch up on news & weather"
        case .midday:  return "Stay productive"
        case .evening: return "Wind down & enjoy"
        case .night:   return "Essential services only"
        }
    }

    var iconName: String {
        switch self {
        case .morning: return "sunrise.fill"
        case .midday:  return "sun.max.fill"
        case .evening: return "sunset.fill"
        case .night:   return "moon.stars.fill"
        }
    }

    var hourRange: Range<Int> {
        switch self {
        case .morning: return 5..<11
        case .midday:  return 11..<17
        case .evening: return 17..<22
        case .night:   return 22..<29 // wraps past midnight
        }
    }
}
