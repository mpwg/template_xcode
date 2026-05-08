import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: SpacingToken.section) {
                    VStack(alignment: .leading, spacing: SpacingToken.sm) {
                        Text("TemplateApp")
                            .font(TypographyToken.largeTitle)
                            .foregroundStyle(ColorToken.textPrimary)

                        Text("A lean starting point for new SwiftUI projects.")
                            .font(TypographyToken.body)
                            .foregroundStyle(ColorToken.textSecondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }

                    VStack(alignment: .leading, spacing: SpacingToken.md) {
                        Label("Home and settings screens are ready.", systemImage: "checkmark.circle")
                        Label("Sentry and TelemetryDeck start only after consent.", systemImage: "lock.shield")
                        Label("CI, Fastlane, and release scripts are included.", systemImage: "shippingbox")
                    }
                    .font(TypographyToken.body)
                    .foregroundStyle(ColorToken.textPrimary)
                    .templateCard()
                }
                .padding(.horizontal, SpacingToken.xl)
                .padding(.vertical, SpacingToken.xl)
            }
            .background(ColorToken.backgroundPrimary)
#if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(ColorToken.backgroundPrimary, for: .navigationBar)
#endif
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Start")
                        .font(TypographyToken.headline)
                        .foregroundStyle(ColorToken.textPrimary)
                }
            }
        }
    }
}
