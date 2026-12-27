# HƯỚNG DẪN BỔ SUNG CỤM ĐỘNG TỪ TRONG TƯƠNG LAI

1. Mở `phrasal-verbs-data.json` và thêm mục mới theo cấu trúc chuẩn:
   ```json
   {
     "id": "pv_break_012",
     "lesson": 1,
     "group": "BREAK",
     "order": 12,
     "phrase": "Break out of",
     "meaning_vi": "Thoát khỏi (nhà tù, thói quen...)",
     "source": "Ten_tai_lieu_nguon.docx"
   }
   ```
2. **Quan trọng**: Luôn dùng `id` mới duy nhất theo mẫu `pv_<group>_<stt>`; **không** đổi `id` của các mục cũ để không làm mất tiến độ SRS của người dùng.
3. Cập nhật mảng `const PHRASAL_VERBS_DATA = [...]` trong `flashcard-app.html`, đồng bộ sang `index.html`, tăng `FV_CACHE` trong `sw.js` và chạy `node tests/regression-v460.js`.
