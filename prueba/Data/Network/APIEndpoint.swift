import Foundation

enum APIEndpoint {
    case attendance(employeeId: String)
    case attendanceCheckIn
    case attendanceCheckOut
    case userProfile(id: String)
    case notifications(userId: String)

    var path: String {
        switch self {
        case .attendance(let id):    return "/attendance/\(id)"
        case .attendanceCheckIn:     return "/attendance/checkin"
        case .attendanceCheckOut:    return "/attendance/checkout"
        case .userProfile(let id):   return "/users/\(id)"
        case .notifications(let id): return "/notifications/\(id)"
        }
    }
}
