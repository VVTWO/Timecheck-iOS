import SwiftUI
import Combine

@MainActor
final class AttendanceViewModel: ObservableObject {
    @Published var currentMonth = Date()
    @Published var selectedDay: Int?
    @Published var selectedRecord: AttendanceRecord?
    @Published var isLoading = false
    @Published var errorMessage: String?

    @Published var attendanceData: [Int: AttendanceRecord] = [
        1:  AttendanceRecord(type: .present, entryTime: "8:00 AM", exitTime: "5:00 PM"),
        2:  AttendanceRecord(type: .present, entryTime: "7:58 AM", exitTime: "5:02 PM"),
        3:  AttendanceRecord(type: .late,    entryTime: "8:15 AM", exitTime: "5:00 PM"),
        4:  AttendanceRecord(type: .present, entryTime: "8:02 AM", exitTime: "5:05 PM"),
        5:  AttendanceRecord(type: .present, entryTime: "7:55 AM", exitTime: "4:58 PM"),
        8:  AttendanceRecord(type: .present, entryTime: "8:00 AM", exitTime: "5:00 PM"),
        9:  AttendanceRecord(type: .present, entryTime: "7:59 AM", exitTime: "5:01 PM"),
        10: AttendanceRecord(type: .late,    entryTime: "8:12 AM", exitTime: "5:00 PM"),
        11: AttendanceRecord(type: .present, entryTime: "8:00 AM", exitTime: "5:00 PM"),
        12: AttendanceRecord(type: .present, entryTime: "7:57 AM", exitTime: "4:59 PM"),
        15: AttendanceRecord(type: .present, entryTime: "8:03 AM", exitTime: "5:02 PM"),
        16: AttendanceRecord(type: .absent,  entryTime: "",        exitTime: ""),
        17: AttendanceRecord(type: .present, entryTime: "8:00 AM", exitTime: "5:00 PM"),
        18: AttendanceRecord(type: .present, entryTime: "7:58 AM", exitTime: "5:01 PM"),
        19: AttendanceRecord(type: .present, entryTime: "8:01 AM", exitTime: "5:00 PM"),
        22: AttendanceRecord(type: .present, entryTime: "7:59 AM", exitTime: "5:02 PM"),
        23: AttendanceRecord(type: .late,    entryTime: "8:18 AM", exitTime: "5:00 PM"),
        24: AttendanceRecord(type: .present, entryTime: "8:00 AM", exitTime: "5:00 PM"),
        26: AttendanceRecord(type: .present, entryTime: "8:02 AM", exitTime: "5:01 PM"),
        29: AttendanceRecord(type: .present, entryTime: "8:00 AM", exitTime: "5:00 PM"),
        30: AttendanceRecord(type: .present, entryTime: "7:58 AM", exitTime: "5:02 PM"),
        31: AttendanceRecord(type: .present, entryTime: "8:01 AM", exitTime: "5:00 PM"),
    ]

    private let repository: AttendanceRepositoryProtocol

    init(repository: AttendanceRepositoryProtocol = AttendanceRepository()) {
        self.repository = repository
    }

    var stats: (present: Int, late: Int, absent: Int) {
        var p = 0, l = 0, a = 0
        attendanceData.values.forEach {
            switch $0.type {
            case .present: p += 1
            case .late:    l += 1
            case .absent:  a += 1
            }
        }
        return (p, l, a)
    }

    var monthName: String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "es_MX")
        f.dateFormat = "MMMM yyyy"
        return f.string(from: currentMonth).capitalized
    }

    func selectDay(_ day: Int) {
        if selectedDay == day {
            selectedDay = nil
            selectedRecord = nil
        } else {
            selectedDay = day
            selectedRecord = attendanceData[day]
        }
    }

    func changeMonth(_ delta: Int) {
        currentMonth = Calendar.current.date(byAdding: .month, value: delta, to: currentMonth)!
        selectedDay = nil
        selectedRecord = nil
    }

    func loadAttendance(employeeId: String) {
        Task {
            isLoading = true
            do {
                attendanceData = try await repository.fetchMonthlyAttendance(employeeId: employeeId, month: currentMonth)
            } catch {
                errorMessage = error.localizedDescription
            }
            isLoading = false
        }
    }
}
