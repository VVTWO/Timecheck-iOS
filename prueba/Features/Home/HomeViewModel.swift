import SwiftUI
import Combine

@MainActor
final class HomeViewModel: ObservableObject {
    @Published var favoriteModules: [AppModule] = [
        AppModule.all[0],
        AppModule.all[1],
        AppModule.all[2],
        AppModule.all[3],
    ]

    let tiles: [AppModule] = AppModule.all

    @Published var attendanceStats = (present: 22, late: 2, absent: 0)

    func removeFavorite(_ module: AppModule) {
        favoriteModules.removeAll { $0.id == module.id }
    }

    func toggleFavorite(_ module: AppModule) {
        if favoriteModules.contains(module) {
            removeFavorite(module)
        } else {
            favoriteModules.append(module)
        }
    }
}
