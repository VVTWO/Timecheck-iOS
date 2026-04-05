import SwiftUI

struct SettingsView: View {
    @State private var notificationsOn = true
    @State private var biometricOn = false
    @State private var locationOn = true
    @State private var darkModeOn = false

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                headerSection
                accountSection
                attendanceSection
                generalSection
                logoutSection
                Spacer(minLength: 28)
            }
        }
        .background(Color(hex: "#F8F5FC"))
    }

    // MARK: - Header
    private var headerSection: some View {
        ZStack {
            LinearGradient(
                colors: [AppTheme.purpleDark, AppTheme.purplePrimary, AppTheme.purpleLight],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Configuración")
                        .font(.system(size: 26, weight: .bold))
                        .foregroundColor(.white)
                    Text("Personaliza tu experiencia")
                        .font(.system(size: 13))
                        .foregroundColor(.white.opacity(0.75))
                }
                Spacer()
                ZStack {
                    Circle()
                        .fill(.white.opacity(0.2))
                        .frame(width: 44, height: 44)
                    Image(systemName: "gearshape.2.fill")
                        .font(.system(size: 18))
                        .foregroundColor(.white)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 24)
        }
    }

    // MARK: - Cuenta
    private var accountSection: some View {
        sectionCard(title: "Cuenta", icon: "person.circle.fill", color: AppTheme.purplePrimary) {
            toggleRow(
                icon: "bell.badge.fill", color: AppTheme.purplePrimary,
                title: "Notificaciones",
                subtitle: "Recordatorios de entrada y salida",
                isOn: $notificationsOn
            )
            divider
            toggleRow(
                icon: "faceid", color: Color(hex: "#26C6DA"),
                title: "Autenticación Biométrica",
                subtitle: "Usar Face ID o huella dactilar",
                isOn: $biometricOn
            )
            divider
            toggleRow(
                icon: "moon.fill", color: AppTheme.purpleDark,
                title: "Modo Oscuro",
                subtitle: "Cambiar apariencia de la app",
                isOn: $darkModeOn
            )
        }
    }

    // MARK: - Asistencia
    private var attendanceSection: some View {
        sectionCard(title: "Asistencia", icon: "clock.badge.checkmark.fill", color: AppTheme.orangePrimary) {
            scheduleRow(icon: "arrow.right.to.line.circle.fill", color: AppTheme.purplePrimary,
                        label: "Horario de Entrada", value: "09:00 AM")
            divider
            scheduleRow(icon: "arrow.left.to.line.circle.fill", color: AppTheme.purpleDark,
                        label: "Horario de Salida", value: "06:00 PM")
            divider
            scheduleRow(icon: "timer", color: AppTheme.orangePrimary,
                        label: "Tolerancia", value: "15 minutos")
            divider
            toggleRow(
                icon: "location.fill", color: Color(hex: "#4CAF50"),
                title: "Seguimiento de Ubicación",
                subtitle: "Verificar ubicación al registrar asistencia",
                isOn: $locationOn
            )
        }
    }

    // MARK: - General
    private var generalSection: some View {
        sectionCard(title: "General", icon: "slider.horizontal.3", color: AppTheme.purpleLight) {
            actionRow(icon: "globe", color: Color(hex: "#26C6DA"),
                      title: "Idioma", detail: "Español")
            divider
            actionRow(icon: "questionmark.circle.fill", color: AppTheme.purpleLight,
                      title: "Ayuda y Soporte", detail: nil)
            divider
            actionRow(icon: "info.circle.fill", color: AppTheme.textSecondary,
                      title: "Acerca de", detail: "v1.2.0")
        }
    }

    // MARK: - Logout
    private var logoutSection: some View {
        Button {} label: {
            HStack(spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(AppTheme.dangerRed.opacity(0.12))
                        .frame(width: 34, height: 34)
                    Image(systemName: "rectangle.portrait.and.arrow.right")
                        .font(.system(size: 14))
                        .foregroundColor(AppTheme.dangerRed)
                }
                Text("Cerrar Sesión")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(AppTheme.dangerRed)
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(AppTheme.dangerRed.opacity(0.4))
            }
            .padding(18)
        }
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(.white)
                .shadow(color: .black.opacity(0.05), radius: 10, y: 4)
        )
        .padding(.horizontal, 16)
        .padding(.top, 16)
    }

    // MARK: - Helpers
    private func sectionCard<Content: View>(title: String, icon: String, color: Color, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(color)
                Text(title)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(AppTheme.textPrimary)
            }
            content()
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(.white)
                .shadow(color: .black.opacity(0.05), radius: 10, y: 4)
        )
        .padding(.horizontal, 16)
        .padding(.top, 16)
    }

    private func toggleRow(icon: String, color: Color, title: String, subtitle: String, isOn: Binding<Bool>) -> some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(color.opacity(0.12))
                    .frame(width: 34, height: 34)
                Image(systemName: icon)
                    .font(.system(size: 14))
                    .foregroundColor(color)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(AppTheme.textPrimary)
                Text(subtitle)
                    .font(.system(size: 11))
                    .foregroundColor(AppTheme.textSecondary)
            }
            Spacer()
            Toggle("", isOn: isOn)
                .tint(AppTheme.purplePrimary)
                .labelsHidden()
                .scaleEffect(0.85)
        }
        .padding(.vertical, 6)
    }

    private func scheduleRow(icon: String, color: Color, label: String, value: String) -> some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(color.opacity(0.12))
                    .frame(width: 34, height: 34)
                Image(systemName: icon)
                    .font(.system(size: 14))
                    .foregroundColor(color)
            }
            Text(label)
                .font(.system(size: 14))
                .foregroundColor(AppTheme.textSecondary)
            Spacer()
            Text(value)
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(AppTheme.textPrimary)
        }
        .padding(.vertical, 8)
    }

    private func actionRow(icon: String, color: Color, title: String, detail: String?) -> some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(color.opacity(0.12))
                    .frame(width: 34, height: 34)
                Image(systemName: icon)
                    .font(.system(size: 14))
                    .foregroundColor(color)
            }
            Text(title)
                .font(.system(size: 14))
                .foregroundColor(AppTheme.textPrimary)
            Spacer()
            if let detail {
                Text(detail)
                    .font(.system(size: 13))
                    .foregroundColor(AppTheme.textSecondary)
            }
            Image(systemName: "chevron.right")
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(AppTheme.textSecondary.opacity(0.4))
        }
        .padding(.vertical, 8)
    }

    private var divider: some View {
        Divider()
            .background(Color.black.opacity(0.05))
            .padding(.leading, 48)
    }
}
