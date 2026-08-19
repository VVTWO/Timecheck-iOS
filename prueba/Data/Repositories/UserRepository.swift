import Foundation
import CoreData

protocol UserRepositoryProtocol {
    func fetchProfile(userId: String) async throws -> UserProfile
}

final class UserRepository: UserRepositoryProtocol {
    private let api = APIClient.shared
    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext = PersistenceController.shared.container.viewContext) {
        self.context = context
    }

    func fetchProfile(userId: String) async throws -> UserProfile {
        // TODO: implementar fetch desde backend y caché CoreData
        // let dto: UserProfileDTO = try await api.get(.userProfile(id: userId))
        // return dto.toDomain()
        throw APIError.invalidURL
    }
}
