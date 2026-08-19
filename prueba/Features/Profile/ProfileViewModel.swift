import SwiftUI
import Combine

@MainActor
final class ProfileViewModel: ObservableObject {
    @Published var profile = UserProfile(
        id: "EMP001234",
        name: "Marlen",
        lastName: "Miranda",
        position: "Psicólogo Organizacional",
        department: "Tecnología",
        email: "marlene.garcia@empresa.com",
        phone: "+52 55 1234 5678",
        employeeId: "EMP001234",
        startDate: Calendar.current.date(from: DateComponents(year: 2022, month: 1, day: 15))!
    )
    @Published var stats = (present: 22, late: 2, absent: 0)
    @Published var isLoading = false
}
