import SwiftUI

struct ProfileView: View {
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                headerSection
                infoSection
                statsSection
                actionsSection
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
            VStack(spacing: 16) {
                // Avatar + datos
                HStack(spacing: 18) {
                    ZStack {
                        Circle()
                            .stroke(
                                LinearGradient(
                                    colors: [.white, .white.opacity(0.4)],
                                    startPoint: .top,
                                    endPoint: .bottom
                                ),
                                lineWidth: 3
                            )
                            .frame(width: 86, height: 86)

                        Image("cara")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 80, height: 80)
                            .clipShape(Circle())
                            .shadow(color: .black.opacity(0.2), radius: 8, y: 4)
                    }

                    VStack(alignment: .leading, spacing: 5) {
                        Text("Marlen Miranda")
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(.white)
                        Text("Psicólogo Organizacional")
                            .font(.system(size: 13))
                            .foregroundColor(.white.opacity(0.85))
                        HStack(spacing: 6) {
                            Image(systemName: "building.2.fill")
                                .font(.system(size: 11))
                                .foregroundColor(.white.opacity(0.7))
                            Text("Tecnología · EMP001234")
                                .font(.system(size: 12))
                                .foregroundColor(.white.opacity(0.75))
                        }
                    }
                    Spacer()
                }

                // Stats glassmorphism
                HStack(spacing: 0) {
                    statPill(value: "22", label: "Asistencias",
                             icon: "checkmark.circle.fill", color: Color(hex: "#A5D6A7"))
                    Rectangle().fill(.white.opacity(0.25)).frame(width: 1, height: 36)
                    statPill(value: "2", label: "Retardos",
                             icon: "clock.badge.exclamationmark.fill", color: Color(hex: "#FFCC80"))
                    Rectangle().fill(.white.opacity(0.25)).frame(width: 1, height: 36)
                    statPill(value: "0", label: "Faltas",
                             icon: "xmark.circle.fill", color: Color(hex: "#EF9A9A"))
                }
                .padding(.vertical, 14)
                .background(.white.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 14))
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 24)
        }
    }

    private func statPill(value: String, label: String, icon: String, color: Color) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon).font(.system(size: 16)).foregroundColor(color)
            VStack(alignment: .leading, spacing: 1) {
                Text(value).font(.system(size: 18, weight: .bold)).foregroundColor(.white)
                Text(label).font(.system(size: 10)).foregroundColor(.white.opacity(0.7))
            }
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Info personal
    private var infoSection: some View {
        sectionCard(title: "Información Personal", icon: "person.text.rectangle.fill") {
            VStack(spacing: 0) {
                infoRow(icon: "envelope.fill",    color: AppTheme.purplePrimary, label: "Email",        value: "marlene.garcia@empresa.com")
                divider
                infoRow(icon: "phone.fill",       color: Color(hex: "#4CAF50"),  label: "Teléfono",     value: "+52 55 1234 5678")
                divider
                infoRow(icon: "building.2.fill",  color: AppTheme.orangePrimary, label: "Departamento", value: "Tecnología")
                divider
                infoRow(icon: "calendar.badge.plus", color: Color(hex: "#26C6DA"), label: "Ingreso",    value: "15 Enero 2022")
            }
        }
    }

    // MARK: - Stats del mes
    private var statsSection: some View {
        sectionCard(title: "Estadísticas del Mes", icon: "chart.bar.fill") {
            HStack(spacing: 12) {
                statCard(value: "22", label: "Asistencias", color: AppTheme.purplePrimary, icon: "checkmark.circle.fill")
                statCard(value: "2",  label: "Retardos",    color: AppTheme.orangePrimary, icon: "clock.badge.exclamationmark.fill")
                statCard(value: "0",  label: "Faltas",      color: AppTheme.dangerRed,     icon: "xmark.circle.fill")
            }
        }
    }

    // MARK: - Acciones
    private var actionsSection: some View {
        sectionCard(title: "Acciones", icon: "ellipsis.circle.fill") {
            VStack(spacing: 0) {
                actionRow(icon: "pencil.circle.fill",  color: AppTheme.purplePrimary, title: "Editar Perfil")
                divider
                actionRow(icon: "lock.rotation",       color: AppTheme.purpleLight,   title: "Cambiar Contraseña")
                divider
                actionRow(icon: "bell.badge.fill",     color: AppTheme.orangePrimary, title: "Preferencias de Notificación")
                divider
                actionRow(icon: "rectangle.portrait.and.arrow.right",
                                                       color: AppTheme.dangerRed,     title: "Cerrar Sesión", isDestructive: true)
            }
        }
    }

    // MARK: - Helpers
    private func sectionCard<Content: View>(title: String, icon: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(AppTheme.purplePrimary)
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

    private func infoRow(icon: String, color: Color, label: String, value: String) -> some View {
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
                Text(label)
                    .font(.system(size: 11))
                    .foregroundColor(AppTheme.textSecondary)
                Text(value)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(AppTheme.textPrimary)
            }
            Spacer()
        }
        .padding(.vertical, 8)
    }

    private func statCard(value: String, label: String, color: Color, icon: String) -> some View {
        VStack(spacing: 8) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(color.opacity(0.1))
                    .frame(width: 44, height: 44)
                Image(systemName: icon)
                    .font(.system(size: 18))
                    .foregroundColor(color)
            }
            Text(value)
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(color)
            Text(label)
                .font(.system(size: 11))
                .foregroundColor(AppTheme.textSecondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(color.opacity(0.05))
        )
    }

    private func actionRow(icon: String, color: Color, title: String, isDestructive: Bool = false) -> some View {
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
                .font(.system(size: 15, weight: isDestructive ? .semibold : .regular))
                .foregroundColor(isDestructive ? AppTheme.dangerRed : AppTheme.textPrimary)
            Spacer()
            Image(systemName: "chevron.right")
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(AppTheme.textSecondary.opacity(0.4))
        }
        .padding(.vertical, 10)
    }

    private var divider: some View {
        Divider()
            .background(Color.black.opacity(0.05))
            .padding(.leading, 48)
    }
}
