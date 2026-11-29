import Foundation
import CoreLocation
import Combine

// 天气服务：先提供示例数据结构；接入真实天气 API 时替换 fetch()。
// 真实实现可使用 LocationManager 获取坐标，再调用 Open-Meteo 等免费接口。

protocol WeatherServiceProtocol {
    func fetch(location: CLLocation?) async throws -> WeatherSummary
}

final class WeatherService: NSObject, WeatherServiceProtocol, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    private var locationContinuation: CheckedContinuation<CLLocation, Error>?

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyThreeKilometers
    }

    func requestLocation() async throws -> CLLocation {
        manager.requestWhenInUseAuthorization()
        manager.requestLocation()
        return try await withCheckedThrowingContinuation { continuation in
            locationContinuation = continuation
        }
    }

    func fetch(location: CLLocation?) async throws -> WeatherSummary {
        // 示例天气数据；接入真实接口后在这里解析 JSON。
        WeatherSummary(
            cityName: location == nil ? "当前位置" : "附近城市",
            condition: "多云转晴",
            temperature: 12.5,
            lowTemperature: 8.0,
            highTemperature: 15.0,
            precipitationProbability: 0.2,
            airQualityCategory: "良",
            airQualityIndex: 58
        )
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        locationContinuation?.resume(returning: location)
        locationContinuation = nil
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        locationContinuation?.resume(throwing: error)
        locationContinuation = nil
    }
}