import SwiftUI

enum BottomTab: Int, CaseIterable {
    case home, attendance, reports, profile

    var title: String {
        switch self {
        case .home:       return "Inicio"
        case .attendance: return "Asistencia"
        case .reports:    return "Reportes"
        case .profile:    return "Perfil"
        }
    }

    var icon: String {
        switch self {
        case .home:       return "house.fill"
        case .attendance: return "calendar.badge.clock"
        case .reports:    return "chart.bar.xaxis"
        case .profile:    return "person.crop.circle.fill"
        }
    }
}

struct MainTabView: View {
    @State private var selectedTab: BottomTab = .home
    @State private var isDrawerOpen = false
    @State private var drawerDestination: DrawerDestination?

    enum DrawerDestination {
        case home, profile, settings
    }

    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                // Toolbar
                HStack {
                    Button {
                        withAnimation(.easeOut(duration: 0.3)) { isDrawerOpen = true }
                    } label: {
                        Image(systemName: "line.horizontal.3")
                            .font(.title2)
                            .foregroundColor(.white)
                    }
                    Spacer()
                    Text("TIMECHECK")
                        .font(.system(size: 22, weight: .bold))
                        .tracking(2)
                        .foregroundColor(.white)
                    Spacer()
                    Image(systemName: "line.horizontal.3")
                        .font(.title2)
                        .foregroundColor(.clear)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(AppTheme.purplePrimary)

                // Content
                Group {
                    if let dest = drawerDestination {
                        switch dest {
                        case .home:     bottomContent
                        case .profile:  ProfileView()
                        case .settings: SettingsView()
                        }
                    } else {
                        bottomContent
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)

                if drawerDestination == nil || drawerDestination == .home {
                    bottomBar
                }
            }
            .allowsHitTesting(!isDrawerOpen)

            if isDrawerOpen {
                Color.black.opacity(0.5)
                    .ignoresSafeArea()
                    .onTapGesture {
                        withAnimation(.easeOut(duration: 0.3)) { isDrawerOpen = false }
                    }
                    .transition(.opacity)
            }

            HStack(spacing: 0) {
                DrawerView(
                    onSelect: { dest in
                        drawerDestination = dest
                        if dest == .home { drawerDestination = nil }
                        withAnimation(.easeOut(duration: 0.3)) { isDrawerOpen = false }
                    },
                    onShare: {
                        withAnimation(.easeOut(duration: 0.3)) { isDrawerOpen = false }
                    },
                    onLogout: {
                        withAnimation(.easeOut(duration: 0.3)) { isDrawerOpen = false }
                    }
                )
                .frame(width: 280)
                .offset(x: isDrawerOpen ? 0 : -280)
                .animation(.easeOut(duration: 0.3), value: isDrawerOpen)
                Spacer()
            }
            .ignoresSafeArea()
        }
    }

    @ViewBuilder
    private var bottomContent: some View {
        switch selectedTab {
        case .home:       HomeView()
        case .attendance: AttendanceView()
        case .reports:    CategoriesView()
        case .profile:    ProfileView()
        }
    }

    private var bottomBar: some View {
        HStack(spacing: 0) {
            ForEach(BottomTab.allCases, id: \.rawValue) { tab in
                let isActive = selectedTab == tab && drawerDestination == nil
                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        selectedTab = tab
                        drawerDestination = nil
                    }
                } label: {
                    VStack(spacing: 4) {
                        ZStack {
                            if isActive {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(AppTheme.purplePrimary.opacity(0.12))
                                    .frame(width: 48, height: 32)
                            }
                            Image(systemName: tab.icon)
                                .font(.system(size: 18, weight: isActive ? .bold : .regular))
                                .foregroundColor(isActive ? AppTheme.purplePrimary : AppTheme.textSecondary)
                                .scaleEffect(isActive ? 1.1 : 1.0)
                        }
                        Text(tab.title)
                            .font(.system(size: 10, weight: isActive ? .semibold : .regular))
                            .foregroundColor(isActive ? AppTheme.purplePrimary : AppTheme.textSecondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                }
            }
        }
        .background(.white)
        .overlay(Rectangle().frame(height: 0.5).foregroundColor(Color.black.opacity(0.1)), alignment: .top)
        .shadow(color: .black.opacity(0.06), radius: 8, y: -2)
    }
}
