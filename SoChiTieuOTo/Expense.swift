import Foundation

enum ExpenseCategory: String, CaseIterable, Codable, Identifiable {
    case fuel = "Xăng"
    case maintenance = "Bảo dưỡng"
    case repair = "Sửa chữa"
    case other = "Khác"
    var id: String { rawValue }
}

struct Expense: Identifiable, Codable {
    var id = UUID()
    var category: ExpenseCategory
    var amount: Int
    var date: Date
    var note: String
    var odometer: Int?
}
