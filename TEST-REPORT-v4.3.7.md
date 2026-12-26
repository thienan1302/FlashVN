# TEST REPORT — FlashVN v4.3.7 (YouTube IFrame Player API)

## 1. Kiểm thử mã nguồn & tự động (Node.js — `tests/regression-v437.js`)
Kết quả: **8 PASS, 0 FAIL**
- PASS: `writing-bank.json` giữ nguyên SHA-256 (`948b240a7e73b2f2febb3c77dea1ee0e5196a42d6735b22c0f24fc81cf2cc347`).
- PASS: `sw.js` (`flashvn-shell-v39`) loại trừ rõ cả 5 host YouTube khỏi bộ nhớ đệm.
- PASS: CSP cho phép đầy đủ `script-src` & `frame-src` của YouTube IFrame Player API.
- PASS: Toàn bộ thẻ `<script>` nội tuyến phân tích cú pháp sạch.
- PASS: Đúng video ID `g9Xy8AfK-1w`, link gốc fallback và API chính thức `https://www.youtube.com/iframe_api`.
- PASS: Có single-instance guard, không autoplay khi mở app, xử lý lỗi `2/5/100/101/150` và timeout `10s`.
- PASS: Hook phối hợp `fvYtDuckForSpeech` / `fvYtRestoreAfterSpeech` gắn đúng vào `fvMusicDuckForSpeech` / `fvMusicRestoreAfterSpeech`.
- PASS: Giữ nguyên fix `DOMContentLoaded` (v4.3.5) và 656 thẻ Unit 1–10.

## 2. Kiểm thử thực tế trên thiết bị / tên miền thật (`NOT TESTED`)
Môi trường hiện tại không có trình duyệt iPhone Safari thật hoặc kết nối GitHub Pages live, nên các mục sau là **NOT TESTED**:
1. Chạm Play và xác nhận video `g9Xy8AfK-1w` cho phép nhúng & phát trên `https://thienan1302.github.io/FlashVN/`.
2. Tạm dừng rồi tiếp tục.
3. Chuyển Unit / Mini-Quiz / Gõ chính tả khi video YouTube đang phát.
4. Bấm nghe phát âm từ vựng → kiểm tra tạm dừng & tự tiếp tục YouTube trên Safari iOS.
5. Mất mạng và kết nối lại trên máy thật.
6. Mở từ màn hình chính (PWA standalone) trên iPhone.
7. Phản ứng khi khóa màn hình (lưu ý: iOS Safari & YouTube IFrame API không hỗ trợ phát nền khi khóa màn hình).
