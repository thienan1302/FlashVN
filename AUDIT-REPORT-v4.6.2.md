# BÁO CÁO RÀ SOÁT & NGHIỆM THU — FlashVN v4.6.2

## 1. Danh sách lỗi đã xác minh và sửa

| Mã lỗi | Module | Hiện tượng | Nguyên nhân | Cách sửa | Kết quả |
|---|---|---|---|---|---|
| PV-BUG-01 | Phrasal Verbs | Đổi bộ lọc **Trạng thái** khi đang làm Trắc nghiệm vẫn dùng bộ câu hỏi cũ | `pvStatusSelect` listener thiếu `pvState.quiz = null` | Reset `pvState.quiz = null` khi đổi trạng thái | PASS (`T-PV-11`) |
| PV-BUG-02 | Phrasal Verbs | Gõ từ khóa **Tìm kiếm** khi đang làm Trắc nghiệm vẫn dùng bộ câu hỏi cũ | `pvSearchInput` listener thiếu `pvState.quiz = null` | Reset `pvState.quiz = null` khi thay đổi từ khóa | PASS (`T-PV-11`) |
| PV-BUG-03 | Phrasal Verbs | Bấm **Học** từ chế độ Danh sách có thể mở nhầm thẻ khi đã bấm **Đảo** | `pvRenderList` dùng chỉ số `idx` của mảng chưa đảo (`useShuffle=false`) | Đổi sang `data-pv-open-id` theo ID ổn định và tìm vị trí đúng trong `pvFiltered(true)` | PASS (`T-PV-12`) |
| PV-BUG-04 | Phrasal Verbs | Nhãn thời gian trên 4 nút SRS cố định (`1 ngày`, `3+ ngày`, `7+ ngày`) không khớp lịch ôn thực tế | Chưa tính trước khoảng ôn theo `ease`/`interval` hiện tại | Thêm helper `pvNextIntervals(rec)` để hiển thị đúng khoảng ôn tiếp theo | PASS (`T-PV-06..08`) |
| PWA-SYNC-01 | Manifest / SW | Mô tả trong `manifest.webmanifest` còn ghi phiên bản cũ & thiếu thông tin Phrasal Verbs | Chưa cập nhật đồng bộ khi phát hành v4.6.1 | Cập nhật `manifest.webmanifest` → `v4.6.2` (liệt kê đầy đủ 237 cụm), `sw.js` → `flashvn-shell-v48`, đồng bộ `index.html === flashcard-app.html` | PASS (`T-PWA-01..03`) |

## 2. Báo cáo bảo toàn dữ liệu

| Dữ liệu | Trước sửa (`v4.6.1`) | Sau sửa (`v4.6.2`) | Sai lệch |
|---|---|---|---|
| Unit 1–10 | 656 thẻ | 656 thẻ | 0 |
| IELTS Vocabulary | 5.000 (Free 2.500 / Premium 5.000) | 5.000 (Free 2.500 / Premium 5.000) | 0 |
| Phrasal Verbs | 237 cụm (4 buổi · 19 nhóm) | 237 cụm (4 buổi · 19 nhóm) | 0 |
| Writing Bank (`writing-bank.json`) | 263 đề (SHA-256 `948b240a...`) | 263 đề (SHA-256 `948b240a...`) | 0 |
| V-ACT | 832 gốc (`vactBuildPool` dedup → 776) | 832 gốc (`vactBuildPool` dedup → 776) | 0 |

## 3. Hạng mục chưa kiểm thử (`NOT TESTED` / `NEEDS VERIFICATION`)
- **Thiết bị thật** (`NOT TESTED`): iPhone, iPad, Android, Windows, macOS (sandbox không có phần cứng thật).
- **Gemini API thật & Supabase thật** (`NOT TESTED`): chưa gọi trực tiếp endpoint ngoài (đã test hành vi qua VM/mock).
- **Đối chiếu ảnh nguồn gốc bên ngoài của 58 đề Writing Task 1 thiếu hình & 130 đề Task 2 `scan_only`** (`NEEDS VERIFICATION`).
- **Chế độ điền câu ví dụ Phrasal Verbs** (`NOT TESTED`): chưa kích hoạt vì file Word gốc không kèm câu ví dụ.
