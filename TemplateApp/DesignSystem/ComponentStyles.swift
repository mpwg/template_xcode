import SwiftUI

struct CardStyleModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(SpacingToken.lg)
            .background(ColorToken.backgroundElevated)
            .clipShape(RoundedRectangle(cornerRadius: RadiusToken.md, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: RadiusToken.md, style: .continuous)
                    .stroke(ColorToken.borderSubtle, lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.04), radius: 10, x: 0, y: 5)
    }
}

extension View {
    func templateCard() -> some View {
        modifier(CardStyleModifier())
    }
}
