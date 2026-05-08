# TemplateApp

TemplateApp is a runnable SwiftUI Xcode template based on the structure of the reference projects, but without domain-specific app content.

Included:

- SwiftUI app with Home and Settings
- Opt-in flow for Sentry and TelemetryDeck
- Privacy manifest
- Unit and UI smoke tests
- GitHub Actions for CI, CodeQL, architecture guardrails, TestFlight, and App Store
- Fastlane baseline setup
- Release and test scripts

## Quick Start

```bash
bundle install
open TemplateApp.xcodeproj
```

In Xcode:

1. Adjust the bundle identifier.
2. Set the development team.
3. Select the `TemplateApp` scheme.
4. Run the app.

## Local Checks

```bash
make architecture-check
make test
bundle exec fastlane ios verify_release version:1.0.0
```

## App Store Metadata

The files under `fastlane/metadata/**` intentionally contain placeholders only. Values like
`__APP_NAME_TO_FILL__`, `__SUPPORT_URL_TO_FILL__`, or `__DESCRIPTION_TO_FILL__`
must be replaced with real project-specific content before TestFlight or App Store upload.

Important: the template intentionally does not contain real product URLs. Add the real
support and privacy URLs for your project only when they exist.

## Telemetry

Sentry and TelemetryDeck start only after consent. The values come from build settings:

- `TEMPLATE_APP_SENTRY_DSN`
- `TEMPLATE_APP_TELEMETRY_APP_ID`

For local development, you can leave these values empty. Telemetry will stay disabled.

## Rename The Project

The `scripts/bootstrap_project.sh` script replaces the template names for a new project:

```bash
scripts/bootstrap_project.sh MyApp org.example.myapp
```

After that, open Xcode, check signing, and adapt the README to the project.
Also fill every placeholder in `fastlane/metadata/**`.
