import SwiftUI

// MARK: - Model
struct Category: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let color: Color
    let tag: String
    let description: String
}

// MARK: - View
struct CategoriesView: View {
    @State private var searchText = ""
    @State private var selectedTag = "Todos"

    private let tags = ["Todos", "Reportes", "Asistencia", "Solicitudes", "Herramientas"]

    private let categories: [Category] = [
        Category(title: "Reporte Mensual",    icon: "chart.bar.fill",                  color: AppTheme.purplePrimary, tag: "Reportes",     description: "Estadísticas del mes"),
        Category(title: "Reporte Semanal",    icon: "chart.line.uptrend.xyaxis",        color: AppTheme.purpleLight,   tag: "Reportes",     description: "Estadísticas de la semana"),
        Category(title: "Reporte Anual",      icon: "chart.pie.fill",                   color: AppTheme.purpleDark,    tag: "Reportes",     description: "Resumen del año"),
        Category(title: "Horarios",           icon: "clock.fill",                       color: AppTheme.orangePrimary, tag: "Asistencia",   description: "Configurar horarios"),
        Category(title: "Permisos",           icon: "lock.open.fill",                   color: Color(hex: "#E53E3E"),   tag: "Asistencia",   description: "Gestionar accesos"),
        Category(title: "Registro QR",        icon: "qrcode.viewfinder",                color: Color(hex: "#4CAF50"),   tag: "Asistencia",   description: "Marcar asistencia"),
        Category(title: "Vacaciones",         icon: "beach.umbrella.fill",              color: Color(hex: "#26C6DA"),   tag: "Solicitudes",  description: "Solicitar días libres"),
        Category(title: "Incapacidad",        icon: "cross.case.fill",                  color: Color(hex: "#FF9800"),   tag: "Solicitudes",  description: "Reportar incapacidad"),
        Category(title: "Home Office",        icon: "house.and.flag.fill",              color: AppTheme.purplePrimary, tag: "Solicitudes",  description: "Trabajo remoto"),
        Category(title: "Exportar",           icon: "square.and.arrow.up.fill",         color: AppTheme.purpleLight,   tag: "Herramientas", description: "Exportar datos"),
        Category(title: "Respaldo",           icon: "externaldrive.fill.badge.checkmark",color: Color(hex: "#4CAF50"),  tag: "Herramientas", description: "Crear respaldo"),
        Category(title: "Configuración",      icon: "gearshape.2.fill",                 color: AppTheme.textSecondary, tag: "Herramientas", description: "Ajustes del sistema"),
    ]

    private var filtered: [Category] {
        categories.filter { cat in
            let matchesTag = selectedTag == "Todos" || cat.tag == selectedTag
            let matchesSearch = searchText.isEmpty || cat.title.localizedCaseInsensitiveContains(searchText)
            return matchesTag && matchesSearch
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            headerSection
            filterChips
            ScrollView(showsIndicators: false) {
                categoryGrid
                    .padding(.horizontal, 16)
                    .padding(.vertical, 16)
            }
            .background(Color(hex: "#F8F5FC"))
        }
    }

    // MARK: Header
    private var headerSection: some View {
        ZStack {
            LinearGradient(
                colors: [AppTheme.purpleDark, AppTheme.purplePrimary],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            VStack(spacing: 16) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Categorías")
                            .font(.system(size: 26, weight: .bold))
                            .foregroundColor(.white)
                        Text("\(categories.count) módulos disponibles")
                            .font(.system(size: 13))
                            .foregroundColor(.white.opacity(0.75))
                    }
                    Spacer()
                    ZStack {
                        Circle()
                            .fill(.white.opacity(0.15))
                            .frame(width: 44, height: 44)
                        Image(systemName: "square.grid.2x2.fill")
                            .font(.system(size: 18))
                            .foregroundColor(.white)
                    }
                }

                // Buscador
                HStack(spacing: 10) {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(AppTheme.textSecondary)
                    TextField("Buscar categoría...", text: $searchText)
                        .font(.system(size: 15))
                }
                .padding(12)
                .background(RoundedRectangle(cornerRadius: 12).fill(.white))
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 20)
        }
    }

    // MARK: Filter chips
    private var filterChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(tags, id: \.self) { tag in
                    Button { withAnimation(.spring(response: 0.3)) { selectedTag = tag } } label: {
                        Text(tag)
                            .font(.system(size: 13, weight: .medium))
                            .foregroundColor(selectedTag == tag ? .white : AppTheme.purplePrimary)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(
                                Capsule()
                                    .fill(selectedTag == tag ? AppTheme.purplePrimary : .white)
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

    // MARK: Grid
    private var categoryGrid: some View {
        LazyVGrid(
            columns: [GridItem(.flexible()), GridItem(.flexible())],
            spacing: 14
        ) {
            ForEach(filtered) { cat in
                CategoryCard(category: cat)
            }
        }
    }
}

// MARK: - Category Card
struct CategoryCard: View {
    let category: Category
    @State private var pressed = false

    var body: some View {
        HStack(spacing: 14) {
            // Ícono
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(category.color.opacity(0.12))
                    .frame(width: 52, height: 52)
                Image(systemName: category.icon)
                    .font(.system(size: 22, weight: .medium))
                    .foregroundColor(category.color)
            }

            // Texto
            VStack(alignment: .leading, spacing: 3) {
                Text(category.title)
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(AppTheme.textPrimary)
                    .lineLimit(2)
                Text(category.description)
                    .font(.system(size: 11))
                    .foregroundColor(AppTheme.textSecondary)
                    .lineLimit(1)

                // Tag pill
                Text(category.tag)
                    .font(.system(size: 10, weight: .medium))
                    .foregroundColor(category.color)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(Capsule().fill(category.color.opacity(0.1)))
            }

            Spacer(minLength: 0)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(.white)
                .shadow(color: .black.opacity(0.05), radius: 8, y: 3)
        )
        .scaleEffect(pressed ? 0.96 : 1.0)
        .onTapGesture {
            withAnimation(.spring(response: 0.2, dampingFraction: 0.6)) { pressed = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                withAnimation(.spring(response: 0.2, dampingFraction: 0.6)) { pressed = false }
            }
        }
    }
}
