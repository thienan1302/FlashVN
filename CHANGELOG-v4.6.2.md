# CHANGELOG — FlashVN v4.6.2

Ngày phát hành: 2026-12-27

## Sửa lỗi đã xác minh (v4.6.1 → v4.6.2)
- **Phrasal Verbs (`flashcard-app.html`)**:
  - `PV-BUG-01`: Đổi bộ lọc trạng thái (`pvStatusSelect`) nay đặt lại `pvState.quiz = null` để trắc nghiệm đồng bộ ngay với bộ lọc mới.
  - `PV-BUG-02`: Thay đổi từ khóa tìm kiếm (`pvSearchInput`) nay đặt lại `pvState.quiz = null`.
  - `PV-BUG-03`: Bấm **Học** từ danh sách dùng `data-pv-open-id` (ID ổn định) thay vì chỉ số `idx`, sửa lỗi mở nhầm thẻ khi bật đảo thứ tự.
  - `PV-BUG-04`: Thêm `pvNextIntervals(rec)` để 4 nút đánh giá SRS hiển thị chính xác khoảng thời gian ôn tiếp theo (`10 phút`, `1 ngày`, `3 ngày`, `8 ngày`...).
- **PWA / Phiên bản**:
  - `sw.js`: `flashvn-shell-v47` → `flashvn-shell-v48`.
  - `manifest.webmanifest`: cập nhật mô tả lên `v4.6.2` (liệt kê đầy đủ Phrasal Verbs 237 cụm).
  - `index.html` đồng bộ 1:1 với `flashcard-app.html`.
- **Kiểm thử hành vi**: `tests/regression-v462.js` chạy trực tiếp module Phrasal Verbs trong VM (`19 PASS / 0 FAIL`).
