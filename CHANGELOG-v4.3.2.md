# CHANGELOG — FlashVN v4.3.2 (Unified Audio & Pronunciation Engine)

## Tóm tắt
Chuẩn hóa toàn bộ hệ thống phát âm Web Speech API cho Tiếng Anh Unit 1–10 (656 thẻ) và IELTS Vocabulary về một engine duy nhất (`fvSpeakText` / `fvSpeakEn` / `fvStopAllSpeech`). Không thay đổi dữ liệu IELTS Writing (`writing-bank.json` giữ nguyên SHA-256) và không làm mất tiến độ học/SRS/ghi chú.

## Nguyên nhân lỗi đã xác nhận trong v4.3.1
1. Có 3 cơ chế gọi `window.speechSynthesis.speak()` rời rạc (`speakCurrentCardSequence`, `speakEnWord`, `ieltsSpeak`) và `testSelectedViVoice`, không dùng chung quản lý vòng đời hay hủy âm thanh.
2. Màn hình Flashcard (`#viewStudy`) không có nút nghe EN độc lập (chỉ có "Tự động EN→VI"), không có chọn giọng Anh-Anh / Anh-Mỹ (`en-GB` / `en-US`).
3. Danh sách thẻ trong Unit (`#viewManage`), Mini-Quiz (`#viewEnQuiz`) và Sổ tay SRS (`#viewReview`) chưa có nút nghe.
4. `speakCurrentCardSequence()` không có `onerror` nên khi Safari/iOS lỗi phát âm, chế độ tự động đọc bị treo ở trạng thái "Đang đọc thẻ...".
5. Không có `fvSpeechGen` / `fvAutoSeqGen` nên thao tác bấm nhanh, lật thẻ hoặc chuyển thẻ có thể gây đua sự kiện (`onend` của thẻ cũ tác động sang thẻ mới).
6. Không lưu tham chiếu `window._fvLastUtterance` dễ gặp lỗi GC của Safari làm ngắt tiếng giữa từ.
7. Chuyển màn hình (`setView`) chỉ gọi `stopAutoPlay(true)` khi rời `'study'`, không hủy `speakEnWord`/`ieltsSpeak` đang phát.
8. Chưa xử lý `visibilitychange`/`pagehide`/`pageshow` và `speechSynthesis.resume()` khi khóa màn hình hoặc chuyển ứng dụng trên iOS.
9. 45 thẻ có dấu `/` (nhiều dạng từ) bị đọc gộp thành một chuỗi hoặc đọc cả chữ "slash" ở `speakEnWord`.
10. Không có cảnh báo fallback khi thiếu giọng yêu cầu hoặc khi mất mạng với giọng cloud.

## Thay đổi chính trong v4.3.2
- **Engine thống nhất (`flashcard-app.html`)**: `fvIsSpeechSupported()`, `fvSpeakText()`, `fvSpeakEn()`, `fvStopAllSpeech()`, `fvPickVoiceDetailed()`, `fvSplitEnglishForms()`, `cleanEnglishForSpeech()`, `fvRetryLastSpeech()`, `fvHideSpeechNotice()`.
- **Chỉ 1 điểm gọi `window.speechSynthesis.speak()`** duy nhất trong toàn ứng dụng (nằm trong `fvSpeakText`).
- **Tách dạng từ & làm sạch văn bản**: tự bỏ IPA `/ˈ.../`, bỏ nhãn từ loại `(n)/(v)/(adj)...`, mở ngoặc giới từ `devote (to)` → `devote to`, chuẩn hóa nháy cong `’` → `'`, giữ nguyên dấu gạch nối (`zero-waste lifestyle`), tách 45 thẻ chứa `/` thành từng nút nghe riêng trên Flashcard.
- **Chọn giọng & tốc độ**: thêm `enAccentSelect` (`en-GB` Anh-Anh / `en-US` Anh-Mỹ) lưu `localStorage` (`flashvn_en_accent_v1`, `flashvn_en_rate_v1`), nút "Thử EN", tốc độ Thường (`0.96`) và Chậm (`0.72`).
- **Phủ đủ 6 vị trí**:
  1. Flashcard (`#viewStudy`): nút **Nghe EN**, **Chậm**, và thanh **Từng dạng** cho thẻ có `/`.
  2. Danh sách Unit (`#viewManage`): nút loa trên từng dòng thẻ.
  3. Gõ chính tả (`#viewEnDict`): nút **Nghe lại**, **Nghe chậm**, chọn Anh-Anh/Anh-Mỹ, không lộ đáp án khi nghe lại, có thông báo + lối tắt sang Mini-Quiz nếu thiết bị không hỗ trợ TTS.
  4. Mini-Quiz (`#viewEnQuiz`): nút nghe bên cạnh câu hỏi EN→VI và trên thanh phản hồi kết quả.
  5. Ôn tập câu sai SRS (`#viewReview`): nút nghe trên đáp án tiếng Anh **sau khi** người dùng bấm "Xem đáp án".
  6. IELTS Vocabulary (`#viewIelts`): `ieltsSpeak()` định tuyến qua `fvSpeakEn()`.
- **PWA / Cache**: `sw.js` → `flashvn-shell-v34`, `manifest.webmanifest` → `v4.3.2`.
- **Kiểm thử tự động**: thêm `tests/regression-v432.js` (`10 PASS, 0 FAIL`).
