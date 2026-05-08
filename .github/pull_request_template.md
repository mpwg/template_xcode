## What Changed?

Short description:

## Affected Layers

- [ ] App / Composition
- [ ] Features
- [ ] Domain
- [ ] Infrastructure
- [ ] DesignSystem
- [ ] Platform
- [ ] Tests
- [ ] Architecture / Build / CI

## Architecture Check

- [ ] I ran `make architecture-check` locally.
- [ ] Feature code does not access networking or persistence directly.
- [ ] Domain code does not import SwiftUI/UIKit/SwiftData/CoreData.
- [ ] New services are injected instead of using `static let shared`.
- [ ] New architecture exceptions are documented with an ADR.

## Dependencies

- [ ] No new production dependency.
- [ ] New production dependency is justified with an ADR.

## Tests

- [ ] Unit tests added or updated.
- [ ] UI tests added or intentionally not needed.
- [ ] Regression test for bug fix exists or is intentionally not needed.

## Reviewer Notes

What should reviewers pay special attention to?
