# TEST REPORT — FlashVN v4.3.2 (Audio Audit & Fix)

## 1. Kiểm thử tự động (Node.js — `tests/regression-v432.js`)
Kết quả: **10 PASS, 0 FAIL**
- PASS: `writing-bank.json` giữ nguyên SHA-256 (`948b240a7e73b2f2febb3c77dea1ee0e5196a42d6735b22c0f24fc81cf2cc347`).
- PASS: `sw.js` (`flashvn-shell-v34`) và `manifest.webmanifest` (`v4.3.2`) hợp lệ, không cắt cụt.
- PASS: Toàn bộ thẻ `<script>` nội tuyến phân tích cú pháp JavaScript không lỗi.
- PASS: Toàn ứng dụng chỉ còn đúng 1 lệnh `window.speechSynthesis.speak()` nằm trong `fvSpeakText`; `speakEnWord` và `ieltsSpeak` đều định tuyến qua `fvSpeakEn`.
- PASS: Đủ nút loa trên Flashcard, danh sách Unit, Gõ chính tả, Mini-Quiz, SRS Review và banner thông báo lỗi + nút Thử lại.
- PASS: Hàm `fvSplitEnglishForms` / `cleanEnglishForSpeech` xử lý đúng từ đơn, cụm từ, dấu gạch nối, dấu nháy thẳng/cong, ngoặc giới từ `devote (to)`, bỏ IPA & nhãn từ loại, tách thẻ 3 dạng `sustain / sustainable / sustainability`.
- PASS: Đủ hook vòng đời `voiceschanged`, `visibilitychange`, `pagehide`, `pageshow`, `paused.resume()`, giữ tham chiếu `window._fvLastUtterance`, hủy âm thanh khi chuyển màn hình / Prev / Next / Shuffle / Quiz Next / Dictation Next.
- PASS: Mock `SpeechSynthesis` kiểm tra mất mạng (`navigator.onLine === false`) ưu tiên giọng `localService: true` và bật thông báo fallback.
- PASS: Chế độ Gõ chính tả không lộ từ tiếng Anh trong vùng đề trước khi nộp bài.
- PASS: Toàn bộ 656/656 thẻ Unit 1–10 tạo chuỗi đọc tiếng Anh không rỗng và không còn dấu `/`.

## 2. Những mục CHƯA KIỂM THỬ (`NOT TESTED` — không có thiết bị iPhone thật)
- **NOT TESTED**: Âm thanh thực tế qua loa/tai nghe trên Safari iPhone & PWA mở từ màn hình chính.
- **NOT TESTED**: Phản ứng thực tế sau khi khóa màn hình mở lại hoặc chuyển app trên iOS.
- **NOT TESTED**: Chất lượng đọc từng giọng `en-GB` / `en-US` hệ thống iOS khi tắt Wi-Fi/4G hoàn toàn.
- **NOT TESTED**: Nâng cấp Service Worker trực tiếp `flashvn-shell-v33` → `flashvn-shell-v34` trên thiết bị thật.

## 3. Giới hạn phụ thuộc nền tảng (Safari / iOS / Web Speech API)
- Safari/iOS chỉ cho phép phát âm thanh từ thao tác chạm trực tiếp của người dùng; không thể đảm bảo tự phát trước khi chạm.
- Danh sách giọng đọc (`en-GB`, `en-US`, `vi-VN`) và khả năng chạy offline phụ thuộc gói giọng hệ thống đã tải trên iPhone (`Cài đặt → Trợ năng → Nội dung được đọc → Giọng nói`).
- Công tắc gạt im lặng (Silent/Ring switch) hoặc âm lượng Media thấp trên iPhone có thể khiến Web Speech không phát ra tiếng dù mã chạy bình thường.
