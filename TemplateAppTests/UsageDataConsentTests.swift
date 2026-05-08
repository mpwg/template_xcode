import Foundation
import Testing
@testable import TemplateApp

@MainActor
struct UsageDataConsentTests {
    @Test
    func storeStartsUndecided() throws {
        let defaults = try #require(UserDefaults(suiteName: #function))
        defaults.removePersistentDomain(forName: #function)
        let store = UsageDataConsentStore(defaults: defaults)

        #expect(store.consent == .undecided)
    }

    @Test
    func servicePersistsDecision() throws {
        let defaults = try #require(UserDefaults(suiteName: #function))
        defaults.removePersistentDomain(forName: #function)
        let store = UsageDataConsentStore(defaults: defaults)
        let gateway = RecordingTelemetryGateway()
        let service = AppTelemetryService(
            store: store,
            gateway: gateway,
            configuration: AppTelemetryConfiguration(
                sentryDSN: "https://example@sentry.io/1",
                telemetryAppID: "telemetry-id"
            )
        )

        service.configureIfPermitted(isTelemetrySuppressed: false)
        #expect(service.usageDataConsent == .undecided)

        service.setUsageDataCollectionAllowed(true)

        #expect(service.usageDataConsent == .allowed)
        #expect(gateway.isSentryStarted)
        #expect(gateway.isTelemetryDeckStarted)
    }
}

@MainActor
private final class RecordingTelemetryGateway: AppTelemetryGatewaying {
    private(set) var isSentryStarted = false
    private(set) var isTelemetryDeckStarted = false

    func startSentry(dsn: String) {
        isSentryStarted = true
    }

    func stopSentry() {
        isSentryStarted = false
    }

    func startTelemetryDeck(appID: String) {
        isTelemetryDeckStarted = true
    }

    func stopTelemetryDeck() {
        isTelemetryDeckStarted = false
    }
}
