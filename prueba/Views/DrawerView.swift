import SwiftUI

struct DrawerView: View {
    let onSelect: (MainTabView.DrawerDestination) -> Void
    let onShare: () -> Void
    let onLogout: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            // Header con curva en esquina inferior derecha (bg_header_curve)
            ZStack(alignment: .bottomLeading) {
                LinearGradient(
                    colors: [AppTheme.purplePrimary, AppTheme.purpleDark],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                // Curva en esquina inferior derecha
                .clipShape(HeaderCurveShape())

                VStack(alignment: .center, spacing: 10) {
                    // Foto de perfil real
                    Circle()
                        .fill(Color.white)
                        .frame(width: 80, height: 80)
                        .overlay(
                            Image("cara")
                                .resizable()
                                .scaledToFill()
                                .clipShape(Circle())
                        )
                        .overlay(Circle().stroke(Color.white, lineWidth: 3))
                        .shadow(color: .black.opacity(0.3), radius: 6)

                    Text("MARLEN MIRANDA")
                        .font(.system(size: 17, weight: .bold))
                        .foregroundColor(.white)

                    Text("Psicólogo Organizacional")
                        .font(.system(size: 13))
                        .foregroundColor(.white.opacity(0.9))

                    Text("marlen.miranda@empresa.com")
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.85))
                }
                .frame(maxWidth: .infinity)
                .padding(.top, 48)
                .padding(.bottom, 28)
                .padding(.horizontal, 16)
            }
            .frame(height: 240)

            // Menu items — sin List, directo sobre purple_surface
            VStack(spacing: 0) {
                // Grupo 1
                menuItem(icon: "house.fill", title: "Home", isSelected: true) { onSelect(.home) }
                menuItem(icon: "face.smiling", title: "Profile", isSelected: false) { onSelect(.profile) }
                menuItem(icon: "gearshape", title: "Setting", isSelected: false) { onSelect(.settings) }

                // Separador
                Divider()
                    .background(AppTheme.purpleBorder)
                    .padding(.vertical, 8)

                // Grupo 2
                menuItem(icon: "square.and.arrow.up", title: "Share", isSelected: false) { onShare() }
                menuItem(icon: "rectangle.portrait.and.arrow.right", title: "Logout", isSelected: false) { onLogout() }
            }
            .padding(.top, 8)

            Spacer()
        }
        .background(AppTheme.purpleSurface)
        .ignoresSafeArea(edges: .top)
    }

    private func menuItem(icon: String, title: String, isSelected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 20) {
                Image(systemName: icon)
                    .font(.system(size: 22))
                    .frame(width: 28)
                    .foregroundColor(isSelected ? AppTheme.purplePrimary : AppTheme.textPrimary)

                Text(title)
                    .font(.system(size: 17, weight: isSelected ? .bold : .regular))
                    .foregroundColor(isSelected ? AppTheme.purplePrimary : AppTheme.textPrimary)

                Spacer()
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 16)
            .background(
                isSelected
                    ? AppTheme.purpleSurface
                    : Color.clear
            )
        }
    }
}

// Forma que replica bg_header_curve: esquina inferior derecha redondeada
struct HeaderCurveShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let radius: CGFloat = 64
        path.move(to: CGPoint(x: 0, y: 0))
        path.addLine(to: CGPoint(x: rect.maxX, y: 0))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - radius))
        path.addQuadCurve(
            to: CGPoint(x: rect.maxX - radius, y: rect.maxY),
            control: CGPoint(x: rect.maxX, y: rect.maxY)
        )
        path.addLine(to: CGPoint(x: 0, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}
