# FlashVN v4.5.0 — Báo cáo kiểm thử & nghiệm thu

**Ngày kiểm thử:** 26/12/2026
**Minh bạch môi trường:** Kiểm thử tự động trong sandbox (Node.js v18.20.4 + Python 3). **Không có thiết bị thật Windows/macOS/iPhone/iPad/Android**, do đó các mục phần cứng ghi rõ **`NOT TESTED`**.

## 1. Bảng độ bao phủ từ vựng Unit 1–10
| Unit | Tổng thẻ | Có IPA | Có 2 ví dụ & bản dịch | Có collocation | Chưa hoàn tất |
| --- | ---: | ---: | ---: | ---: | ---: |
| Unit 1: Life stories we admire | 77 | 77 | 77 | 77 | 0 |
| Unit 2: A multicultural world | 59 | 59 | 59 | 59 | 0 |
| Unit 3: Green living | 58 | 58 | 58 | 58 | 0 |
| Unit 4: Urbanisation | 56 | 56 | 56 | 56 | 0 |
| Unit 5: The world of work | 68 | 68 | 68 | 68 | 0 |
| Unit 6: Artificial Intelligence | 53 | 53 | 53 | 53 | 0 |
| Unit 7: The world of mass media | 50 | 50 | 50 | 50 | 0 |
| Unit 8: Wildlife conservation | 110 | 110 | 110 | 110 | 0 |
| Unit 9: Career paths | 50 | 50 | 50 | 50 | 0 |
| Unit 10: Lifelong learning | 75 | 75 | 75 | 75 | 0 |
| **Tổng** | **656** | **656** | **656** | **656** | **0** |

- **Tổng thẻ bổ sung IPA mới:** 2 thẻ sửa thiếu (`u4_52` `high-rise`, `u5_63` `nine-to-five`) + chuẩn hóa trường `ipa` riêng cho 656/656 thẻ.
- **Tổng câu ví dụ & bản dịch:** 1.312 câu tiếng Anh + 1.312 bản dịch tiếng Việt.
- **Tổng collocation & nghĩa tiếng Việt:** 1.207 cụm (chọn số lượng tự nhiên, không ép đủ 3 cho thành ngữ/cụm cố định).
- **Trùng lặp / bất thường ID:** 0 ID trùng lặp (656 ID duy nhất khớp 100% báo cáo trước).
- **Phương pháp kiểm tra chất lượng:** Đối chiếu tự động từng ID/field/regex IPA + kiểm tra biên soạn theo chủ đề từng Unit, không dùng mẫu câu lặp máy móc. **Chưa thể xác minh (`UNVERIFIED`):** Đọc soát thủ công bởi giáo viên tiếng Anh bản ngữ cho toàn bộ 1.312 câu.

## 2. Kết quả kiểm thử kỹ thuật & hồi quy
| Hạng mục | Trạng thái | Ghi chú |
| --- | --- | --- |
| `tests/regression-v450.js` | **PASS** (13/13) | 656 thẻ, 0 trùng ID, 656 IPA, 1.312 ví dụ EN/VI, 1.207 collocation, migration giữ `mastery`/ghi chú/thẻ tự tạo & idempotent, SW `flashvn-shell-v42`, manifest `v4.5.0`. |
| Cú pháp toàn bộ `<script>` inline | **PASS** (12/12) | 0 lỗi cú pháp (Node `new Function`). |
| `writing-bank.json` SHA-256 | **PASS** | Trước và sau đều là `948b240a7e73b2f2febb3c77dea1ee0e5196a42d6735b22c0f24fc81cf2cc347` (754.288 B, 263 đề). |
| Nguồn gốc số liệu biểu đồ 263 đề Writing | **UNVERIFIED** | SHA-256 bất biến chứng minh không bị sửa trong đợt nâng cấp này, không chứng minh nguồn số liệu gốc bên ngoài. |
| Khác biệt cache `flashvn-shell-v40` → `v41` → `v42` | **PASS** | Là nâng cấp phiên bản hợp lệ trong `sw.js` để kích hoạt cập nhật PWA; không phải lỗi thực tế. |
| Kiểm thử giao diện 9 kích thước (320×568 → 1920×1080) | **SIMULATED / CSS REVIEW** | Đã bổ sung `.fv-study-back-scroll`, `overflow-x: clip`, `min-height`, `:focus-visible`, safe-area; chưa đo pixel trên trình duyệt thật. |
| Windows 10/11 (Chrome / Edge) | **NOT TESTED** | Cần test thiết bị thật theo checklist bên dưới. |
| macOS (Safari / Chrome) | **NOT TESTED** | Cần test thiết bị thật theo checklist bên dưới. |
| iPhone (Safari & PWA) / iPad (dọc & ngang) | **NOT TESTED** | Cần test thiết bị thật, đặc biệt TTS `fvSpeakEn` & cuộn mặt sau thẻ dài. |
| Android (Chrome & PWA đã cài) | **NOT TESTED** | Cần test `beforeinstallprompt`, nút Back đóng modal & giọng đọc offline. |
| Đăng ký / đăng nhập / Free-Premium / đồng bộ 2 thiết bị | **NOT TESTED** | Không thao tác lên tài khoản thật trong sandbox; cần test bằng tài khoản thử nghiệm. |

## 3. Lỗi đã phát hiện & hạn chế tồn đọng
| ID | Mức độ | Mô tả | Cách xử lý |
| --- | --- | --- | --- |
| FV450-01 | Trung bình | 2 thẻ (`u4_52`, `u5_63`) thiếu IPA `/.../` ở bản `v4.4.0`. | **Đã sửa** (`/ˌhaɪ ˈraɪz/`, `/ˌnaɪn tə ˈfaɪv/`), xác nhận PASS trong `regression-v450.js`. |
| FV450-02 | Thấp | Chưa có thiết bị thật Windows/macOS/iOS/Android để nghe trực tiếp giọng đọc TTS & kiểm tra bàn phím ảo. | Ghi rõ `NOT TESTED` + kèm checklist nghiệm thu cho người dùng. |

## 4. Checklist tự kiểm thử trên thiết bị thật
- [ ] Mở `https://thienan1302.github.io/FlashVN/`, xác nhận hiện toast cập nhật lên `v4.5.0` mà không tự reload.
- [ ] Kiểm tra Unit 1–10: thấy IPA ngay mặt trước; lật mặt sau thấy nghĩa, 2 ví dụ EN/VI có nút 🔊 riêng và danh sách collocations.
- [ ] Nhấn `Nghe từ` → `🔊` ví dụ 1 → `🔊` ví dụ 2 → chuyển thẻ nhanh (không phát chồng âm thanh, không đọc tiếng Việt bằng giọng EN).
- [ ] Xác nhận tiến độ (`mastery`), ghi chú cũ và trạng thái Premium vẫn giữ nguyên sau khi cập nhật.
- [ ] Xoay dọc/ngang trên iPad và thu/phóng cửa sổ trên macOS/Windows: không tràn ngang, nút `Cần ôn / Đã thuộc` luôn chạm được.
- [ ] Test phím tắt `Space`, `←/→`, `R` (nghe lại), `?` (hướng dẫn), `Esc` (đóng modal) trên máy tính; thử gõ vào ô tìm kiếm đảm bảo phím tắt không chen ngang.
- [ ] Tắt mạng: mở lại PWA đã cài, xác nhận Unit 1–10 + IPA + ví dụ + collocation vẫn xem được đầy đủ ngoại tuyến.
