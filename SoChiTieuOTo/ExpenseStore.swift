import Foundation
import SwiftUI

@MainActor
final class ExpenseStore: ObservableObject {
    @Published var expenses: [Expense] = [] { didSet { save() } }
    private let key = "car-expenses-v1"

    init() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([Expense].self, from: data) {
            expenses = decoded
        }
    }

    var total: Int { expenses.reduce(0) { $0 + $1.amount } }
    func total(for category: ExpenseCategory) -> Int {
        expenses.filter { $0.category == category }.reduce(0) { $0 + $1.amount }
    }
    func add(_ expense: Expense) { expenses.insert(expense, at: 0) }
    func delete(at offsets: IndexSet) { expenses.remove(atOffsets: offsets) }

    private func save() {
        guard let data = try? JSONEncoder().encode(expenses) else { return }
        UserDefaults.standard.set(data, forKey: key)
    }
}
