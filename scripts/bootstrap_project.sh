#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage:
  scripts/bootstrap_project.sh APP_NAME BUNDLE_IDENTIFIER

Example:
  scripts/bootstrap_project.sh MyApp org.example.myapp

Replaces TemplateApp, TemplateAppTests, TemplateAppUITests, TEMPLATE_APP, and
org.example.templateapp in the repository.

Important:
  - fastlane/metadata/** intentionally still contains placeholders.
  - Values like __APP_NAME_TO_FILL__ and __PRIVACY_URL_TO_FILL__ must be filled
    manually before TestFlight or App Store upload.
  - The template intentionally does not include real product URLs.
USAGE
}

app_name="${1:-}"
bundle_identifier="${2:-}"

if [[ "$app_name" == "-h" || "$app_name" == "--help" ]]; then
  usage
  exit 0
fi

if [[ -z "$app_name" || -z "$bundle_identifier" ]]; then
  usage >&2
  exit 2
fi

if [[ ! "$app_name" =~ ^[A-Za-z][A-Za-z0-9_]*$ ]]; then
  echo "ERROR: APP_NAME must be a Swift-compatible name without spaces." >&2
  exit 2
fi

if [[ ! "$bundle_identifier" =~ ^[A-Za-z0-9.-]+$ ]]; then
  echo "ERROR: BUNDLE_IDENTIFIER contains invalid characters." >&2
  exit 2
fi

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

upper_name="$(printf '%s' "$app_name" | perl -pe 's/([a-z0-9])([A-Z])/$1_$2/g; $_=uc')"
lower_name="$(printf '%s' "$app_name" | perl -pe 's/([a-z0-9])([A-Z])/$1-$2/g; $_=lc')"

mv TemplateApp "${app_name}"
mv TemplateAppTests "${app_name}Tests"
mv TemplateAppUITests "${app_name}UITests"
mv TemplateApp.xcodeproj "${app_name}.xcodeproj"

mv "${app_name}.xcodeproj/xcshareddata/xcschemes/TemplateApp.xcscheme" \
  "${app_name}.xcodeproj/xcshareddata/xcschemes/${app_name}.xcscheme"
mv "${app_name}.xcodeproj/xcshareddata/xcschemes/TemplateApp-UnitTests.xcscheme" \
  "${app_name}.xcodeproj/xcshareddata/xcschemes/${app_name}-UnitTests.xcscheme"
mv "${app_name}.xcodeproj/xcshareddata/xcschemes/TemplateAppScreenshots.xcscheme" \
  "${app_name}.xcodeproj/xcshareddata/xcschemes/${app_name}Screenshots.xcscheme"
mv "${app_name}/TemplateAppApp.swift" "${app_name}/${app_name}App.swift"
mv "${app_name}UITests/TemplateAppUITests.swift" "${app_name}UITests/${app_name}UITests.swift"
mv "${app_name}UITests/TemplateAppScreenshotTests.swift" "${app_name}UITests/${app_name}ScreenshotTests.swift"

find . \
  -path ./.git -prune -o \
  -type f \
  ! -path './.xcode-derived-data/*' \
  ! -path './DerivedData/*' \
  -print0 |
  xargs -0 perl -pi -e "s/TemplateApp/${app_name}/g; s/TEMPLATE_APP/${upper_name}/g; s/template-app/${lower_name}/g; s/org\\.example\\.templateapp/${bundle_identifier}/g"

echo "Project was renamed to ${app_name} (${bundle_identifier})."
cat <<'NEXT_STEPS'

Required next steps:
  1. Check signing in the Xcode project.
  2. Adapt README.md and docs/start-project.md to the project.
  3. Fill every placeholder in fastlane/metadata/**.

Note:
  Fastlane metadata intentionally contains no real URLs. Before TestFlight or
  App Store upload, support URL, privacy URL, description, keywords, release
  notes, and review notes must contain real project-specific values.
NEXT_STEPS
