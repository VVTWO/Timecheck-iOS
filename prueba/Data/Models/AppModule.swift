import SwiftUI

struct AppModule: Identifiable, Equatable {
    let id: Int
    let title: String
    let description: String
    let icon: String
    let color: Color

    static func == (lhs: AppModule, rhs: AppModule) -> Bool { lhs.id == rhs.id }

    static let all: [AppModule] = [
        AppModule(id: 0,  title: "Registro",       description: "Check-in y check-out",       icon: "clock.badge.checkmark.fill",  color: AppTheme.purplePrimary),
        AppModule(id: 1,  title: "Asistencia",      description: "Calendario mensual",         icon: "calendar.badge.clock",        color: AppTheme.purpleLight),
        AppModule(id: 2,  title: "Reportes",        description: "Estadísticas y resúmenes",   icon: "chart.bar.xaxis",             color: AppTheme.orangePrimary),
        AppModule(id: 3,  title: "Perfil",          description: "Mi información",             icon: "person.crop.circle.fill",     color: AppTheme.purpleDark),
        AppModule(id: 4,  title: "Notificaciones",  description: "Avisos y recordatorios",     icon: "bell.badge.fill",             color: Color(hex: "#E53E3E")),
        AppModule(id: 5,  title: "Vacaciones",      description: "Solicitar días libres",      icon: "beach.umbrella.fill",         color: Color(hex: "#26C6DA")),
        AppModule(id: 6,  title: "Indicadores",     description: "KPIs de asistencia",         icon: "chart.xyaxis.line",           color: Color(hex: "#4CAF50")),
        AppModule(id: 7,  title: "Directorio",      description: "Colaboradores",              icon: "person.2.fill",               color: AppTheme.purpleDark),
        AppModule(id: 8,  title: "Tareas",          description: "Pendientes del día",         icon: "checkmark.square.fill",       color: AppTheme.purplePrimary),
        AppModule(id: 9,  title: "Principios",      description: "Valores corporativos",       icon: "lightbulb.fill",              color: Color(hex: "#FF9800")),
    ]
}
