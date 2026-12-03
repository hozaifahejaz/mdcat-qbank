import SwiftUI

/// The app's colours: the website's new-look tokens, light and dark, switching with the phone's setting.
enum Theme {
    private static func c(_ light: UInt32, _ dark: UInt32) -> Color {
        Color(UIColor { $0.userInterfaceStyle == .dark ? UIColor(hex: dark) : UIColor(hex: light) })
    }

    static let bg = c(0xFAFAFA, 0x0C0D0F)
    static let card = c(0xFFFFFF, 0x16171A)
    static let bar = c(0xF1F1F3, 0x141518)
    static let ink = c(0x0F1115, 0xF2F2F0)
    static let muted = c(0x6B6F76, 0x9A9CA3)
    static let faint = c(0x8D9097, 0x5D6068)
    static let line = c(0xECECEC, 0x26272C)
    static let outline = c(0xC9CBD1, 0x3A3C43)
    static let cardRing = c(0xFFFFFF, 0x222328)
    static let blue = c(0x2F55F0, 0x5B78FF)
    static let blueSoft = c(0xE3E8FF, 0x1A2142)
    static let good = c(0x11804A, 0x48D08A)
    static let goodSoft = c(0xE4F4EA, 0x12271B)
    static let bad = c(0xCC2F2F, 0xFF7272)
    static let badSoft = c(0xFDECEB, 0x2E1717)
    static let warn = c(0xB06A00, 0xF0AA45)
    static let warnSoft = c(0xFFF1DE, 0x2B2112)
    static let english = c(0x7A4FE0, 0xA083FF)
    static let reasoning = c(0xA88700, 0xD9B300)

    /// A subject's colour, as on the website's subject marks.
    static func subject(_ name: String) -> Color {
        let n = name.lowercased()
        if n.hasPrefix("bio") { return good }
        if n.hasPrefix("chem") { return blue }
        if n.hasPrefix("phys") { return warn }
        if n.hasPrefix("eng") { return english }
        if n.hasPrefix("math") { return c(0xD9488B, 0xF06AA8) }
        if n.contains("reason") || n.hasPrefix("logic") { return reasoning }
        return muted
    }
}

extension UIColor {
    convenience init(hex: UInt32) {
        self.init(red: CGFloat((hex >> 16) & 0xFF) / 255, green: CGFloat((hex >> 8) & 0xFF) / 255, blue: CGFloat(hex & 0xFF) / 255, alpha: 1)
    }
}

/// Plus Jakarta Sans, the website's typeface, at sizes that follow the phone's text size setting.
enum Fonts {
    enum W { case regular, medium, semibold, bold, extrabold }

    static func font(_ size: CGFloat, _ w: W = .regular, relativeTo style: Font.TextStyle = .body) -> Font {
        let name = switch w {
        case .regular: "PlusJakartaSans-Regular"
        case .medium: "PlusJakartaSans-Medium"
        case .semibold: "PlusJakartaSans-SemiBold"
        case .bold: "PlusJakartaSans-Bold"
        case .extrabold: "PlusJakartaSans-ExtraBold"
        }
        return .custom(name, size: size, relativeTo: style)
    }

    static let display = font(36, .extrabold, relativeTo: .largeTitle)
    static let hero = font(28, .extrabold, relativeTo: .largeTitle)
    static let title = font(22, .bold, relativeTo: .title2)
    static let heading = font(20, .bold, relativeTo: .title3)
    static let headline = font(17, .bold, relativeTo: .headline)
    static let body = font(16, .regular)
    static let bodyMedium = font(16, .medium)
    static let bodySemibold = font(15, .semibold)
    static let small = font(14, .regular, relativeTo: .subheadline)
    static let label = font(13, .semibold, relativeTo: .footnote)
    static let tiny = font(12, .semibold, relativeTo: .caption)
    static let button = font(16, .bold, relativeTo: .headline)
}
