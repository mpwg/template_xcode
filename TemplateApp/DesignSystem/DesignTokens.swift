import SwiftUI

enum ColorToken {
    enum Core {
        static let background = Color(hex: "#F7F7F4")
        static let surface = Color(hex: "#FFFFFF")
        static let surfaceMuted = Color(hex: "#EFEFEA")
        static let ink = Color(hex: "#202124")
        static let inkSecondary = Color(hex: "#5F6368")
        static let inkTertiary = Color(hex: "#8A8F98")
        static let inverse = Color(hex: "#FFFFFF")
        static let brand = Color(hex: "#256D85")
        static let brandSoft = Color(hex: "#D7EEF2")
        static let accent = Color(hex: "#D68C45")
        static let border = Color(hex: "#DFE1E5")
        static let success = Color(hex: "#2F855A")
        static let warning = Color(hex: "#B7791F")
        static let error = Color(hex: "#C53030")
    }

    static let backgroundPrimary = Core.background
    static let backgroundElevated = Core.surface
    static let backgroundSecondary = Core.surfaceMuted
    static let textPrimary = Core.ink
    static let textSecondary = Core.inkSecondary
    static let textTertiary = Core.inkTertiary
    static let textInverse = Core.inverse
    static let brandPrimary = Core.brand
    static let brandSecondary = Core.brandSoft
    static let brandAccent = Core.accent
    static let borderSubtle = Core.border
    static let feedbackSuccess = Core.success
    static let feedbackWarning = Core.warning
    static let feedbackError = Core.error
}

enum TypographyToken {
    static let largeTitle = Font.system(.largeTitle, design: .rounded).weight(.semibold)
    static let headline = Font.system(.headline, design: .rounded).weight(.medium)
    static let body = Font.system(.body)
    static let bodyEmphasized = Font.system(.body).weight(.medium)
    static let footnote = Font.system(.footnote)
    static let button = Font.system(.body).weight(.semibold)
}

enum SpacingToken {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let xl: CGFloat = 24
    static let xxl: CGFloat = 32
    static let section: CGFloat = 28
}

enum RadiusToken {
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
}

private extension Color {
    init(hex: String) {
        let value = hex.trimmingCharacters(in: CharacterSet(charactersIn: "#"))
        var rgb: UInt64 = 0
        Scanner(string: value).scanHexInt64(&rgb)

        self.init(
            .sRGB,
            red: Double((rgb >> 16) & 0xFF) / 255,
            green: Double((rgb >> 8) & 0xFF) / 255,
            blue: Double(rgb & 0xFF) / 255,
            opacity: 1
        )
    }
}
