import SwiftUI

struct AppTheme {
    static let purplePrimary = Color(hex: "#7B1FA2")
    static let purpleLight = Color(hex: "#9C4DCC")
    static let purpleDark = Color(hex: "#4A148C")
    static let purpleSurface = Color(hex: "#F3E5F5")
    static let purpleBorder = Color(hex: "#E1BEE7")
    static let orangePrimary = Color(hex: "#FF6B35")
    static let orangeSurface = Color(hex: "#FFF3E0")
    static let orangeBorder = Color(hex: "#FFB74D")
    static let textPrimary = Color(hex: "#2D2D2D")
    static let textSecondary = Color(hex: "#757575")
    static let surfaceLight = Color(hex: "#FAFAFA")
    static let dangerRed = Color(hex: "#E53E3E")
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
