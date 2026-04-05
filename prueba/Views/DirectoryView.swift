import SwiftUI

struct Employee: Identifiable {
    let id = UUID()
    let name: String
    let position: String
    let department: String
    let isOnline: Bool
    let initial: String
    let avatarColor: Color
}

struct DirectoryView: View {
    @State private var searchText = ""
    @State private var selectedDepartment = "Todos"

    private let departments = ["Todos", "Tecnología", "RRHH", "Marketing", "Finanzas", "Operaciones"]

    private let employees = [
        Employee(name: "Ana García",     position: "Desarrolladora iOS",        department: "Tecnología",  isOnline: true,  initial: "A", avatarColor: AppTheme.purplePrimary),
        Employee(name: "Carlos Ruiz",    position: "Diseñador UX",              department: "Tecnología",  isOnline: true,  initial: "C", avatarColor: AppTheme.purpleLight),
        Employee(name: "María López",    position: "Psicólogo Organizacional",  department: "RRHH",        isOnline: false, initial: "M", avatarColor: AppTheme.orangePrimary),
        Employee(name: "Luis Martín",    position: "Gerente de Marketing",      department: "Marketing",   isOnline: true,  initial: "L", avatarColor: Color(hex: "#E53E3E")),
        Employee(name: "Sofia Chen",     position: "Analista Financiero",       department: "Finanzas",    isOnline: false, initial: "S", avatarColor: Color(hex: "#4CAF50")),
        Employee(name: "Pedro Sánchez",  position: "Director de Operaciones",   department: "Operaciones", isOnline: true,  initial: "P", avatarColor: AppTheme.purpleDark),
        Employee(name: "Elena Vega",     position: "Reclutadora Senior",        department: "RRHH",        isOnline: true,  initial: "E", avatarColor: Color(hex: "#FF9800")),
        Employee(name: "Roberto Kim",    position: "Backend Developer",         department: "Tecnología",  isOnline: false, initial: "R", avatarColor: AppTheme.purplePrimary),
        Employee(name: "Laura Torres",   position: "Contadora",                 department: "Finanzas",    isOnline: false, initial: "L", avatarColor: Color(hex: "#4CAF50")),
        Employee(name: "Diego Flores",   position: "Especialista en Marketing", department: "Marketing",   isOnline: true,  initial: "D", avatarColor: Color(hex: "#E53E3E")),
        Employee(name: "Valeria Mora",   position: "Coordinadora de RRHH",      department: "RRHH",        isOnline: true,  initial: "V", avatarColor: AppTheme.orangePrimary),
        Employee(name: "Andrés Núñez",   position: "Supervisor de Operaciones", department: "Operaciones", isOnline: false, initial: "A", avatarColor: AppTheme.purpleDark),
    ]

    private var filtered: [Employee] {
        employees.filter { emp in
            let matchesDept = selectedDepartment == "Todos" || emp.department == selectedDepartment
            let matchesSearch = searchText.isEmpty
                || emp.name.localizedCaseInsensitiveContains(searchText)
                || emp.position.localizedCaseInsensitiveContains(searchText)
            return matchesDept && matchesSearch
        }
    }

    private var onlineCount: Int { employees.filter(\.isOnline).count }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                headerSection
                filterChips
                listSection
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
                // Título + botón
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Directorio")
                            .font(.system(size: 26, weight: .bold))
                            .foregroundColor(.white)
                        Text("\(employees.count) colaboradores")
                            .font(.system(size: 13))
                            .foregroundColor(.white.opacity(0.75))
                    }
                    Spacer()
                    ZStack {
                        Circle()
                            .fill(.white.opacity(0.2))
                            .frame(width: 44, height: 44)
                        Image(systemName: "person.badge.plus")
                            .font(.system(size: 18))
                            .foregroundColor(.white)
                    }
                }

                // Stats online / offline
                HStack(spacing: 0) {
                    statPill(
                        value: "\(onlineCount)",
                        label: "En línea",
                        icon: "circle.fill",
                        color: Color(hex: "#A5D6A7")
                    )
                    Rectangle().fill(.white.opacity(0.25)).frame(width: 1, height: 36)
                    statPill(
                        value: "\(employees.count - onlineCount)",
                        label: "Desconectados",
                        icon: "circle.fill",
                        color: Color(hex: "#EF9A9A")
                    )
                    Rectangle().fill(.white.opacity(0.25)).frame(width: 1, height: 36)
                    statPill(
                        value: "\(departments.count - 1)",
                        label: "Departamentos",
                        icon: "building.2.fill",
                        color: Color(hex: "#FFCC80")
                    )
                }
                .padding(.vertical, 14)
                .background(.white.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 14))

                // Buscador
                HStack(spacing: 10) {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(AppTheme.textSecondary)
                    TextField("Buscar por nombre o puesto...", text: $searchText)
                        .font(.system(size: 15))
                    if !searchText.isEmpty {
                        Button { searchText = "" } label: {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(AppTheme.textSecondary)
                        }
                    }
                }
                .padding(12)
                .background(RoundedRectangle(cornerRadius: 12).fill(.white))
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 20)
        }
    }

    private func statPill(value: String, label: String, icon: String, color: Color) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: icon == "circle.fill" ? 10 : 14))
                .foregroundColor(color)
            VStack(alignment: .leading, spacing: 1) {
                Text(value)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)
                Text(label)
                    .font(.system(size: 10))
                    .foregroundColor(.white.opacity(0.7))
            }
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Filter chips
    private var filterChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(departments, id: \.self) { dept in
                    let isActive = selectedDepartment == dept
                    let count = dept == "Todos"
                        ? employees.count
                        : employees.filter { $0.department == dept }.count

                    Button {
                        withAnimation(.spring(response: 0.3)) { selectedDepartment = dept }
                    } label: {
                        HStack(spacing: 6) {
                            Text(dept)
                                .font(.system(size: 13, weight: .medium))
                            Text("\(count)")
                                .font(.system(size: 11, weight: .bold))
                                .foregroundColor(isActive ? AppTheme.purplePrimary : .white)
                                .frame(minWidth: 18, minHeight: 18)
                                .background(Circle().fill(isActive ? .white : AppTheme.purplePrimary.opacity(0.5)))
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

    // MARK: - List
    private var listSection: some View {
        LazyVStack(spacing: 10) {
            if filtered.isEmpty {
                emptyState
            } else {
                ForEach(filtered) { emp in
                    EmployeeCard(emp: emp)
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "person.slash.fill")
                .font(.system(size: 48))
                .foregroundColor(AppTheme.purplePrimary.opacity(0.3))
            Text("Sin resultados")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(AppTheme.textSecondary)
            Text("Intenta con otro nombre o departamento")
                .font(.system(size: 13))
                .foregroundColor(AppTheme.textSecondary.opacity(0.7))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 60)
    }
}

// MARK: - Employee Card
struct EmployeeCard: View {
    let emp: Employee
    @State private var pressed = false

    var body: some View {
        HStack(spacing: 16) {
            // Avatar
            ZStack(alignment: .bottomTrailing) {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [emp.avatarColor, emp.avatarColor.opacity(0.7)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 54, height: 54)
                    .shadow(color: emp.avatarColor.opacity(0.3), radius: 6, y: 3)
                    .overlay(
                        Text(emp.initial)
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.white)
                    )

                Circle()
                    .fill(emp.isOnline ? Color(hex: "#4CAF50") : Color(hex: "#BDBDBD"))
                    .frame(width: 13, height: 13)
                    .overlay(Circle().stroke(Color.white, lineWidth: 2))
            }

            // Info
            VStack(alignment: .leading, spacing: 4) {
                Text(emp.name)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(AppTheme.textPrimary)
                Text(emp.position)
                    .font(.system(size: 12))
                    .foregroundColor(AppTheme.textSecondary)
                    .lineLimit(1)

                HStack(spacing: 6) {
                    // Chip departamento
                    Text(emp.department)
                        .font(.system(size: 11, weight: .medium))
                        .foregroundColor(emp.avatarColor)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(Capsule().fill(emp.avatarColor.opacity(0.1)))

                    // Estado
                    HStack(spacing: 3) {
                        Circle()
                            .fill(emp.isOnline ? Color(hex: "#4CAF50") : Color(hex: "#BDBDBD"))
                            .frame(width: 6, height: 6)
                        Text(emp.isOnline ? "En línea" : "Desconectado")
                            .font(.system(size: 10))
                            .foregroundColor(emp.isOnline ? Color(hex: "#4CAF50") : AppTheme.textSecondary)
                    }
                }
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(AppTheme.purplePrimary.opacity(0.4))
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(.white)
                .shadow(color: .black.opacity(0.05), radius: 8, y: 3)
        )
        .scaleEffect(pressed ? 0.97 : 1.0)
        .onTapGesture {
            withAnimation(.spring(response: 0.2, dampingFraction: 0.6)) { pressed = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                withAnimation(.spring(response: 0.2, dampingFraction: 0.6)) { pressed = false }
            }
        }
    }
}
