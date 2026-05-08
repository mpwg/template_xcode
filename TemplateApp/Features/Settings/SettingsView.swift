import SwiftUI

struct SettingsView: View {
    @Bindable var telemetryService: AppTelemetryService

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: SpacingToken.section) {
                    header
                    usageDataSection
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
                    Text("Settings")
                        .font(TypographyToken.headline)
                        .foregroundStyle(ColorToken.textPrimary)
                }
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: SpacingToken.sm) {
            Text("Settings")
                .font(TypographyToken.largeTitle)
                .foregroundStyle(ColorToken.textPrimary)

            Text("Manage privacy and app behavior.")
                .font(TypographyToken.body)
                .foregroundStyle(ColorToken.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var usageDataSection: some View {
        VStack(alignment: .leading, spacing: SpacingToken.lg) {
            VStack(alignment: .leading, spacing: SpacingToken.xs) {
                Text("Usage Data")
                    .font(TypographyToken.headline)
                    .foregroundStyle(ColorToken.textPrimary)

                Text(consentStatusText)
                    .font(TypographyToken.footnote)
                    .foregroundStyle(consentStatusColor)
            }

            Toggle(
                isOn: Binding(
                    get: { telemetryService.isUsageDataCollectionAllowed },
                    set: { telemetryService.setUsageDataCollectionAllowed($0) }
                ),
                label: {
                    VStack(alignment: .leading, spacing: SpacingToken.xs) {
                        Text("Enable Sentry and TelemetryDeck")
                            .font(TypographyToken.bodyEmphasized)
                            .foregroundStyle(ColorToken.textPrimary)

                        Text("Sends anonymous usage data and technical error reports only after your consent.")
                            .font(TypographyToken.footnote)
                            .foregroundStyle(ColorToken.textSecondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            )
            .tint(ColorToken.brandPrimary)

            VStack(alignment: .leading, spacing: SpacingToken.sm) {
                Label("No personal content or app input.", systemImage: "lock")
                Label("Turning this off stops Sentry and TelemetryDeck immediately.", systemImage: "power")
            }
            .font(TypographyToken.footnote)
            .foregroundStyle(ColorToken.textSecondary)
        }
        .templateCard()
    }

    private var consentStatusText: String {
        switch telemetryService.usageDataConsent {
        case .undecided:
            "Not decided yet"
        case .allowed:
            "Enabled"
        case .denied:
            "Disabled"
        }
    }

    private var consentStatusColor: Color {
        switch telemetryService.usageDataConsent {
        case .undecided:
            ColorToken.textTertiary
        case .allowed:
            ColorToken.feedbackSuccess
        case .denied:
            ColorToken.textSecondary
        }
    }
}
