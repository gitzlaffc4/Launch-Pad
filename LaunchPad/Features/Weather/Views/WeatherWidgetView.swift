import SwiftUI

struct WeatherWidgetView: View {
    @State private var viewModel = WeatherViewModel()
    @State private var showDetail = false

    var body: some View {
        CardView {
            VStack(alignment: .leading, spacing: 12) {
                SectionHeader(title: "Weather", icon: "cloud.sun.fill")

                if viewModel.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.vertical, 8)
                } else if let error = viewModel.errorMessage {
                    Label(error, systemImage: "exclamationmark.triangle")
                        .font(Theme.captionFont)
                        .foregroundStyle(.secondary)
                } else if viewModel.currentWeather != nil {
                    Button {
                        showDetail = true
                    } label: {
                        HStack(spacing: 16) {
                            Image(systemName: viewModel.conditionIcon)
                                .font(.system(size: 40))
                                .symbolRenderingMode(.multicolor)

                            VStack(alignment: .leading, spacing: 4) {
                                Text(viewModel.temperatureString)
                                    .font(.system(size: 36, weight: .bold, design: .rounded))
                                    .foregroundStyle(.white)

                                Text(viewModel.conditionDescription)
                                    .font(Theme.bodyFont)
                                    .foregroundStyle(.secondary)

                                Text(viewModel.cityName)
                                    .font(Theme.captionFont)
                                    .foregroundStyle(.tertiary)
                            }

                            Spacer()

                            if let weather = viewModel.currentWeather {
                                VStack(alignment: .trailing, spacing: 4) {
                                    Label("\(Int(weather.main.humidity))%", systemImage: "humidity.fill")
                                        .font(Theme.captionFont)
                                        .foregroundStyle(.secondary)

                                    Label("\(Int(weather.wind.speed)) mph", systemImage: "wind")
                                        .font(Theme.captionFont)
                                        .foregroundStyle(.secondary)

                                    Label("H:\(Int(weather.main.tempMax))° L:\(Int(weather.main.tempMin))°", systemImage: "thermometer.medium")
                                        .font(Theme.captionFont)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .task {
            await viewModel.fetchWeather()
        }
        .sheet(isPresented: $showDetail) {
            WeatherDetailView(viewModel: viewModel)
        }
    }
}
