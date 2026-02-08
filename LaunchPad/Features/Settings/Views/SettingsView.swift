import SwiftUI
import SwiftData

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = SettingsViewModel()

    var body: some View {
        NavigationStack {
            Form {
                Section("Weather") {
                    SecureField("OpenWeatherMap API Key", text: $viewModel.weatherAPIKey)
                        #if !os(macOS)
                        .textInputAutocapitalization(.never)
                        #endif

                    TextField("City Name (display only)", text: $viewModel.cityName)

                    HStack {
                        TextField("Latitude", text: $viewModel.latitude)
                            #if !os(macOS)
                            .keyboardType(.decimalPad)
                            #endif

                        TextField("Longitude", text: $viewModel.longitude)
                            #if !os(macOS)
                            .keyboardType(.decimalPad)
                            #endif
                    }

                    Text("Get a free API key at openweathermap.org")
                        .font(Theme.captionFont)
                        .foregroundStyle(.secondary)
                }

                Section("Monitoring") {
                    Picker("Check Interval", selection: $viewModel.monitoringInterval) {
                        Text("30 seconds").tag(30.0)
                        Text("1 minute").tag(60.0)
                        Text("5 minutes").tag(300.0)
                        Text("15 minutes").tag(900.0)
                    }
                }

                Section("Data") {
                    NavigationLink("Manage Apps") {
                        AppManagementView()
                    }

                    NavigationLink("Manage Feeds") {
                        FeedManagementView()
                    }
                }

                Section("About") {
                    HStack {
                        Text("Launch Pad")
                        Spacer()
                        Text("v1.0.0")
                            .foregroundStyle(.secondary)
                    }
                    HStack {
                        Text("Platform")
                        Spacer()
                        #if os(macOS)
                        Text("macOS")
                            .foregroundStyle(.secondary)
                        #elseif os(visionOS)
                        Text("visionOS")
                            .foregroundStyle(.secondary)
                        #else
                        Text("iOS / iPadOS")
                            .foregroundStyle(.secondary)
                        #endif
                    }
                }
            }
            .navigationTitle("Settings")
            #if !os(macOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}
