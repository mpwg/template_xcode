import SwiftUI

struct UsageDataConsentRootView<Content: View>: View {
    @Bindable var telemetryService: AppTelemetryService
    @State private var isUsageDataConsentPromptPresented = false
    private let content: Content

    init(
        telemetryService: AppTelemetryService,
        @ViewBuilder content: () -> Content
    ) {
        self.telemetryService = telemetryService
        self.content = content()
    }

    var body: some View {
        content
            .task {
                telemetryService.configureIfPermitted()
                presentUsageDataConsentPromptIfNeeded()
            }
            .sheet(
                isPresented: $isUsageDataConsentPromptPresented,
                onDismiss: {
                    if telemetryService.shouldAskForUsageDataConsent {
                        telemetryService.setUsageDataCollectionAllowed(false)
                    }
                },
                content: {
                    UsageDataConsentSheet(
                        allowCollection: {
                            telemetryService.setUsageDataCollectionAllowed(true)
                            isUsageDataConsentPromptPresented = false
                        },
                        denyCollection: {
                            telemetryService.setUsageDataCollectionAllowed(false)
                            isUsageDataConsentPromptPresented = false
                        }
                    )
                    .presentationDetents([.medium, .large])
                    .presentationDragIndicator(.visible)
                }
            )
    }

    private func presentUsageDataConsentPromptIfNeeded() {
        guard !AppRuntimeEnvironment.isTelemetrySuppressed, telemetryService.shouldAskForUsageDataConsent else {
            return
        }

        isUsageDataConsentPromptPresented = true
    }
}

private struct UsageDataConsentSheet: View {
    let allowCollection: () -> Void
    let denyCollection: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            VStack(alignment: .leading, spacing: 12) {
                Image(systemName: "chart.line.uptrend.xyaxis")
                    .font(.system(size: 32, weight: .semibold))
                    .foregroundStyle(ColorToken.brandPrimary)

                Text("Share Usage Data?")
                    .font(.title2.weight(.semibold))

                Text(
                    "TemplateApp can send anonymous usage data and technical error reports "
                        + "to improve stability and usability. "
                        + "Without your consent, this collection stays disabled."
                )
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            VStack(alignment: .leading, spacing: 10) {
                Label("No personal content and no app input.", systemImage: "lock")
                Label("You can change this decision later in Settings.", systemImage: "gearshape")
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)

            Spacer(minLength: 0)

            VStack(spacing: 12) {
                Button(action: allowCollection) {
                    Text("Allow")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)

                Button(action: denyCollection) {
                    Text("Do Not Allow")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .controlSize(.large)
            }
        }
        .padding(SpacingToken.xl)
    }
}
