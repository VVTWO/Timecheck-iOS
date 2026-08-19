import SwiftUI

struct AppCategory: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let color: Color
    let tag: String
    let description: String
}
