# Architecture

The template follows a simple modular monolith structure:

- `App`: app startup, composition, and technical cross-cutting services
- `Features`: SwiftUI screens and related presentation logic
- `DesignSystem`: small design tokens and reusable styles
- `Resources`: privacy manifest and resources

Add domain-specific modules only when needed. The architecture rules in
`scripts/check_architecture.sh` mainly prevent UI, persistence, and networking access
from being mixed without clear boundaries.
