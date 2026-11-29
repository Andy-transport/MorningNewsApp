import Foundation
import Combine

// 新闻服务：当前使用内置示例数据。后续可替换为 RSS 解析或远程 JSON。

protocol NewsServiceProtocol {
    func fetchArticles() async throws -> [NewsArticle]
}

final class NewsService: NewsServiceProtocol {
    func fetchArticles() async throws -> [NewsArticle] {
        let formatter = ISO8601DateFormatter()
        func date(_ string: String) -> Date {
            formatter.date(from: string) ?? Date()
        }

        return [
            NewsArticle(
                id: UUID(),
                title: "城市轨道交通线网图应用持续更新，覆盖更多通勤线路",
                summary: "离线线网图、车站搜索、换乘规划与时刻表等功能继续完善，方便日常通勤查阅。",
                category: "交通",
                source: "示例来源",
                publishedAt: date("2026-11-29T01:00:00Z"),
                imageName: nil
            ),
            NewsArticle(
                id: UUID(),
                title: "早间天气与空气质量成为出行前重点参考",
                summary: "用户出门前关注最低温、最高温、降水概率和空气质量指数，安排穿衣与通勤方式。",
                category: "生活",
                source: "示例来源",
                publishedAt: date("2026-11-29T02:00:00Z"),
                imageName: nil
            ),
            NewsArticle(
                id: UUID(),
                title: "快捷指令通知可汇总天气、日期、电量与提醒事项",
                summary: "通过通知文本和朗读，把早晨需要查看的信息集中呈现，减少逐个 App 切换。",
                category: "效率",
                source: "示例来源",
                publishedAt: date("2026-11-29T03:00:00Z"),
                imageName: nil
            )
        ]
    }
}