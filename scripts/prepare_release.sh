#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage:
  scripts/prepare_release.sh VERSION [release/branch]

Example:
  scripts/prepare_release.sh 1.0.0 release/next

Creates or opens the release branch, sets MARKETING_VERSION in the Xcode
project, checks release artifacts, and runs the local release gates.

Environment:
  SKIP_TESTS=1        Skip make test.
  SKIP_SCREENSHOTS=1  Skip the fastlane screenshot smoke test.
USAGE
}

version="${1:-}"
release_branch="${2:-release/next}"

if [[ "$version" == "-h" || "$version" == "--help" ]]; then
  usage
  exit 0
fi

if [[ -z "$version" ]]; then
  usage >&2
  exit 2
fi

if [[ ! "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "ERROR: VERSION must use the X.Y.Z format, got: $version" >&2
  exit 2
fi

if [[ "$release_branch" != release/* ]]; then
  echo "ERROR: Release branch must start with release/, got: $release_branch" >&2
  exit 2
fi

if ! git rev-parse --show-toplevel >/dev/null 2>&1; then
  echo "ERROR: This script must run inside a Git repository." >&2
  exit 1
fi

repo_root="$(git rev-parse --show-toplevel)"
cd "$repo_root"

if [[ -n "$(git status --porcelain)" ]]; then
  echo "ERROR: Working tree is not clean. Commit or stash changes before preparing the release branch." >&2
  git status --short >&2
  exit 1
fi

if git show-ref --verify --quiet "refs/heads/$release_branch"; then
  git checkout "$release_branch"
  upstream="$(git rev-parse --abbrev-ref --symbolic-full-name '@{u}' 2>/dev/null || true)"
  if [[ -n "$upstream" ]]; then
    git pull --ff-only
  fi
else
  git checkout main
  git pull --ff-only
  git checkout -b "$release_branch"
fi

make architecture-check

/usr/bin/perl -0pi -e "s/MARKETING_VERSION = [^;]+;/MARKETING_VERSION = $version;/g" TemplateApp.xcodeproj/project.pbxproj

if [[ ! -d "fastlane/metadata" ]]; then
  echo "ERROR: fastlane/metadata is missing." >&2
  exit 1
fi

if ! find fastlane/metadata -type f | grep -q .; then
  echo "ERROR: fastlane/metadata contains no files." >&2
  exit 1
fi

if [[ "${SKIP_TESTS:-0}" != "1" ]]; then
  make test
else
  echo "Skipping make test because SKIP_TESTS=1."
fi

if [[ "${SKIP_SCREENSHOTS:-0}" != "1" ]]; then
  bundle exec fastlane ios validate_screenshot_seed
else
  echo "Skipping screenshot seed validation because SKIP_SCREENSHOTS=1."
fi

bundle exec fastlane ios verify_release version:"$version"

cat <<EOF

Release preparation completed.

Next steps:
  git status
  git add TemplateApp.xcodeproj fastlane docs README.md
  git commit -m "Prepare release $version"
  git push -u origin $release_branch

Then start the "TestFlight" workflow in GitHub Actions on $release_branch.
EOF
