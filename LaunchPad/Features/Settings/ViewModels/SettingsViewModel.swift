import Foundation
import SwiftUI

@Observable
final class SettingsViewModel {
    var weatherAPIKey: String {
        didSet { UserDefaults.standard.set(weatherAPIKey, forKey: "weatherAPIKey") }
    }

    var latitude: String {
        didSet {
            if let val = Double(latitude) {
                UserDefaults.standard.set(val, forKey: "weatherLat")
            }
        }
    }

    var longitude: String {
        didSet {
            if let val = Double(longitude) {
                UserDefaults.standard.set(val, forKey: "weatherLon")
            }
        }
    }

    var cityName: String {
        didSet { UserDefaults.standard.set(cityName, forKey: "weatherCity") }
    }

    var monitoringInterval: Double {
        didSet { UserDefaults.standard.set(monitoringInterval, forKey: "monitoringInterval") }
    }

    init() {
        self.weatherAPIKey = UserDefaults.standard.string(forKey: "weatherAPIKey") ?? ""
        let lat = UserDefaults.standard.double(forKey: "weatherLat")
        let lon = UserDefaults.standard.double(forKey: "weatherLon")
        self.latitude = lat != 0 ? String(lat) : ""
        self.longitude = lon != 0 ? String(lon) : ""
        self.cityName = UserDefaults.standard.string(forKey: "weatherCity") ?? ""
        self.monitoringInterval = UserDefaults.standard.double(forKey: "monitoringInterval")
        if self.monitoringInterval == 0 { self.monitoringInterval = 60 }
    }
}
