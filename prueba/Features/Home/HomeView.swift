import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @State private var showQR = false
    @State private var showAddFavorite = false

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
                        Text("Marlen")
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

                HStack(spacing: 0) {
                    quickStat(value: "\(viewModel.attendanceStats.present)", label: "Asistencias",
                              icon: "checkmark.circle.fill", color: Color(hex: "#A5D6A7"))
                    Rectangle().fill(.white.opacity(0.3)).frame(width: 1, height: 36)
                    quickStat(value: "\(viewModel.attendanceStats.late)", label: "Retardos",
                              icon: "clock.badge.exclamationmark.fill", color: Color(hex: "#FFCC80"))
                    Rectangle().fill(.white.opacity(0.3)).frame(width: 1, height: 36)
                    quickStat(value: "\(viewModel.attendanceStats.absent)", label: "Faltas",
                              icon: "xmark.circle.fill", color: Color(hex: "#EF9A9A"))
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

    private func quickStat(value: String, label: String, icon: String, color: Color) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon).font(.system(size: 18)).foregroundColor(color)
            VStack(alignment: .leading, spacing: 1) {
                Text(value).font(.system(size: 18, weight: .bold)).foregroundColor(.white)
                Text(label).font(.system(size: 10)).foregroundColor(.white.opacity(0.7))
            }
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Quick Access
    private var quickAccessSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                sectionHeader("Accesos Rápidos")
                Spacer()
                Button { showAddFavorite = true } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.system(size: 22))
                        .foregroundColor(AppTheme.purplePrimary)
                }
                .padding(.trailing, 20)
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(viewModel.favoriteModules) { module in
                        QuickAccessCard(module: module) {
                            viewModel.removeFavorite(module)
                        }
                    }
                }
                .padding(.horizontal, 20)
            }
        }
        .padding(.top, 24)
        .sheet(isPresented: $showAddFavorite) {
            AddFavoriteSheet(favorites: $viewModel.favoriteModules)
        }
    }

    // MARK: - Modules
    private var modulesSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            sectionHeader("Módulos")
            LazyVGrid(
                columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())],
                spacing: 12
            ) {
                ForEach(viewModel.tiles) { module in
                    ModuleTileCard(module: module)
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
    let module: AppModule
    var onRemove: (() -> Void)? = nil
    @State private var pressed = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(module.color.opacity(0.15))
                        .frame(width: 44, height: 44)
                    Image(systemName: module.icon)
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(module.color)
                }
                Spacer()
                if let onRemove {
                    Button(action: onRemove) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 16))
                            .foregroundColor(AppTheme.textSecondary.opacity(0.5))
                    }
                }
            }
            VStack(alignment: .leading, spacing: 3) {
                Text(module.title)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(AppTheme.textPrimary)
                Text(module.description)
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

// MARK: - Module Tile Card
struct ModuleTileCard: View {
    let module: AppModule
    @State private var pressed = false

    var body: some View {
        VStack(spacing: 10) {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(module.color.opacity(0.1))
                    .frame(width: 48, height: 48)
                Image(systemName: module.icon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(module.color)
            }
            Text(module.title)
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

// MARK: - Add Favorite Sheet
struct AddFavoriteSheet: View {
    @Binding var favorites: [AppModule]
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationView {
            List(AppModule.all) { module in
                let isFav = favorites.contains(where: { $0.id == module.id })
                Button {
                    withAnimation {
                        if isFav { favorites.removeAll { $0.id == module.id } }
                        else { favorites.append(module) }
                    }
                } label: {
                    HStack(spacing: 14) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .fill(module.color.opacity(0.15))
                                .frame(width: 40, height: 40)
                            Image(systemName: module.icon)
                                .font(.system(size: 18))
                                .foregroundColor(module.color)
                        }
                        VStack(alignment: .leading, spacing: 2) {
                            Text(module.title)
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(AppTheme.textPrimary)
                            Text(module.description)
                                .font(.system(size: 12))
                                .foregroundColor(AppTheme.textSecondary)
                        }
                        Spacer()
                        Image(systemName: isFav ? "checkmark.circle.fill" : "circle")
                            .font(.system(size: 22))
                            .foregroundColor(isFav ? AppTheme.purplePrimary : AppTheme.textSecondary.opacity(0.3))
                    }
                    .padding(.vertical, 4)
                }
            }
            .listStyle(.plain)
            .navigationTitle("Agregar a favoritos")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Listo") { dismiss() }
                        .foregroundColor(AppTheme.purplePrimary)
                }
            }
        }
    }
}
