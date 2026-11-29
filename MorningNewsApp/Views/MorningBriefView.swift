import SwiftUI

struct MorningBriefView: View {
    @ObservedObject var viewModel: MorningViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                if let brief = viewModel.brief {
                    WeatherCardView(weather: brief.weather)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("早间简报")
                            .font(.title2.bold())
                        Text(viewModel.spokenText)
                            .font(.body)
                            .padding()
                            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))

                        HStack {
                            Label("电量 \(Int(brief.batteryLevel * 100))%", systemImage: "battery.100")
                            Spacer()
                            Text(brief.batteryState.rawValue)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }

                        Button {
                            viewModel.speakBrief()
                        } label: {
                            Label("朗读简报", systemImage: "speaker.wave.2.fill")
                        }
                        .buttonStyle(.borderedProminent)
                    }

                    Text("新闻")
                        .font(.title2.bold())
                    NewsListView(articles: brief.news)
                        .frame(minHeight: 300)
                } else if viewModel.isLoading {
                    ProgressView("正在准备早间简报…")
                } else if let message = viewModel.errorMessage {
                    ContentUnavailableView("加载失败", systemImage: "exclamationmark.triangle", description: Text(message))
                }
            }
            .padding()
        }
        .navigationTitle("早间新闻")
        .onAppear {
            Task { await viewModel.load() }
        }
    }
}

#Preview {
    NavigationStack {
        MorningBriefView(viewModel: MorningViewModel())
    }
}