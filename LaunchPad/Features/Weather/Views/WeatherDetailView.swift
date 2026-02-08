import SwiftUI

struct WeatherDetailView: View {
    let viewModel: WeatherViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Current conditions
                    VStack(spacing: 8) {
                        Image(systemName: viewModel.conditionIcon)
                            .font(.system(size: 60))
                            .symbolRenderingMode(.multicolor)

                        Text(viewModel.temperatureString)
                            .font(.system(size: 64, weight: .bold, design: .rounded))

                        Text(viewModel.conditionDescription)
                            .font(Theme.headlineFont)
                            .foregroundStyle(.secondary)

                        Text(viewModel.cityName)
                            .font(Theme.bodyFont)
                            .foregroundStyle(.tertiary)
                    }
                    .padding(.top, 20)

                    // Details grid
                    if let weather = viewModel.currentWeather {
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                            DetailCard(title: "Feels Like", value: "\(Int(weather.main.feelsLike))°", icon: "thermometer")
                            DetailCard(title: "Humidity", value: "\(weather.main.humidity)%", icon: "humidity.fill")
                            DetailCard(title: "Wind", value: "\(Int(weather.wind.speed)) mph", icon: "wind")
                            DetailCard(title: "High / Low", value: "\(Int(weather.main.tempMax))° / \(Int(weather.main.tempMin))°", icon: "thermometer.sun.fill")
                        }
                        .padding(.horizontal)
                    }

                    // Forecast
                    if !viewModel.forecast.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Upcoming")
                                .font(Theme.headlineFont)
                                .padding(.horizontal)

                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    ForEach(viewModel.forecast) { item in
                                        VStack(spacing: 8) {
                                            Text(item.date.shortTime)
                                                .font(Theme.captionFont)
                                                .foregroundStyle(.secondary)

                                            if let weather = item.weather.first {
                                                Image(systemName: WeatherCondition.sfSymbol(for: weather.id, icon: weather.icon))
                                                    .font(.title3)
                                                    .symbolRenderingMode(.multicolor)
                                            }

                                            Text("\(Int(item.main.temp))°")
                                                .font(Theme.headlineFont)
                                        }
                                        .padding(.vertical, 12)
                                        .padding(.horizontal, 8)
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                    }
                }
            }
            .background(Color(.systemBackground))
            .navigationTitle("Weather")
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

private struct DetailCard: View {
    let title: String
    let value: String
    let icon: String

    var body: some View {
        CardView {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.title3)
                    .foregroundStyle(.secondary)

                Text(value)
                    .font(Theme.headlineFont)

                Text(title)
                    .font(Theme.captionFont)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity)
        }
    }
}
