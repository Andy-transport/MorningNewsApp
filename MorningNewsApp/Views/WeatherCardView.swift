import SwiftUI

struct WeatherCardView: View {
    let weather: WeatherSummary

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Label(weather.cityName, systemImage: "location.fill")
                Spacer()
                Text(weather.condition)
            }

            HStack(alignment: .firstTextBaseline) {
                Text("\(Int(round(weather.temperature)))℃")
                    .font(.largeTitle.bold())
                Spacer()
                VStack(alignment: .trailing) {
                    Text("最高 \(Int(round(weather.highTemperature)))℃")
                    Text("最低 \(Int(round(weather.lowTemperature)))℃")
                }
                .font(.subheadline)
            }

            Divider()

            HStack {
                InfoRow(title: "降水概率", value: "\(Int(weather.precipitationProbability * 100))%")
                Spacer()
                InfoRow(title: "空气质量", value: weather.airQualityCategory)
                Spacer()
                InfoRow(title: "AQI", value: "\(weather.airQualityIndex)")
            }
        }
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
}

private struct InfoRow: View {
    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.subheadline.bold())
        }
    }
}

#Preview {
    WeatherCardView(weather: WeatherSummary(
        cityName: "锦州",
        condition: "多云转晴",
        temperature: 12.5,
        lowTemperature: 8.0,
        highTemperature: 15.0,
        precipitationProbability: 0.2,
        airQualityCategory: "良",
        airQualityIndex: 58
    ))
    .padding()
}