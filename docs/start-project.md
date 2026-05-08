# Start A New Project

## Requirements

- Xcode 26 or newer
- Ruby with Bundler
- SwiftLint optional locally, required in CI
- Apple Developer and App Store Connect access for release lanes

## Steps

1. Copy the repository or create a new repository from this template.
2. Rename the project:

   ```bash
   scripts/bootstrap_project.sh MyApp org.example.myapp
   ```

3. Install dependencies:

   ```bash
   bundle install
   ```

4. Open the Xcode project:

   ```bash
   open MyApp.xcodeproj
   ```

5. Configure signing in the app target.
6. Fill the App Store metadata.
7. Run the app locally and execute tests:

   ```bash
   make test
   ```

## App Store Metadata

Every file in `fastlane/metadata/**` intentionally contains obvious placeholders:

- `__APP_NAME_TO_FILL__`
- `__DESCRIPTION_TO_FILL__`
- `__SUPPORT_URL_TO_FILL__`
- `__PRIVACY_URL_TO_FILL__`
- `__REVIEW_NOTES_TO_FILL__`

These values are not release-ready. Replace them with real content for the new project
before TestFlight, App Store Connect, or `fastlane ios release`. The template intentionally
does not use real product URLs.

## GitHub Secrets

Production release workflows require at least these secrets:

- `APPLE_DEVELOPER_TEAM_ID`
- `APP_STORE_CONNECT_ISSUER_ID`
- `APP_STORE_CONNECT_KEY_ID`
- `APP_STORE_CONNECT_PRIVATE_KEY`
- `MATCH_GIT_URL`
- `MATCH_PASSWORD`
- `TEMPLATE_APP_SENTRY_DSN`
- `TEMPLATE_APP_TELEMETRY_APP_ID`

After renaming, you can adapt the secret names in the workflows to the project.
