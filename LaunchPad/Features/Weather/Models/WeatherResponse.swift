import Foundation

struct WeatherResponse: Codable {
    let main: MainWeather
    let weather: [WeatherInfo]
    let wind: WindInfo
    let name: String
    let sys: SysInfo?

    struct MainWeather: Codable {
        let temp: Double
        let feelsLike: Double
        let humidity: Int
        let tempMin: Double
        let tempMax: Double
    }

    struct WeatherInfo: Codable {
        let id: Int
        let main: String
        let description: String
        let icon: String
    }

    struct WindInfo: Codable {
        let speed: Double
    }

    struct SysInfo: Codable {
        let sunrise: TimeInterval?
        let sunset: TimeInterval?
    }
}

struct ForecastResponse: Codable {
    let list: [ForecastItem]

    struct ForecastItem: Codable, Identifiable {
        let dt: TimeInterval
        let main: WeatherResponse.MainWeather
        let weather: [WeatherResponse.WeatherInfo]

        var id: TimeInterval { dt }

        var date: Date { Date(timeIntervalSince1970: dt) }
    }
}
