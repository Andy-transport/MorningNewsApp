import Foundation
import UIKit
import Combine

// 设备信息：电池电量、充电状态；日期倒计时在 ViewModel 中组装。

protocol DeviceInfoServiceProtocol {
    var batteryLevel: Double { get }
    var batteryState: BatteryState { get }
}

final class DeviceInfoService: DeviceInfoServiceProtocol {
    private let device = UIDevice.current

    init() {
        device.isBatteryMonitoringEnabled = true
    }

    var batteryLevel: Double {
        Double(device.batteryLevel)
    }

    var batteryState: BatteryState {
        switch device.batteryState {
        case .charging: return .charging
        case .full: return .full
        case .unplugged: return .unplugged
        @unknown default: return .unknown
        }
    }
}