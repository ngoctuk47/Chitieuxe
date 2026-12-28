import SwiftUI

struct DashboardView: View {
    @StateObject private var store = ExpenseStore()
    @State private var showingAdd = false

    var body: some View {
        NavigationStack {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("TỔNG CHI TIÊU").font(.caption).foregroundStyle(.white.opacity(0.8))
                        Text(store.total, format: .currency(code: "VND").precision(.fractionLength(0)))
                            .font(.system(size: 30, weight: .bold)).foregroundStyle(.white)
                        Text("\(store.expenses.count) khoản đã ghi nhận")
                            .font(.caption).foregroundStyle(.white.opacity(0.8))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .listRowInsets(EdgeInsets())
                    .listRowBackground(Color.clear)
                    .background(LinearGradient(colors: [.blue, .indigo], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                }

                Section("Tổng hợp theo nhóm") {
                    ForEach(ExpenseCategory.allCases) { category in
                        HStack {
                            Label(category.rawValue, systemImage: icon(for: category))
                            Spacer()
                            Text(store.total(for: category), format: .currency(code: "VND").precision(.fractionLength(0)))
                                .fontWeight(.semibold)
                        }
                    }
                }

                Section("Lịch sử chi tiêu") {
                    if store.expenses.isEmpty {
                        ContentUnavailableView("Chưa có khoản chi", systemImage: "car", description: Text("Nhấn dấu + để thêm khoản chi đầu tiên."))
                    } else {
                        ForEach(store.expenses) { item in
                            VStack(alignment: .leading, spacing: 5) {
                                HStack {
                                    Label(item.category.rawValue, systemImage: icon(for: item.category))
                                    Spacer()
                                    Text(item.amount, format: .currency(code: "VND").precision(.fractionLength(0)))
                                        .fontWeight(.bold)
                                }
                                HStack {
                                    Text(item.date, style: .date)
                                    if let km = item.odometer { Text("• \(km.formatted()) km") }
                                }
                                .font(.caption).foregroundStyle(.secondary)
                                if !item.note.isEmpty { Text(item.note).font(.subheadline) }
                            }
                            .padding(.vertical, 3)
                        }
                        .onDelete(perform: store.delete)
                    }
                }
            }
            .navigationTitle("Sổ Chi Tiêu Ô Tô")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button { showingAdd = true } label: { Image(systemName: "plus.circle.fill").font(.title2) }
                }
            }
            .sheet(isPresented: $showingAdd) { AddExpenseView(store: store) }
        }
        .tint(.blue)
    }

    private func icon(for category: ExpenseCategory) -> String {
        switch category {
        case .fuel: return "fuelpump.fill"
        case .maintenance: return "wrench.and.screwdriver.fill"
        case .repair: return "gearshape.2.fill"
        case .other: return "receipt"
        }
    }
}

struct AddExpenseView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var store: ExpenseStore
    @State private var category: ExpenseCategory = .fuel
    @State private var amount = ""
    @State private var date = Date()
    @State private var note = ""
    @State private var odometer = ""

    private var parsedAmount: Int { Int(amount.filter(\.isNumber)) ?? 0 }

    var body: some View {
        NavigationStack {
            Form {
                Section("Thông tin khoản chi") {
                    Picker("Loại chi phí", selection: $category) {
                        ForEach(ExpenseCategory.allCases) { Text($0.rawValue).tag($0) }
                    }
                    TextField("Số tiền (VNĐ)", text: $amount).keyboardType(.numberPad)
                    DatePicker("Ngày chi", selection: $date, displayedComponents: .date)
                    TextField("Số km hiện tại (không bắt buộc)", text: $odometer).keyboardType(.numberPad)
                    TextField("Ghi chú / nội dung", text: $note, axis: .vertical).lineLimit(2...4)
                }
            }
            .navigationTitle("Thêm khoản chi")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Hủy") { dismiss() } }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Lưu") {
                        let km = Int(odometer.filter(\.isNumber))
                        store.add(Expense(category: category, amount: parsedAmount, date: date, note: note, odometer: km))
                        dismiss()
                    }
                    .disabled(parsedAmount <= 0)
                }
            }
        }
    }
}
