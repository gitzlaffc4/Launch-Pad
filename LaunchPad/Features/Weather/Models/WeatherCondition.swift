import Foundation

enum WeatherCondition {
    /// Maps OpenWeatherMap condition codes to SF Symbols
    static func sfSymbol(for conditionId: Int, icon: String) -> String {
        let isNight = icon.hasSuffix("n")

        switch conditionId {
        // Thunderstorm
        case 200...232:
            return "cloud.bolt.rain.fill"
        // Drizzle
        case 300...321:
            return "cloud.drizzle.fill"
        // Rain
        case 500...504:
            return "cloud.rain.fill"
        case 511:
            return "cloud.sleet.fill"
        case 520...531:
            return "cloud.heavyrain.fill"
        // Snow
        case 600...622:
            return "cloud.snow.fill"
        // Atmosphere (fog, mist, haze)
        case 701...781:
            return "cloud.fog.fill"
        // Clear
        case 800:
            return isNight ? "moon.stars.fill" : "sun.max.fill"
        // Clouds
        case 801:
            return isNight ? "cloud.moon.fill" : "cloud.sun.fill"
        case 802:
            return "cloud.fill"
        case 803...804:
            return "smoke.fill"
        default:
            return "questionmark.circle"
        }
    }
}
