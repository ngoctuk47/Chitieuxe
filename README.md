# Sổ Chi Tiêu Ô Tô

Ứng dụng SwiftUI tiếng Việt, lưu dữ liệu cục bộ trên iPhone.

## Chức năng bản cơ bản
- Ghi nhận chi phí: Xăng, Bảo dưỡng, Sửa chữa, Khác.
- Lưu ngày, số tiền, ghi chú và số km (tùy chọn).
- Tổng chi tiêu và tổng hợp theo nhóm.
- Xem, xóa giao dịch.
- Dữ liệu lưu bằng UserDefaults trên thiết bị.

## Biên dịch
GitHub Actions tự biên dịch trên macOS khi push lên nhánh main hoặc chạy thủ công trong tab Actions.

Workflow tạo IPA chưa ký. Để cài lên iPhone bằng iLoader, cần ký ứng dụng bằng chứng chỉ/provisioning profile hợp lệ (hoặc để iLoader xử lý ký nếu phiên bản iLoader hỗ trợ loại IPA này).

Bundle ID: vn.chatgpt.sochitieuto
