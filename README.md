# MorningNewsApp（Swift 原生早间新闻 App）

## 目标
实现类似 iOS 快捷指令“早间通知”的功能，并包含新闻列表：

- 当前位置天气：天气状况、最低温、最高温、降水概率、空气质量类别、空气质量指数
- 当前日期与倒计时（示例预留考试倒计时天数）
- iPhone 电池电量与充电状态
- 早间简报文本组装
- 简报朗读（AVFoundation 语音合成，中文）
- 新闻列表（当前内置示例数据，可后续替换 RSS / 远程 JSON）

## 技术栈
- SwiftUI 原生界面
- Swift 语言
- iOS App，最终通过 Xcode 构建并签名为 IPA
- 服务层拆分：天气、设备信息、新闻

## 目录结构

```
MorningNewsApp/
├── MorningNewsApp/
│   ├── MorningNewsAppApp.swift        // App 入口
│   ├── Models/Models.swift           // 新闻、天气、简报数据模型
│   ├── Services/
│   │   ├── WeatherService.swift       // 天气服务（示例数据，可接真实 API）
│   │   ├── DeviceInfoService.swift     // 电池电量与状态
│   │   └── NewsService.swift         // 新闻示例数据
│   ├── ViewModels/MorningViewModel.swift // 简报组装、加载、朗读
│   └── Views/
│       ├── WeatherCardView.swift
│       ├── NewsListView.swift
│       └── MorningBriefView.swift
└── README.md
```

## 当前已实现功能对照（对应快捷指令截图）

| 快捷指令动作 | App 实现 |
| --- | --- |
| 获取当前位置的天气 | `WeatherService.fetch(location:)` + CoreLocation 定位 |
| 从天气状况获取最低温 / 最高温 / 降水概率 / 空气质量类别 / 指数 | `WeatherSummary` 字段，`WeatherCardView` 展示 |
| 获取当前日期和目标日期之间的天数 | `MorningViewModel.examCountdownDays`，Calendar 计算 |
| 获取电池电量 | `DeviceInfoService.batteryLevel` |
| 组装问候、日期、天气、温度、降水、空气、倒计时、电量、校车提醒的文本 | `MorningViewModel.composeBriefText()` |
| 显示通知文本 | `MorningBriefView` 展示简报文本 |
| 朗读文本 | `MorningViewModel.speakBrief()`，AVSpeechSynthesizer |
| 新闻条目 | `NewsListView` + `NewsService` 示例数据 |

## 天气数据接入说明
当前 `WeatherService` 返回示例天气。接入真实免费天气源（如 Open-Meteo）时：

1. 在 `Info.plist` 增加 `NSLocationWhenInUseUsageDescription` 定位说明。
2. 使用 `CLLocationManager` 获取经纬度。
3. 在 `fetch(location:)` 中请求天气接口，解析返回 JSON 到 `WeatherSummary`。

## 新闻数据接入说明
当前 `NewsService.fetchArticles()` 返回内置数组。可扩展为：

- RSS Feed 解析：抓取 feed XML，提取标题、摘要、发布时间、链接。
- 远程 JSON：后端返回 `NewsArticle` 对应字段。

## GitHub Actions macOS Runner 构建

仓库已包含 `.github/workflows/macos-build.yml` 和 XcodeGen 配置 `project.yml`：

- 触发方式：push 到 `main`、Pull Request、或手动 `workflow_dispatch`。
- Runner：`macos-latest`。
- CI 步骤：检出代码 → 安装 XcodeGen → `xcodegen generate` → Archive → 导出未签名 IPA → 上传 Actions artifact（`MorningNewsApp-ipa`，保留 14 天）。
- Scheme：`MorningNewsApp`，对应 App target `MorningNewsApp`。
- 部署目标：iOS 17.0；Bundle ID：`com.andytransport.morningnewsapp`。

## IPA 获取与签名说明
CI 导出的是未签名 IPA，可在 Actions 产物 `MorningNewsApp-ipa` 中下载；云端 Linux 环境不能直接生成已签名 IPA。真机安装流程：

1. 在 macOS 上用 Xcode 打开由 XcodeGen 生成的 `MorningNewsApp.xcodeproj`。
2. 配置 Bundle Identifier、团队签名、部署目标。
3. 连接真机，Archive 构建。
4. 在 Organizer 中导出未签名或签名 IPA；按现有城轨通项目方式用个人 Apple ID 签名安装。

## 后续可扩展
- 本地通知：每日早晨定时推送简报文本
- 新闻分类筛选、收藏、详情页 WebView
- 铁路/通勤简报模块
- 深色模式与多语言适配
- RSS 订阅源管理页面
