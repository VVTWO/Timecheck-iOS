import SwiftUI
import Combine

@MainActor
final class CategoriesViewModel: ObservableObject {
    @Published var searchText = ""
    @Published var selectedTag = "Todos"

    let tags = ["Todos", "Reportes", "Asistencia", "Solicitudes"]

    let categories: [AppCategory] = [
        AppCategory(title: "Reporte Mensual",  icon: "chart.bar.fill",             color: AppTheme.purplePrimary, tag: "Reportes",    description: "Estadísticas del mes"),
        AppCategory(title: "Reporte Semanal",  icon: "chart.line.uptrend.xyaxis",  color: AppTheme.purpleLight,   tag: "Reportes",    description: "Estadísticas de la semana"),
        AppCategory(title: "Reporte Anual",    icon: "chart.pie.fill",             color: AppTheme.purpleDark,    tag: "Reportes",    description: "Resumen del año"),
        AppCategory(title: "Horarios",         icon: "clock.fill",                 color: AppTheme.orangePrimary, tag: "Asistencia",  description: "Ver mis horarios"),
        AppCategory(title: "Registro QR",      icon: "qrcode.viewfinder",          color: Color(hex: "#4CAF50"),  tag: "Asistencia",  description: "Marcar asistencia"),
        AppCategory(title: "Vacaciones",       icon: "beach.umbrella.fill",        color: Color(hex: "#26C6DA"),  tag: "Solicitudes", description: "Solicitar días libres"),
    ]

    var filtered: [AppCategory] {
        categories.filter { cat in
            let matchesTag    = selectedTag == "Todos" || cat.tag == selectedTag
            let matchesSearch = searchText.isEmpty || cat.title.localizedCaseInsensitiveContains(searchText)
            return matchesTag && matchesSearch
        }
    }
}
