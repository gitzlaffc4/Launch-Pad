import Foundation
import SwiftUI

@Observable
final class WeatherViewModel {
    var currentWeather: WeatherResponse?
    var forecast: [ForecastResponse.ForecastItem] = []
    var isLoading = false
    var errorMessage: String?

    private let client = HTTPClient.shared

    var temperatureString: String {
        guard let temp = currentWeather?.main.temp else { return "--" }
        return "\(Int(temp))°"
    }

    var conditionIcon: String {
        guard let weather = currentWeather?.weather.first else { return "questionmark.circle" }
        return WeatherCondition.sfSymbol(for: weather.id, icon: weather.icon)
    }

    var conditionDescription: String {
        currentWeather?.weather.first?.description.capitalized ?? "Unknown"
    }

    var cityName: String {
        currentWeather?.name ?? "Unknown"
    }

    func fetchWeather() async {
        let apiKey = UserDefaults.standard.string(forKey: "weatherAPIKey") ?? ""
        guard !apiKey.isEmpty else {
            errorMessage = "Add your OpenWeatherMap API key in Settings"
            return
        }

        let lat = UserDefaults.standard.double(forKey: "weatherLat")
        let lon = UserDefaults.standard.double(forKey: "weatherLon")

        guard lat != 0 || lon != 0 else {
            errorMessage = "Set your location in Settings"
            return
        }

        isLoading = true
        errorMessage = nil

        do {
            // Current weather
            guard let currentURL = URL(string: "https://api.openweathermap.org/data/2.5/weather?lat=\(lat)&lon=\(lon)&appid=\(apiKey)&units=imperial") else {
                throw APIError.badURL
            }
            currentWeather = try await client.get(currentURL)

            // 5-day forecast
            guard let forecastURL = URL(string: "https://api.openweathermap.org/data/2.5/forecast?lat=\(lat)&lon=\(lon)&appid=\(apiKey)&units=imperial&cnt=8") else {
                throw APIError.badURL
            }
            let forecastResponse: ForecastResponse = try await client.get(forecastURL)
            forecast = forecastResponse.list
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
