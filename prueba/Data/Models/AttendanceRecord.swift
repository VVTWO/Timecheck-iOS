import SwiftUI

struct AttendanceRecord {
    let type: AttendanceType
    let entryTime: String
    let exitTime: String
}

enum AttendanceType {
    case present, late, absent

    var color: Color {
        switch self {
        case .present: return Color(hex: "#4CAF50")
        case .late:    return Color(hex: "#FF9800")
        case .absent:  return Color(hex: "#F44336")
        }
    }

    var label: String {
        switch self {
        case .present: return "✅ Asistencia correcta"
        case .late:    return "⚠️ Retardo"
        case .absent:  return "❌ Falta"
        }
    }
}
