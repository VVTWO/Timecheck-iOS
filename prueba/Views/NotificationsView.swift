import SwiftUI

struct NotificationsView: View {

    @State private var selectedFilter = "Todas"
    @State private var readIds: Set<UUID> = []

    private let filters: [(title: String, icon: String, tag: String)] = [
        ("Todas",         "bell.fill",                      "Todas"),
        ("Asistencia",    "checkmark.circle.fill",          "Asistencia"),
        ("Recordatorios", "clock.badge.exclamationmark.fill","Recordatorios"),
        ("Sistema",       "gearshape.fill",                 "Sistema"),
    ]

    private let allNotifications: [NotificationItem] = [
        NotificationItem(icon: "clock.badge.exclamationmark.fill", title: "Recordatorio de Asistencia",  message: "No olvides registrar tu entrada al llegar a la oficina",    time: "08:00",  isUnread: true),
        NotificationItem(icon: "exclamationmark.triangle.fill",    title: "Retardo Registrado",          message: "Se registró un retardo de 15 minutos hoy",                  time: "08:15",  isUnread: true),
        NotificationItem(icon: "checkmark.circle.fill",            title: "Asistencia Confirmada",       message: "Tu asistencia del día ha sido confirmada correctamente",     time: "17:00",  isUnread: false),
        NotificationItem(icon: "clock.badge.exclamationmark.fill", title: "Recordatorio de Salida",      message: "Recuerda registrar tu salida antes de irte",                 time: "16:45",  isUnread: true),
        NotificationItem(icon: "chart.bar.fill",                   title: "Reporte Mensual Listo",       message: "Tu reporte de asistencia de diciembre está disponible",      time: "Ayer",   isUnread: false),
        NotificationItem(icon: "calendar.badge.clock",             title: "Reunión Programada",          message: "Reunión de equipo mañana a las 10:00 AM en sala B",          time: "Ayer",   isUnread: false),
        NotificationItem(icon: "person.badge.plus.fill",           title: "Evaluación Pendiente",        message: "Tienes una evaluación de desempeño pendiente esta semana",   time: "Lun",    isUnread: true),
        NotificationItem(icon: "gearshape.2.fill",                 title: "Horario Actualizado",         message: "Se actualizó tu horario de trabajo para el próximo mes",     time: "Lun",    isUnread: false),
        NotificationItem(icon: "star.fill",                        title: "Meta Cumplida",               message: "¡Felicidades! Lograste 100% de asistencia este mes",         time: "Dom",    isUnread: false),
        NotificationItem(icon: "doc.text.fill",                    title: "Política Actualizada",        message: "Nueva política de trabajo remoto disponible en el portal",   time: "Sáb",    isUnread: false),
    ]

    private func tag(for notif: NotificationItem) -> String {
        switch notif.icon {
        case "checkmark.circle.fill", "exclamationmark.triangle.fill", "clock.badge.exclamationmark.fill":
            return "Asistencia"
        case "clock.badge.exclamationmark.fill", "calendar.badge.clock":
            return "Recordatorios"
        default:
            return "Sistema"
        }
    }

    private var filtered: [NotificationItem] {
        guard selectedFilter != "Todas" else { return allNotifications }
        return allNotifications.filter { tag(for: $0) == selectedFilter }
    }

    private var unreadCount: Int {
        allNotifications.filter { $0.isUnread && !readIds.contains($0.id) }.count
    }

    // Agrupar por tiempo
    private var grouped: [(header: String, items: [NotificationItem])] {
        let today    = filtered.filter { ["08:00","08:15","17:00","16:45"].contains($0.time) }
        let yesterday = filtered.filter { $0.time == "Ayer" }
        let week     = filtered.filter { ["Lun","Dom","Sáb"].contains($0.time) }
        var result: [(String, [NotificationItem])] = []
        if !today.isEmpty     { result.append(("Hoy", today)) }
        if !yesterday.isEmpty { result.append(("Ayer", yesterday)) }
        if !week.isEmpty      { result.append(("Esta semana", week)) }
        return result
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                headerSection
                filterChips
                LazyVStack(spacing: 20, pinnedViews: []) {
                    ForEach(grouped, id: \.header) { group in
                        groupSection(header: group.header, items: group.items)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 16)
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
                    HStack(spacing: 10) {
                        Text("Notificaciones")
                            .font(.system(size: 26, weight: .bold))
                            .foregroundColor(.white)
                        if unreadCount > 0 {
                            Text("\(unreadCount)")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(AppTheme.purplePrimary)
                                .frame(minWidth: 22, minHeight: 22)
                                .background(Circle().fill(.white))
                        }
                    }
                    Text("Mantente al día con las novedades")
                        .font(.system(size: 13))
                        .foregroundColor(.white.opacity(0.75))
                }
                Spacer()
                Button {
                    withAnimation(.spring(response: 0.4)) {
                        readIds = Set(allNotifications.map(\.id))
                    }
                } label: {
                    VStack(spacing: 4) {
                        ZStack {
                            Circle()
                                .fill(.white.opacity(0.2))
                                .frame(width: 44, height: 44)
                            Image(systemName: "checkmark.circle.fill")
                                .font(.system(size: 20))
                                .foregroundColor(.white)
                        }
                        Text("Leer todo")
                            .font(.system(size: 10))
                            .foregroundColor(.white.opacity(0.8))
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 20)
        }
    }

    // MARK: - Filter chips
    private var filterChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(filters, id: \.title) { f in
                    let count = f.title == "Todas"
                        ? allNotifications.filter { $0.isUnread && !readIds.contains($0.id) }.count
                        : allNotifications.filter { tag(for: $0) == f.tag && $0.isUnread && !readIds.contains($0.id) }.count
                    let isActive = selectedFilter == f.title

                    Button {
                        withAnimation(.spring(response: 0.3)) { selectedFilter = f.title }
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: f.icon)
                                .font(.system(size: 12))
                            Text(f.title)
                                .font(.system(size: 13, weight: .medium))
                            if count > 0 {
                                Text("\(count)")
                                    .font(.system(size: 11, weight: .bold))
                                    .foregroundColor(isActive ? AppTheme.purplePrimary : .white)
                                    .frame(minWidth: 18, minHeight: 18)
                                    .background(Circle().fill(isActive ? .white : AppTheme.purplePrimary))
                            }
                        }
                        .foregroundColor(isActive ? .white : AppTheme.purplePrimary)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(
                            Capsule()
                                .fill(isActive ? AppTheme.purplePrimary : .white)
                                .shadow(color: .black.opacity(0.06), radius: 4, y: 2)
                        )
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
        }
        .background(Color(hex: "#F8F5FC"))
    }

    // MARK: - Group section
    private func groupSection(header: String, items: [NotificationItem]) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(header)
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(AppTheme.textSecondary)
                .padding(.leading, 4)

            ForEach(items) { notif in
                notificationRow(notif: notif)
                    .swipeActions(edge: .leading, allowsFullSwipe: true) {
                        Button {
                            let id = notif.id
                            withAnimation { _ = readIds.insert(id) }
                        } label: {
                            Label("Leida", systemImage: "checkmark.circle.fill")
                        }
                        .tint(AppTheme.purplePrimary)
                    }
            }
        }
    }

    // MARK: - Notification row
    private func notificationRow(notif: NotificationItem) -> some View {
        let isRead = readIds.contains(notif.id)
        let isUnread = notif.isUnread && !isRead

        return HStack(spacing: 14) {
            // Ícono
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(iconColor(notif.icon).opacity(isUnread ? 0.15 : 0.07))
                    .frame(width: 48, height: 48)
                Image(systemName: notif.icon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(iconColor(notif.icon).opacity(isUnread ? 1 : 0.5))
            }

            // Contenido
            VStack(alignment: .leading, spacing: 4) {
                HStack(alignment: .top) {
                    Text(notif.title)
                        .font(.system(size: 14, weight: isUnread ? .bold : .medium))
                        .foregroundColor(isUnread ? AppTheme.textPrimary : AppTheme.textSecondary)
                        .lineLimit(1)
                    Spacer()
                    Text(notif.time)
                        .font(.system(size: 11))
                        .foregroundColor(AppTheme.textSecondary)
                }
                Text(notif.message)
                    .font(.system(size: 12))
                    .foregroundColor(AppTheme.textSecondary)
                    .lineLimit(2)
            }

            // Indicador no leída
            if isUnread {
                Circle()
                    .fill(AppTheme.purplePrimary)
                    .frame(width: 8, height: 8)
            }
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(isUnread ? .white : Color(hex: "#F8F5FC"))
                .shadow(color: isUnread ? AppTheme.purplePrimary.opacity(0.08) : .clear, radius: 8, y: 3)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(isUnread ? AppTheme.purpleBorder : Color.clear, lineWidth: 1)
        )
    }

    private func iconColor(_ icon: String) -> Color {
        switch icon {
        case "checkmark.circle.fill":             return Color(hex: "#4CAF50")
        case "exclamationmark.triangle.fill":     return AppTheme.orangePrimary
        case "clock.badge.exclamationmark.fill":  return AppTheme.purplePrimary
        case "star.fill":                         return Color(hex: "#FF9800")
        case "chart.bar.fill":                    return AppTheme.purpleLight
        case "person.badge.plus.fill":            return AppTheme.purpleDark
        case "calendar.badge.clock":              return Color(hex: "#26C6DA")
        default:                                  return AppTheme.textSecondary
        }
    }
}
