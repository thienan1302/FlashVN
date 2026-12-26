# CHANGELOG — FlashVN v4.3.7 (Official YouTube IFrame Player API — g9Xy8AfK-1w)

## Tóm tắt
Nâng cấp phần nhạc nền YouTube trong **FlashVN Music** từ iframe tĩnh (v4.3.6) lên **YouTube IFrame Player API chính thức (`YT.Player`)** với đúng video bạn yêu cầu:
- Video: **HỌC BÀI TRONG 1H VỚI NHẠC TẬP TRUNG // MÌNH HỌC, BẠN CÙNG HỌC** (`@Studywithmer`)
- Video ID: **`g9Xy8AfK-1w`** (`https://www.youtube.com/watch?v=g9Xy8AfK-1w`)

Không tải MP3, không trích xuất âm thanh từ bên thứ ba, không thay đổi dữ liệu Unit 1–10 (656 thẻ), IELTS Writing (`writing-bank.json` giữ nguyên SHA-256) hay tiến độ học.

## Thay đổi chính trong v4.3.7
- **CSP (`flashcard-app.html`)**: bổ sung `https://www.youtube.com https://s.ytimg.com` vào `script-src` và `frame-src 'self' https://www.youtube-nocookie.com https://www.youtube.com`.
- **Trình phát `YT.Player` đơn thể (single-instance)**:
  - Chỉ khởi tạo khi người dùng bấm **`▶ Phát YouTube`** (không tự phát khi mở app).
  - Tái sử dụng cùng một instance `ytPlayer` — bấm Play nhiều lần không tạo trình phát trùng.
  - Đồng bộ trạng thái thật từ `onStateChange`: `Chưa mở`, `Đang tải…`, `Đang phát`, `Tạm dừng`, `Tạm dừng đọc từ`, `Đã kết thúc`, `Lỗi phát`.
  - Xử lý đầy đủ mã lỗi YouTube (`2`, `5`, `100`, `101`, `150` — báo rõ nếu chủ kênh tắt quyền nhúng kèm nút **`Mở video gốc trên YouTube ↗`**).
  - Timeout tải API `10s` + phát hiện mất mạng (`online`/`offline`) kèm nút **`Thử lại`**.
  - Nút **`Thu gọn`** / **`Hiện video`** giữ nguyên video đang phát trong DOM (tuân thủ yêu cầu hiển thị của YouTube) và không reload khi chuyển Unit, Flashcard, Mini-Quiz hoặc Gõ chính tả.
- **Phối hợp Đọc từ vựng ↔ YouTube**:
  - `fvMusicDuckForSpeech()` gọi `fvYtDuckForSpeech()` tạm dừng YouTube khi bấm nghe từ vựng (`fvSpeakText`).
  - `fvMusicRestoreAfterSpeech()` gọi `fvYtRestoreAfterSpeech()` thử phát lại nếu trước đó bị tạm dừng do đọc từ (không bật lại nếu người dùng chủ động dừng); nếu Safari chặn tự phát lại sẽ hiện thông báo chạm **`▶ Tiếp tục YT`**.
  - Lỗi YouTube hoàn toàn tách biệt, không ảnh hưởng engine đọc từ vựng v4.3.2.
- **Service Worker (`sw.js` → `flashvn-shell-v39`)**: bổ sung danh sách loại trừ rõ ràng (`youtube.com`, `youtube-nocookie.com`, `youtu.be`, `ytimg.com`, `googlevideo.com`) để không bao giờ cache API hay luồng video YouTube.
- **Kiểm thử tự động**: thêm `tests/regression-v437.js` (`8 PASS, 0 FAIL`).
