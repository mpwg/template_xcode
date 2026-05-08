#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage:
  scripts/finalize_release.sh VERSION [release/branch]

Example:
  scripts/finalize_release.sh 1.0.0 release/next

Merges the release branch into main, pushes main, creates and pushes the
release tag, and deletes the local and remote release branch.

Run this only after the App Store upload for the same version has succeeded.
USAGE
}

version="${1:-}"
release_branch="${2:-release/next}"
tag="v$version"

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
  echo "ERROR: Working tree is not clean. Commit or stash changes first." >&2
  git status --short >&2
  exit 1
fi

if ! git show-ref --verify --quiet "refs/heads/$release_branch"; then
  git fetch origin "$release_branch:$release_branch"
fi

if git rev-parse --verify "$tag" >/dev/null 2>&1; then
  echo "ERROR: Tag $tag already exists locally." >&2
  exit 1
fi

if git ls-remote --exit-code --tags origin "$tag" >/dev/null 2>&1; then
  echo "ERROR: Tag $tag already exists on origin." >&2
  exit 1
fi

git checkout "$release_branch"
project_version="$(xcodebuild -project TemplateApp.xcodeproj -scheme TemplateApp -configuration Release -showBuildSettings -destination 'generic/platform=iOS' 2>/dev/null | awk '/MARKETING_VERSION =/ { print $3; exit }')"

if [[ "$project_version" != "$version" ]]; then
  echo "ERROR: MARKETING_VERSION is $project_version, expected $version." >&2
  exit 1
fi

git checkout main
git pull --ff-only
git merge --no-ff "$release_branch" -m "Release $version"
git push origin main
git tag "$tag"
git push origin "$tag"
git push origin --delete "$release_branch"
git branch -d "$release_branch"

echo "Release $version completed and tagged as $tag."
