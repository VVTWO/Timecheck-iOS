import Foundation
import CoreData

protocol AttendanceRepositoryProtocol {
    func fetchMonthlyAttendance(employeeId: String, month: Date) async throws -> [Int: AttendanceRecord]
    func checkIn() async throws
    func checkOut() async throws
}

final class AttendanceRepository: AttendanceRepositoryProtocol {
    private let api = APIClient.shared
    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext = PersistenceController.shared.container.viewContext) {
        self.context = context
    }

    func fetchMonthlyAttendance(employeeId: String, month: Date) async throws -> [Int: AttendanceRecord] {
        // 1. Intentar desde el backend
        do {
            let dtos: [AttendanceDTO] = try await api.get(.attendance(employeeId: employeeId))
            let records = Dictionary(uniqueKeysWithValues: dtos.map { $0.toDomain() })
            // TODO: persistir en CoreData para uso offline
            return records
        } catch {
            // 2. Fallback a CoreData si no hay red
            return fetchFromCache(employeeId: employeeId, month: month)
        }
    }

    func checkIn() async throws {
        try await api.postVoid(.attendanceCheckIn, body: EmptyBody())
    }

    func checkOut() async throws {
        try await api.postVoid(.attendanceCheckOut, body: EmptyBody())
    }

    private func fetchFromCache(employeeId: String, month: Date) -> [Int: AttendanceRecord] {
        // TODO: implementar fetch desde CoreData
        return [:]
    }
}

private struct EmptyBody: Encodable {}
