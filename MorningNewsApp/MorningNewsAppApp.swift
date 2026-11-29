import SwiftUI

@main
struct MorningNewsAppApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                MorningBriefView(viewModel: MorningViewModel())
            }
        }
    }
}