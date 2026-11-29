import Foundation
import Combine
import CoreLocation
import AVFoundation

@MainActor
final class MorningViewModel: ObservableObject {
    @Published var brief: MorningBrief?
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var spokenText: String = ""

    private let weatherService: WeatherServiceProtocol
    private let deviceService: DeviceInfoServiceProtocol
    private let newsService: NewsServiceProtocol
    private let speechSynthesizer = AVSpeechSynthesizer()

    // 可配置倒计时目标日期，例如高考日期；nil 表示不显示。
    var countdownTargetDate: Date?
    var schoolBusArrivalMinutes: Int? = 29

    init(
        weatherService: WeatherServiceProtocol = WeatherService(),
        deviceService: DeviceInfoServiceProtocol = DeviceInfoService(),
        newsService: NewsServiceProtocol = NewsService()
    ) {
        self.weatherService = weatherService
        self.deviceService = deviceService
        self.newsService = newsService
    }

    func load() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            let location = try? await (weatherService as? WeatherService)?.requestLocation()
            async let weather = weatherService.fetch(location: location)
            async let news = newsService.fetchArticles()

            let weather = try await weather
            let news = try await news

            let countdownDays = countdownTargetDate.map { target in
                Calendar.current.dateComponents([.day], from: Date(), to: target).day ?? 0
            }

            brief = MorningBrief(
                date: Date(),
                weather: weather,
                batteryLevel: deviceService.batteryLevel,
                batteryState: deviceService.batteryState,
                examCountdownDays: countdownDays,
                schoolBusArrivalMinutes: schoolBusArrivalMinutes,
                news: news
            )
            spokenText = composeBriefText()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func composeBriefText() -> String {
        guard let brief else { return "" }
        let weather = brief.weather
        var lines: [String] = []

        lines.append(brief.greeting)
        lines.append("今天是 \(Self.dateFormatter.string(from: brief.date))")
        lines.append("今天天气 \(weather.condition)")
        lines.append("最低温 \(Self.temperatureFormatter.string(from: NSNumber(value: weather.lowTemperature)))℃")
        lines.append("最高温 \(Self.temperatureFormatter.string(from: NSNumber(value: weather.highTemperature)))℃")
        lines.append("降水概率为 \(Int(weather.precipitationProbability * 100))%")
        lines.append("空气质量等级为 \(weather.airQualityCategory)")
        lines.append("空气质量指数为 \(weather.airQualityIndex)")

        if let days = brief.examCountdownDays {
            lines.append("距离考试还有 \(days) 天")
        }
        lines.append("iPhone 电量为百分之 \(Int(brief.batteryLevel * 100))")
        if let minutes = brief.schoolBusArrivalMinutes {
            lines.append("距离校车到达还有 \(minutes) 分钟")
        }
        return lines.joined(separator: "\n")
    }

    func speakBrief() {
        let utterance = AVSpeechUtterance(string: spokenText)
        utterance.voice = AVSpeechSynthesisVoice(language: "zh-CN")
        speechSynthesizer.speak(utterance)
    }

    private static let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "zh_CN")
        formatter.dateStyle = .full
        return formatter
    }()

    private static let temperatureFormatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.maximumFractionDigits = 1
        return formatter
    }()
}