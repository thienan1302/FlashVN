# FlashVN v4.5.0 — Changelog (Unit 1–10 Vocabulary Enrichment & Multi-Platform QA)

**Ngày phát hành:** 26/12/2026
**Phạm vi:** Nâng cấp trực tiếp từ `v4.4.0` trên **1 mã nguồn PWA duy nhất** tương thích GitHub Pages (`/FlashVN/`), Windows, macOS, iOS/iPadOS và Android.

## 1. Nâng cấp toàn bộ 656 flashcard Unit 1–10
- Bổ sung dữ liệu học sâu trực tiếp vào `DEFAULT_DECKS` (offline-first, hoạt động ngay cả trong bản HTML đơn):
  - **`pos`** (từ loại) & **`ipa`** (phiên âm Anh-Anh chuẩn `/.../`): **656 / 656** thẻ.
  - Sửa **2 thẻ thiếu phiên âm gạch chéo**: `u4_52` (`high-rise` → `/ˌhaɪ ˈraɪz/`) và `u5_63` (`nine-to-five` → `/ˌnaɪn tə ˈfaɪv/`).
  - **`examples`**: **656 / 656** thẻ có **2 câu ví dụ tiếng Anh tự nhiên + bản dịch tiếng Việt** (tổng **1.312 câu ví dụ + 1.312 bản dịch**).
  - **`collocations`**: **656 / 656** thẻ có **collocation tự nhiên + nghĩa tiếng Việt** (tổng **1.207 collocation** — không nhồi cụm từ gượng ép).
- Giữ nguyên tuyệt đối **`id`**, **`front`**, **`back`**, **`mastery`** của toàn bộ 656 thẻ.
- Nâng `DEFAULT_DECKS_CONTENT_VER` từ `'4.3.1'` → `'4.5.0'` và cập nhật `fvMergeDefaultDecksContent()` để **tự động nạp nội dung mới mà vẫn giữ nguyên `mastery`, ghi chú, thẻ tự tạo và lịch sử SRS** của người dùng cũ.

## 2. Thiết kế flashcard Unit 1–10 đồng bộ trải nghiệm IELTS
- **Mặt trước:** Từ tiếng Anh + **từ loại (`pos`) + phiên âm IPA** hiển thị ngay dưới từ (không cần bấm Gợi ý) + nút nghe `Nghe EN` / `Chậm` + gợi ý lật thẻ.
- **Mặt sau:** Từ + từ loại + IPA + nút `Nghe từ` + **Nghĩa tiếng Việt** + **2 thẻ câu ví dụ (EN + bản dịch VI + nút 🔊 nghe từng câu ví dụ riêng biệt qua `fvSpeakEn`)** + danh sách **Collocations (EN — nghĩa VI)**.
- Vùng cuộn độc lập `.fv-study-back-scroll` bên trong mặt sau giúp nội dung dài trên điện thoại nhỏ (`320px–390px`) đọc thoải mái, **không tràn ngang và không che nút Cần ôn / Đã thuộc**.

## 3. PWA & Đa nền tảng
- `manifest.webmanifest`: mô tả `v4.5.0`, giữ nguyên `orientation: "any"` và `icon-512-maskable.png`.
- `sw.js`: nâng cache từ **`flashvn-shell-v41`** → **`flashvn-shell-v42`** (thay đổi phiên bản hợp lệ để phân phối nội dung mới; giữ nguyên loại trừ YouTube / Supabase / Gemini API).
- `FlashVNMultiPlatform`: cập nhật `version: '4.5.0'`, giữ nguyên phím tắt `R`, `?`, `Esc`, công tắc `fv_shortcuts_enabled_v1` và thông báo cập nhật SW không tự reload.

## 4. Bảo toàn dữ liệu
- `writing-bank.json` (263 đề): **giữ nguyên tuyệt đối**, SHA-256 `948b240a7e73b2f2febb3c77dea1ee0e5196a42d6735b22c0f24fc81cf2cc347`.
- Không chứa bất kỳ file `*-PRIVATE.*` nào trong gói ZIP phát hành.
