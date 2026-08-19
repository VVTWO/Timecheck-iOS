import Foundation

struct AttendanceDTO: Decodable {
    let day: Int
    let type: String
    let entryTime: String
    let exitTime: String

    enum CodingKeys: String, CodingKey {
        case day
        case type
        case entryTime  = "entry_time"
        case exitTime   = "exit_time"
    }

    func toDomain() -> (Int, AttendanceRecord) {
        let recordType: AttendanceType
        switch type {
        case "late":   recordType = .late
        case "absent": recordType = .absent
        default:       recordType = .present
        }
        return (day, AttendanceRecord(type: recordType, entryTime: entryTime, exitTime: exitTime))
    }
}
