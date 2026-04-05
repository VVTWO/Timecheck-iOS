import SwiftUI

struct AppModule: Identifiable, Equatable {
    let id: Int
    let title: String
    let description: String
    let icon: String
    let color: Color

    static func == (lhs: AppModule, rhs: AppModule) -> Bool { lhs.id == rhs.id }

    static let all: [AppModule] = [
        AppModule(id: 0,  title: "Registro",      description: "Entrada y salida",        icon: "clock.badge.checkmark.fill",      color: AppTheme.purplePrimary),
        AppModule(id: 1,  title: "Herramientas",  description: "Configuración y utilidades", icon: "gearshape.2.fill",               color: AppTheme.purpleLight),
        AppModule(id: 2,  title: "Perfil",         description: "Mi información",           icon: "person.crop.circle.fill",         color: AppTheme.purpleDark),
        AppModule(id: 3,  title: "Reportes",       description: "Historial de asistencia",  icon: "chart.bar.xaxis",                 color: AppTheme.orangePrimary),
        AppModule(id: 4,  title: "Compensación",   description: "Nómina y beneficios",      icon: "dollarsign.circle.fill",          color: Color(hex: "#4CAF50")),
        AppModule(id: 5,  title: "Mis talentos",   description: "Desarrollo personal",      icon: "star.fill",                       color: Color(hex: "#FF9800")),
        AppModule(id: 6,  title: "Funciones",      description: "Mis responsabilidades",    icon: "list.bullet.rectangle.fill",     color: Color(hex: "#E53E3E")),
        AppModule(id: 7,  title: "Tareas",         description: "Pendientes del día",       icon: "checkmark.square.fill",           color: AppTheme.purplePrimary),
        AppModule(id: 8,  title: "Formador",       description: "Cursos y capacitación",   icon: "book.closed.fill",                color: AppTheme.purpleLight),
        AppModule(id: 9,  title: "Reclutalia",     description: "Proceso de selección",    icon: "person.badge.plus.fill",          color: AppTheme.orangePrimary),
        AppModule(id: 10, title: "Principios",     description: "Valores corporativos",    icon: "lightbulb.fill",                  color: Color(hex: "#FF9800")),
        AppModule(id: 11, title: "Indicadores",    description: "KPIs y métricas",         icon: "chart.xyaxis.line",               color: Color(hex: "#4CAF50")),
        AppModule(id: 12, title: "Vacaciones",     description: "Solicitar días libres",   icon: "beach.umbrella.fill",             color: Color(hex: "#26C6DA")),
        AppModule(id: 13, title: "Directorio",     description: "Colaboradores",           icon: "person.2.fill",                   color: AppTheme.purpleDark),
        AppModule(id: 14, title: "Notificaciones", description: "Avisos y alertas",        icon: "bell.badge.fill",                 color: Color(hex: "#E53E3E")),
    ]
}



struct Conversation: Identifiable {
    let id = UUID()
    let userName: String
    let lastMessage: String
    let time: String
    let unreadCount: Int
    let isOnline: Bool
}

struct FrequentContact: Identifiable {
    let id = UUID()
    let name: String
    let isOnline: Bool
}

struct NotificationItem: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let message: String
    let time: String
    let isUnread: Bool
}

struct NotificationFilter: Identifiable {
    let id = UUID()
    let title: String
    let count: Int
    let icon: String
    let isSelected: Bool
}

struct CategoryItem: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let description: String
}

struct AttendanceRecord {
    let type: AttendanceType
    let entryTime: String
    let exitTime: String
}

enum AttendanceType {
    case present, late, absent

    var color: Color {
        switch self {
        case .present: return Color(hex: "#4CAF50")
        case .late: return Color(hex: "#FF9800")
        case .absent: return Color(hex: "#F44336")
        }
    }

    var label: String {
        switch self {
        case .present: return "✅ Asistencia correcta"
        case .late: return "⚠️ Retardo"
        case .absent: return "❌ Falta"
        }
    }
}
