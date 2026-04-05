import SwiftUI

struct HomeView: View {
    @State private var showQR = false

    private let quickAccess = [
        QuickAccessItem(title: "Registro", description: "Entrada y salida", icon: "clock.badge.checkmark.fill", backgroundColor: AppTheme.purplePrimary),
        QuickAccessItem(title: "Herramientas", description: "Utilidades", icon: "gearshape.2.fill", backgroundColor: AppTheme.purpleLight),
        QuickAccessItem(title: "Perfil", description: "Mi información", icon: "person.crop.circle.fill", backgroundColor: AppTheme.purpleDark),
        QuickAccessItem(title: "Reportes", description: "Historial", icon: "chart.bar.xaxis", backgroundColor: AppTheme.orangePrimary),
    ]

    private let tiles = [
        TileItem(title: "Herramientas", icon: "wrench.and.screwdriver.fill"),
        TileItem(title: "Compensación", icon: "dollarsign.circle.fill"),
        TileItem(title: "Mis talentos", icon: "star.fill"),
        TileItem(title: "Funciones", icon: "list.bullet.rectangle.fill"),
        TileItem(title: "Tareas", icon: "checkmark.square.fill"),
        TileItem(title: "Formador", icon: "book.closed.fill"),
        TileItem(title: "Reclutalia", icon: "person.badge.plus.fill"),
        TileItem(title: "Principios", icon: "lightbulb.fill"),
        TileItem(title: "Indicadores", icon: "chart.xyaxis.line"),
    ]

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                headerSection
                quickAccessSection
                modulesSection
            }
        }
        .background(Color(hex: "#F8F5FC"))
        .fullScreenCover(isPresented: $showQR) {
            QRCardView()
        }
    }

    // MARK: - Header
    private var headerSection: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                colors: [AppTheme.purpleDark, AppTheme.purplePrimary, AppTheme.purpleLight],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            VStack(spacing: 0) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Buenos días,")
                            .font(.system(size: 15))
                            .foregroundColor(.white.opacity(0.75))
                        Text("Marlen ")
                            .font(.system(size: 26, weight: .bold))
                            .foregroundColor(.white)
                    }
                    Spacer()
                    Button { showQR = true } label: {
                        ZStack {
                            Circle()
                                .fill(.white.opacity(0.15))
                                .frame(width: 44, height: 44)
                            Image(systemName: "qrcode")
                                .font(.system(size: 18, weight: .medium))
                                .foregroundColor(.white)
                        }
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 20)
                .padding(.bottom, 24)

                // Stats rápidas
                HStack(spacing: 0) {
                    quickStat(value: "22", label: "Asistencias", icon: "checkmark.circle.fill", color: Color(hex: "#A5D6A7"))
                    dividerStat
                    quickStat(value: "2", label: "Retardos", icon: "clock.badge.exclamationmark.fill", color: Color(hex: "#FFCC80"))
                    dividerStat
                    quickStat(value: "0", label: "Faltas", icon: "xmark.circle.fill", color: Color(hex: "#EF9A9A"))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 16)
                .background(.white.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .padding(.horizontal, 16)
                .padding(.bottom, 24)
            }
        }
    }

    private var dividerStat: some View {
        Rectangle()
            .fill(.white.opacity(0.3))
            .frame(width: 1, height: 36)
    }

    private func quickStat(value: String, label: String, icon: String, color: Color) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 18))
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

    // MARK: - Quick Access
    private var quickAccessSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            sectionHeader("Accesos Rápidos")

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(quickAccess) { item in
                        QuickAccessCard(item: item)
                    }
                }
                .padding(.horizontal, 20)
            }
        }
        .padding(.top, 24)
    }

    // MARK: - Modules
    private var modulesSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            sectionHeader("Módulos")

            LazyVGrid(
                columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())],
                spacing: 12
            ) {
                ForEach(tiles) { tile in
                    TileCard(tile: tile)
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 28)
        }
        .padding(.top, 24)
    }

    private func sectionHeader(_ title: String) -> some View {
        Text(title)
            .font(.system(size: 17, weight: .bold))
            .foregroundColor(AppTheme.textPrimary)
            .padding(.horizontal, 20)
    }
}

// MARK: - Quick Access Card
struct QuickAccessCard: View {
    let item: QuickAccessItem
    @State private var pressed = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(item.backgroundColor.opacity(0.15))
                    .frame(width: 44, height: 44)
                Image(systemName: item.icon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(item.backgroundColor)
            }

            VStack(alignment: .leading, spacing: 3) {
                Text(item.title)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(AppTheme.textPrimary)
                Text(item.description)
                    .font(.system(size: 11))
                    .foregroundColor(AppTheme.textSecondary)
            }
        }
        .padding(16)
        .frame(width: 140)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(.white)
                .shadow(color: AppTheme.purplePrimary.opacity(0.08), radius: 12, y: 4)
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

// MARK: - Tile Card
struct TileCard: View {
    let tile: TileItem
    @State private var pressed = false

    var body: some View {
        VStack(spacing: 10) {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(AppTheme.purplePrimary.opacity(0.1))
                    .frame(width: 48, height: 48)
                Image(systemName: tile.icon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(AppTheme.purplePrimary)
            }

            Text(tile.title)
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(AppTheme.textPrimary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.vertical, 16)
        .padding(.horizontal, 8)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.white)
                .shadow(color: .black.opacity(0.05), radius: 8, y: 3)
        )
        .scaleEffect(pressed ? 0.94 : 1.0)
        .onTapGesture {
            withAnimation(.spring(response: 0.2, dampingFraction: 0.6)) { pressed = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                withAnimation(.spring(response: 0.2, dampingFraction: 0.6)) { pressed = false }
            }
        }
    }
}
