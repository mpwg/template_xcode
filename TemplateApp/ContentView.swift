import SwiftUI

struct ContentView: View {
    @Bindable private var telemetryService: AppTelemetryService

    init(telemetryService: AppTelemetryService) {
        self.telemetryService = telemetryService
    }

    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Start", systemImage: "house")
                }

            SettingsView(telemetryService: telemetryService)
                .tabItem {
                    Label("Settings", systemImage: "gearshape")
                }
        }
        .tint(ColorToken.brandPrimary)
    }
}
