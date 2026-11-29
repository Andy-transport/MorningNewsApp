import SwiftUI

struct NewsListView: View {
    let articles: [NewsArticle]

    var body: some View {
        List(articles) { article in
            VStack(alignment: .leading, spacing: 8) {
                Text(article.title)
                    .font(.headline)
                Text(article.summary)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                HStack {
                    Text(article.category)
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(.blue.opacity(0.12), in: Capsule())
                    Text(article.source)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text(article.publishedAt, format: .dateTime.hour().minute())
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.vertical, 6)
        }
        .listStyle(.insetGrouped)
    }
}

#Preview {
    NewsListView(articles: [
        NewsArticle(
            id: UUID(),
            title: "示例新闻标题",
            summary: "示例摘要内容。",
            category: "交通",
            source: "示例来源",
            publishedAt: Date(),
            imageName: nil
        )
    ])
}