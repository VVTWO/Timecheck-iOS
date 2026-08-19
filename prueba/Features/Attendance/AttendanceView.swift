import SwiftUI

struct AttendanceView: View {
    @StateObject private var viewModel = AttendanceViewModel()

    private var today: Int {
        Calendar.current.component(.day, from: Date())
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 20) {
                headerSection
                todayBanner
                calendarCard
                if viewModel.selectedDay != nil {
                    dayDetailCard
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
            .padding(.bottom, 28)
            .animation(.spring(response: 0.35, dampingFraction: 0.8), value: viewModel.selectedDay)
        }
        .background(Color(hex: "#F8F5FC"))
    }

    // MARK: - Header con gradiente + stats + navegación de mes
    private var headerSection: some View {
        ZStack {
            LinearGradient(
                colors: [AppTheme.purpleDark, AppTheme.purplePrimary, AppTheme.purpleLight],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            VStack(spacing: 20) {
                // Título
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Asistencia")
                            .font(.system(size: 26, weight: .bold))
                            .foregroundColor(.white)
                        Text("Registro mensual")
                            .font(.system(size: 13))
                            .foregroundColor(.white.opacity(0.75))
                    }
                    Spacer()
                    ZStack {
                        Circle()
                            .fill(.white.opacity(0.15))
                            .frame(width: 44, height: 44)
                        Image(systemName: "calendar.badge.clock")
                            .font(.system(size: 18))
                            .foregroundColor(.white)
                    }
                }

                // Stats
                HStack(spacing: 0) {
                    statPill(value: "\(viewModel.stats.present)", label: "Asistencias",
                             icon: "checkmark.circle.fill", color: Color(hex: "#A5D6A7"))
                    Rectangle().fill(.white.opacity(0.25)).frame(width: 1, height: 36)
                    statPill(value: "\(viewModel.stats.late)", label: "Retardos",
                             icon: "clock.badge.exclamationmark.fill", color: Color(hex: "#FFCC80"))
                    Rectangle().fill(.white.opacity(0.25)).frame(width: 1, height: 36)
                    statPill(value: "\(viewModel.stats.absent)", label: "Faltas",
                             icon: "xmark.circle.fill", color: Color(hex: "#EF9A9A"))
                }
                .padding(.vertical, 14)
                .background(.white.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 14))

                // Navegación de mes MODIFICACION 
                HStack {
                    Button { viewModel.changeMonth(-1) } label: {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.white)
                            .frame(width: 36, height: 36)
                            .background(Circle().fill(.white.opacity(0.2)))
                    }
                    Spacer()
                    Text(viewModel.monthName)
                        .font(.system(size: 17, weight: .bold))
                        .foregroundColor(.white)
                    Spacer()
                    Button { viewModel.changeMonth(1) } label: {
                        Image(systemName: "chevron.right")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.white)
                            .frame(width: 36, height: 36)
                            .background(Circle().fill(.white.opacity(0.2)))
                    }
                }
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

    // MARK: - Banner horario de hoy
    private var todayBanner: some View {
        HStack(spacing: 0) {
            scheduleItem(
                icon: "arrow.right.to.line.circle.fill",
                label: "Entrada",
                time: "08:30 AM",
                color: AppTheme.purplePrimary
            )
            Rectangle()
                .fill(AppTheme.purpleBorder)
                .frame(width: 1, height: 44)
            scheduleItem(
                icon: "arrow.left.to.line.circle.fill",
                label: "Salida",
                time: "--:-- --",
                color: AppTheme.textSecondary
            )
        }
        .padding(.vertical, 16)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(.white)
                .shadow(color: .black.opacity(0.06), radius: 10, y: 4)
        )
        .padding(.horizontal, 16)
    }

    private func scheduleItem(icon: String, label: String, time: String, color: Color) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 28))
                .foregroundColor(color)
            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.system(size: 11))
                    .foregroundColor(AppTheme.textSecondary)
                Text(time)
                    .font(.system(size: 17, weight: .bold))
                    .foregroundColor(color)
            }
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Calendario
    private var calendarCard: some View {
        VStack(spacing: 12) {
            // Leyenda
            HStack(spacing: 16) {
                legendDot(color: Color(hex: "#4CAF50"), label: "Asistencia")
                legendDot(color: Color(hex: "#FF9800"), label: "Retardo")
                legendDot(color: Color(hex: "#F44336"), label: "Falta")
            }
            .frame(maxWidth: .infinity)

            Divider()

            // Cabecera días
            let dayNames = ["D", "L", "M", "X", "J", "V", "S"]
            HStack(spacing: 0) {
                ForEach(dayNames, id: \.self) { d in
                    Text(d)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(AppTheme.textSecondary)
                        .frame(maxWidth: .infinity)
                }
            }

            // Grid días
            let cal = Calendar.current
            let comps = cal.dateComponents([.year, .month], from: viewModel.currentMonth)
            let firstDay = cal.date(from: comps)!
            let daysInMonth = cal.range(of: .day, in: .month, for: firstDay)!.count
            let startWeekday = (cal.component(.weekday, from: firstDay) - 1) % 7
            let rows = (startWeekday + daysInMonth + 6) / 7

            ForEach(0..<rows, id: \.self) { row in
                HStack(spacing: 0) {
                    ForEach(0..<7, id: \.self) { col in
                        let dayNum = row * 7 + col - startWeekday + 1
                        if dayNum >= 1 && dayNum <= daysInMonth {
                            dayCell(day: dayNum)
                        } else {
                            Color.clear.frame(maxWidth: .infinity).frame(height: 52)
                        }
                    }
                }
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(.white)
                .shadow(color: .black.opacity(0.06), radius: 12, y: 4)
        )
        .padding(.horizontal, 16)
    }

    private func dayCell(day: Int) -> some View {
        let record = viewModel.attendanceData[day]
        let isSelected = viewModel.selectedDay == day
        let isToday = day == today && Calendar.current.isDate(viewModel.currentMonth, equalTo: Date(), toGranularity: .month)

        return Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                viewModel.selectDay(day)
            }
        } label: {
            ZStack {
                // Fondo seleccionado
                if isSelected {
                    Circle()
                        .fill(AppTheme.purplePrimary)
                        .frame(width: 40, height: 40)
                } else if isToday {
                    Circle()
                        .stroke(AppTheme.purplePrimary, lineWidth: 2)
                        .frame(width: 40, height: 40)
                }

                VStack(spacing: 2) {
                    Text("\(day)")
                        .font(.system(size: 14, weight: isToday || isSelected ? .bold : .regular))
                        .foregroundColor(isSelected ? .white : (isToday ? AppTheme.purplePrimary : AppTheme.textPrimary))

                    // Punto de asistencia
                    if let r = record {
                        Circle()
                            .fill(isSelected ? .white : r.type.color)
                            .frame(width: 5, height: 5)
                    } else {
                        Color.clear.frame(width: 5, height: 5)
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 52)
        }
        .buttonStyle(.plain)
    }

    private func legendDot(color: Color, label: String) -> some View {
        HStack(spacing: 6) {
            Circle().fill(color).frame(width: 8, height: 8)
            Text(label).font(.system(size: 11)).foregroundColor(AppTheme.textSecondary)
        }
    }

    // MARK: - Detalle del día
    private var dayDetailCard: some View {
        VStack(spacing: 0) {
            // Encabezado coloreado según estado
            let statusColor = viewModel.selectedRecord?.type.color ?? AppTheme.textSecondary
            let statusLabel = viewModel.selectedRecord?.type.label ?? "📅 Sin registro"

            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Día \(viewModel.selectedDay!) — \(viewModel.monthName)")
                        .font(.system(size: 13))
                        .foregroundColor(.white.opacity(0.85))
                    Text(statusLabel)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.white)
                }
                Spacer()
                Button {
                    withAnimation { viewModel.selectedDay = nil; viewModel.selectedRecord = nil }
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 22))
                        .foregroundColor(.white.opacity(0.7))
                }
            }
            .padding(16)
            .background(statusColor)

            // Horarios
            HStack(spacing: 0) {
                detailTimeItem(
                    icon: "arrow.right.to.line.circle.fill",
                    label: "Entrada",
                    time: viewModel.selectedRecord?.type == .absent ? "--:--" : (viewModel.selectedRecord?.entryTime ?? "--:--"),
                    color: AppTheme.purplePrimary
                )
                Rectangle().fill(AppTheme.purpleBorder).frame(width: 1, height: 50)
                detailTimeItem(
                    icon: "arrow.left.to.line.circle.fill",
                    label: "Salida",
                    time: viewModel.selectedRecord?.type == .absent ? "--:--" : (viewModel.selectedRecord?.exitTime ?? "--:--"),
                    color: AppTheme.purpleDark
                )
            }
            .padding(.vertical, 16)
            .background(.white)
        }
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .shadow(color: .black.opacity(0.08), radius: 12, y: 4)
        .padding(.horizontal, 16)
    }

    private func detailTimeItem(icon: String, label: String, time: String, color: Color) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 26))
                .foregroundColor(color)
            VStack(alignment: .leading, spacing: 2) {
                Text(label).font(.system(size: 11)).foregroundColor(AppTheme.textSecondary)
                Text(time).font(.system(size: 18, weight: .bold)).foregroundColor(color)
            }
        }
        .frame(maxWidth: .infinity)
    }

    private func changeMonth(_ delta: Int) {}
}
