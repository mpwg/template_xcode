import SwiftUI

@main
struct TemplateAppApp: App {
    @State private var telemetryService = AppTelemetryService()

    var body: some Scene {
        WindowGroup {
            UsageDataConsentRootView(telemetryService: telemetryService) {
                ContentView(telemetryService: telemetryService)
            }
        }
    }
}
