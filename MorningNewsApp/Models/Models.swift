import Foundation
import CoreLocation

// MARK: - News
struct NewsArticle: Identifiable, Codable, Hashable {
    let id: UUID
    let title: String
    let summary: String
    let category: String
    let source: String
    let publishedAt: Date
    let imageName: String?
}

// MARK: - Weather
struct WeatherSummary: Identifiable, Hashable {
    var id: UUID { UUID() }
    let cityName: String
    let condition: String
    let temperature: Double
    let lowTemperature: Double
    let highTemperature: Double
    let precipitationProbability: Double // 0...1
    let airQualityCategory: String
    let airQualityIndex: Int
}

// MARK: - Morning Brief
struct MorningBrief: Hashable {
    let date: Date
    let weather: WeatherSummary
    let batteryLevel: Double // 0...1
    let batteryState: BatteryState
    let examCountdownDays: Int?
    let schoolBusArrivalMinutes: Int?
    let news: [NewsArticle]

    var greeting: String {
        let hour = Calendar.current.component(.hour, from: date)
        switch hour {
        case 0..<6: return "夜深了"
        case 6..<12: return "早上好"
        case 12..<18: return "下午好"
        default: return "晚上好"
        }
    }
}

enum BatteryState: String, Hashable {
    case charging, full, unplugged, unknown
}