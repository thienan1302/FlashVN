# BÁO CÁO ĐỐI CHIẾU CỤM ĐỘNG TỪ (WORD ↔ APP) — FlashVN v4.6.0

- Nguồn chính thức: `Tu_vung_cum_dong_tu_da_ra_soat.docx`
- Tổng số mục: **237** | Số buổi: **4** | Số nhóm: **19**
- Khác biệt giữa file Word và dữ liệu ứng dụng: **0** (khớp 1:1 từng dòng, từng dấu tiếng Việt, từng ID).
- ID trùng: **0** | Trường rỗng: **0** | Cụm trùng lặp: **0**.

## Thống kê theo 4 buổi và 19 nhóm
| Buổi | Nhóm | Số cụm |
|---|---|---|
| Buổi 1 | BREAK | 11 |
| Buổi 1 | BRING | 13 |
| Buổi 1 | COME | 17 |
| Buổi 1 | GET | 15 |
| Buổi 2 | GIVE | 10 |
| Buổi 2 | FALL | 10 |
| Buổi 2 | CALL | 10 |
| Buổi 2 | CATCH | 9 |
| Buổi 2 | SET | 10 |
| Buổi 3 | GO | 15 |
| Buổi 3 | KEEP | 15 |
| Buổi 3 | LOOK | 15 |
| Buổi 3 | MAKE | 15 |
| Buổi 4 | TAKE | 15 |
| Buổi 4 | PUT | 14 |
| Buổi 4 | TURN | 10 |
| Buổi 4 | CUT | 12 |
| Buổi 4 | RUN | 15 |
| Buổi 4 | WASH | 6 |

## Đối chiếu các ví dụ đặc biệt
- `Cut across`: `Đi ngược lại` (khớp nguyên văn file Word)
- `Fall back on`: `Phải dựa vào sự trợ giúp dự phòng` (khớp nguyên văn file Word)
- `Break even`: `Hòa vốn, không lãi không lỗ` (khớp nguyên văn file Word)
- `Look forward to`: `Háo hức trông đợi điều gì` (khớp nguyên văn file Word)
- `Put up with`: `Chịu đựng (ai đó / việc gì đó)` (khớp nguyên văn file Word)

## Kiểm thử thực tế (`tests/regression-v460.js`)
- **PASS**: 18/18 bài kiểm thử tự động (dữ liệu, ID, đếm theo buổi/nhóm, tìm kiếm không dấu, giao diện entry, SRS key tách biệt, bảo toàn Unit 1–10/IELTS/Writing, phiên bản & cache).
- **FAIL**: 0.
- **NOT TESTED**: Kiểm thử trực tiếp trên phần cứng thật (iPhone/iPad/Android/Windows/macOS) và chế độ điền câu ví dụ (chưa nhập do file Word không kèm câu ví dụ).

## Ghi chú ngữ nghĩa (đề xuất xem xét sau — KHÔNG tự ý sửa dữ liệu gốc)
- `Cut across`: tài liệu ghi "Đi ngược lại" (nghĩa chuẩn thông dụng khác còn có "đi tắt qua", "ảnh hưởng xuyên suốt"). Giữ nguyên theo tài liệu gốc.
- `Put out`: tài liệu ghi "Dập tắt (lửa) / Gây phiền hà cho ai". Giữ nguyên theo tài liệu gốc.

## Bảng toàn bộ 237 mục đã nhập
| ID | Buổi | Nhóm | STT | Cụm động từ | Nghĩa tiếng Việt |
|---|---|---|---|---|---|
| `pv_break_001` | 1 | BREAK | 1 | Break down | Hỏng hóc, sụp đổ, suy sụp |
| `pv_break_002` | 1 | BREAK | 2 | Break up | Chia tay, kết thúc |
| `pv_break_003` | 1 | BREAK | 3 | Break out | Bùng phát, nổ ra |
| `pv_break_004` | 1 | BREAK | 4 | Break in | Ngắt lời, cắt ngang, chen vào |
| `pv_break_005` | 1 | BREAK | 5 | Break off | Hủy, chấm dứt đột ngột |
| `pv_break_006` | 1 | BREAK | 6 | Break away | Trốn thoát, tách ra |
| `pv_break_007` | 1 | BREAK | 7 | Break through | Đột phá, vượt qua, xuyên qua |
| `pv_break_008` | 1 | BREAK | 8 | Break even | Hòa vốn, không lãi không lỗ |
| `pv_break_009` | 1 | BREAK | 9 | Break ground | Khởi công, tạo bước tiến mới |
| `pv_break_010` | 1 | BREAK | 10 | Break free | Giải phóng, giải thoát khỏi kìm kẹp |
| `pv_break_011` | 1 | BREAK | 11 | Break into | Đột nhập, xâm nhập vào |
| `pv_bring_001` | 1 | BRING | 1 | Bring about | Mang lại, dẫn đến, gây ra |
| `pv_bring_002` | 1 | BRING | 2 | Bring back | Gợi lại, gợi nhắc |
| `pv_bring_003` | 1 | BRING | 3 | Bring up | Nuôi dưỡng, chăm lớn |
| `pv_bring_004` | 1 | BRING | 4 | Bring down | Làm sụp đổ, hạ giá, làm ai đó buồn, làm giảm |
| `pv_bring_005` | 1 | BRING | 5 | Bring forward | Đẩy sớm lịch, làm việc gì đó sớm hơn dự kiến |
| `pv_bring_006` | 1 | BRING | 6 | Bring through | Giúp vượt qua cái gì đó (một giai đoạn, biến cố,...) |
| `pv_bring_007` | 1 | BRING | 7 | Bring someone round | Thuyết phục ai đó |
| `pv_bring_008` | 1 | BRING | 8 | Bring off | Hoàn thành việc gì đó khó khăn |
| `pv_bring_009` | 1 | BRING | 9 | Bring along | Mang theo |
| `pv_bring_010` | 1 | BRING | 10 | Bring to | Đưa đến, dẫn đến |
| `pv_bring_011` | 1 | BRING | 11 | Bring out | Phát hành, đưa ra |
| `pv_bring_012` | 1 | BRING | 12 | Bring over | Mang qua |
| `pv_bring_013` | 1 | BRING | 13 | Bring on something | Gây ra cái gì đó |
| `pv_come_001` | 1 | COME | 1 | Come across | Tình cờ thấy, tình cờ gặp |
| `pv_come_002` | 1 | COME | 2 | Come back | Quay lại, quay về |
| `pv_come_003` | 1 | COME | 3 | Come on | Nhanh lên (dùng để hối thúc) |
| `pv_come_004` | 1 | COME | 4 | Come out | Bộc lộ, công khai, công bố |
| `pv_come_005` | 1 | COME | 5 | Come up | Nảy ra, xuất hiện |
| `pv_come_006` | 1 | COME | 6 | Come along | Đi cùng, tiến triển |
| `pv_come_007` | 1 | COME | 7 | Come through | Vượt qua (khó khăn, thử thách,...) |
| `pv_come_008` | 1 | COME | 8 | Come over | Ghé sang, đến thăm |
| `pv_come_009` | 1 | COME | 9 | Come forward | Xung phong, tiên phong |
| `pv_come_010` | 1 | COME | 10 | Come in | Đi vào, bước vào |
| `pv_come_011` | 1 | COME | 11 | Come by | Kiếm được, vớ được |
| `pv_come_012` | 1 | COME | 12 | Come away | Bong ra, rời ra |
| `pv_come_013` | 1 | COME | 13 | Come up against something | Đối mặt, va phải cái gì đó |
| `pv_come_014` | 1 | COME | 14 | Come apart | Tách rời, vỡ ra |
| `pv_come_015` | 1 | COME | 15 | Come off | Xảy ra như dự kiến, thành công |
| `pv_come_016` | 1 | COME | 16 | Come about | Xảy ra, diễn ra |
| `pv_come_017` | 1 | COME | 17 | Come down | Hạ giá, giảm xuống |
| `pv_get_001` | 1 | GET | 1 | Get up | Thức dậy |
| `pv_get_002` | 1 | GET | 2 | Get on | Đi lên, lên xe |
| `pv_get_003` | 1 | GET | 3 | Get in | Đi vào, đến nơi |
| `pv_get_004` | 1 | GET | 4 | Get over | Vượt qua, chấm dứt |
| `pv_get_005` | 1 | GET | 5 | Get back | Nhận lại |
| `pv_get_006` | 1 | GET | 6 | Get away | Đi chỗ khác, trốn thoát |
| `pv_get_007` | 1 | GET | 7 | Get ahead | Dẫn đầu, tiến bộ |
| `pv_get_008` | 1 | GET | 8 | Get by | Xoay xở, cố gắng để sống |
| `pv_get_009` | 1 | GET | 9 | Get off | Rời khỏi, đi xuống (xe lớn như xe buýt) |
| `pv_get_010` | 1 | GET | 10 | Get down | Đi xuống, nằm xuống |
| `pv_get_011` | 1 | GET | 11 | Get someone down | Làm ai đó buồn |
| `pv_get_012` | 1 | GET | 12 | Get out | Đi ra, đi xuống (xe nhỏ như ô tô, taxi) |
| `pv_get_013` | 1 | GET | 13 | Get along with someone | Làm quen, thân với ai đó |
| `pv_get_014` | 1 | GET | 14 | Get through | Vượt qua |
| `pv_get_015` | 1 | GET | 15 | Get together | Tụ họp |
| `pv_give_001` | 2 | GIVE | 1 | Give up | Từ bỏ (một thói quen, một mục tiêu) |
| `pv_give_002` | 2 | GIVE | 2 | Give away | Tặng miễn phí / tiết lộ bí mật |
| `pv_give_003` | 2 | GIVE | 3 | Give back | Trả lại thứ gì đó cho chủ sở hữu |
| `pv_give_004` | 2 | GIVE | 4 | Give in | Đầu hàng, nhượng bộ |
| `pv_give_005` | 2 | GIVE | 5 | Give out | Phân phát / cạn kiệt, ngừng hoạt động |
| `pv_give_006` | 2 | GIVE | 6 | Give off | Tỏa ra, phát ra (mùi hương, nhiệt, ánh sáng) |
| `pv_give_007` | 2 | GIVE | 7 | Give way to | Bị thay thế bởi / nhường chỗ cho |
| `pv_give_008` | 2 | GIVE | 8 | Give it up (for/to sb) | Vỗ tay hoan nghênh ai đó |
| `pv_give_009` | 2 | GIVE | 9 | Give onto | Thông ra, nhìn ra một hướng |
| `pv_give_010` | 2 | GIVE | 10 | Give over to | Dành thời gian / nỗ lực cho một việc cụ thể |
| `pv_fall_001` | 2 | FALL | 1 | Fall over | Vấp vào, ngã nhào |
| `pv_fall_002` | 2 | FALL | 2 | Fall into | Bắt đầu làm gì / rơi vào trạng thái gì |
| `pv_fall_003` | 2 | FALL | 3 | Fall down | Ngã xuống đất / thất bại trong việc gì đó |
| `pv_fall_004` | 2 | FALL | 4 | Fall behind | Tụt lại phía sau (tiến độ, học tập) |
| `pv_fall_005` | 2 | FALL | 5 | Fall out (with) | Cãi nhau và nghỉ chơi với ai đó |
| `pv_fall_006` | 2 | FALL | 6 | Fall through | (Kế hoạch) bị hỏng, không thành hiện thực |
| `pv_fall_007` | 2 | FALL | 7 | Fall apart | Vỡ vụn / suy sụp hoàn toàn |
| `pv_fall_008` | 2 | FALL | 8 | Fall back on | Phải dựa vào sự trợ giúp dự phòng |
| `pv_fall_009` | 2 | FALL | 9 | Fall for | Bị lừa bởi cái gì đó / phải lòng ai đó |
| `pv_fall_010` | 2 | FALL | 10 | Fall in with | Đồng tình với / gia nhập một nhóm người |
| `pv_call_001` | 2 | CALL | 1 | Call back | Gọi điện thoại lại cho ai đó |
| `pv_call_002` | 2 | CALL | 2 | Call for | Đòi hỏi, yêu cầu |
| `pv_call_003` | 2 | CALL | 3 | Call off | Hủy bỏ một sự kiện đã lên lịch |
| `pv_call_004` | 2 | CALL | 4 | Call on/upon | Mời ai đó phát biểu / tới thăm ai đó |
| `pv_call_005` | 2 | CALL | 5 | Call out | La hét to / yêu cầu sự giúp đỡ khẩn cấp |
| `pv_call_006` | 2 | CALL | 6 | Call in | Ghé thăm nhanh / gọi điện cho chương trình |
| `pv_call_007` | 2 | CALL | 7 | Call up | Gọi nhập ngũ / gợi nhớ lại kí ức |
| `pv_call_008` | 2 | CALL | 8 | Call forth | Gợi ra một phản ứng hoặc cảm xúc mạnh |
| `pv_call_009` | 2 | CALL | 9 | Call around | Liên lạc với nhiều nơi để tìm thông tin |
| `pv_call_010` | 2 | CALL | 10 | Call at | (Tàu, xe) dừng lại ở một bến nào đó |
| `pv_catch_001` | 2 | CATCH | 1 | Catch up (with) | Theo kịp, đuổi kịp ai đó |
| `pv_catch_002` | 2 | CATCH | 2 | Catch on | Trở nên phổ biến / hiểu ra vấn đề gì đó |
| `pv_catch_003` | 2 | CATCH | 3 | Catch out | Bắt quả tang ai đó làm sai / lừa dối |
| `pv_catch_004` | 2 | CATCH | 4 | Catch up on | Làm bù để bù đắp phần việc còn thiếu |
| `pv_catch_005` | 2 | CATCH | 5 | Catch at | Cố gắng chộp lấy, nắm lấy cái gì |
| `pv_catch_006` | 2 | CATCH | 6 | Catch in | Bị mắc kẹt vào cái gì đó / bị mắng |
| `pv_catch_007` | 2 | CATCH | 7 | Catch up in | Bị cuốn vào (một tình huống xấu) |
| `pv_catch_008` | 2 | CATCH | 8 | Catch away | Giật lấy, lấy đi một cách đột ngột |
| `pv_catch_009` | 2 | CATCH | 9 | Catch off guard | Khiến ai đó ngạc nhiên (họ không phòng bị) |
| `pv_set_001` | 2 | SET | 1 | Set up | Thiết lập, thành lập (công ty, máy móc) |
| `pv_set_002` | 2 | SET | 2 | Set off | Khởi hành một chuyến đi |
| `pv_set_003` | 2 | SET | 3 | Set out | Bắt đầu một nhiệm vụ / mục tiêu lớn |
| `pv_set_004` | 2 | SET | 4 | Set back | Làm chậm tiến độ / tốn bao nhiêu tiền |
| `pv_set_005` | 2 | SET | 5 | Set aside | Gạt sang một bên / tiết kiệm (tiền, thời gian) |
| `pv_set_006` | 2 | SET | 6 | Set in | (Thời tiết xấu) bắt đầu và kéo dài |
| `pv_set_007` | 2 | SET | 7 | Set about | Bắt đầu làm việc gì đó một cách quyết tâm |
| `pv_set_008` | 2 | SET | 8 | Set forth | Trình bày, đưa ra ý kiến / kế hoạch |
| `pv_set_009` | 2 | SET | 9 | Set on/upon | Tấn công, cho ai đó bất ngờ |
| `pv_set_010` | 2 | SET | 10 | Set apart | Làm cho ai đó / cái gì đó trở nên nổi bật |
| `pv_go_001` | 3 | GO | 1 | Go through | Trải qua (khó khăn, quá trình) |
| `pv_go_002` | 3 | GO | 2 | Go about (doing sth) | Bắt tay vào làm gì theo cách nào đó |
| `pv_go_003` | 3 | GO | 3 | Go against | Đi ngược lại, phản đối |
| `pv_go_004` | 3 | GO | 4 | Go ahead with | Tiếp tục thực hiện (kế hoạch) |
| `pv_go_005` | 3 | GO | 5 | Go back on | Thất hứa, không giữ lời |
| `pv_go_006` | 3 | GO | 6 | Go beyond | Vượt quá giới hạn |
| `pv_go_007` | 3 | GO | 7 | Go by | Trôi qua (thời gian) |
| `pv_go_008` | 3 | GO | 8 | Go down as | Được ghi nhớ như là |
| `pv_go_009` | 3 | GO | 9 | Go in for | Tham gia / theo đuổi (sở thích, nghề) |
| `pv_go_010` | 3 | GO | 10 | Go off | Mất hứng / (bom súng) nổ / (chuông) reo |
| `pv_go_011` | 3 | GO | 11 | Go on about | Nói dai dẳng về |
| `pv_go_012` | 3 | GO | 12 | Go over | Xem xét kỹ, ôn lại |
| `pv_go_013` | 3 | GO | 13 | Go toward | Đóng góp |
| `pv_go_014` | 3 | GO | 14 | Go wrong | Gặp trục trặc |
| `pv_go_015` | 3 | GO | 15 | Go under | Chìm xuống |
| `pv_keep_001` | 3 | KEEP | 1 | Keep up with | Theo kịp (tiến độ, người khác) |
| `pv_keep_002` | 3 | KEEP | 2 | Keep away | Không cho phép ai đó gần thứ gì |
| `pv_keep_003` | 3 | KEEP | 3 | Keep in | Kiềm chế |
| `pv_keep_004` | 3 | KEEP | 4 | Keep to oneself | Giữ bí mật |
| `pv_keep_005` | 3 | KEEP | 5 | Keep out | Tránh xa, ngăn chặn |
| `pv_keep_006` | 3 | KEEP | 6 | Keep around | Giữ ở gần, để sử dụng lại sau |
| `pv_keep_007` | 3 | KEEP | 7 | Keep down | Kìm nén, kiềm chế |
| `pv_keep_008` | 3 | KEEP | 8 | Keep off | Tránh xa |
| `pv_keep_009` | 3 | KEEP | 9 | Keep on | Tiếp tục |
| `pv_keep_010` | 3 | KEEP | 10 | Keep back from | Không chia sẻ |
| `pv_keep_011` | 3 | KEEP | 11 | Keep at | Tiếp tục làm việc, không ngừng nghỉ |
| `pv_keep_012` | 3 | KEEP | 12 | Keep on top of | Kiểm soát tốt (công việc) |
| `pv_keep_013` | 3 | KEEP | 13 | Keep across something | Giữ, tiếp tục cập nhật tình hình về cái gì |
| `pv_keep_014` | 3 | KEEP | 14 | Keep alive | Cứu sống, không để chết đi |
| `pv_keep_015` | 3 | KEEP | 15 | Keep apart | Giữ khoảng cách, không để gần nhau |
| `pv_look_001` | 3 | LOOK | 1 | Look into | Điều tra, xem xét kỹ |
| `pv_look_002` | 3 | LOOK | 2 | Look down on | Coi thường |
| `pv_look_003` | 3 | LOOK | 3 | Look up to | Ngưỡng mộ |
| `pv_look_004` | 3 | LOOK | 4 | Look back on | Nhìn lại (quá khứ) |
| `pv_look_005` | 3 | LOOK | 5 | Look ahead to | Hướng tới tương lai |
| `pv_look_006` | 3 | LOOK | 6 | Look out for | Để ý, đề phòng |
| `pv_look_007` | 3 | LOOK | 7 | Look over | Xem xét nhanh |
| `pv_look_008` | 3 | LOOK | 8 | Look through | Xem kỹ (tài liệu) |
| `pv_look_009` | 3 | LOOK | 9 | Look beyond | Nhìn xa hơn |
| `pv_look_010` | 3 | LOOK | 10 | Look sth up | Tra cứu |
| `pv_look_011` | 3 | LOOK | 11 | Look after | Chăm sóc |
| `pv_look_012` | 3 | LOOK | 12 | Look at something | Nhìn nhận khách quan |
| `pv_look_013` | 3 | LOOK | 13 | Look forward to | Háo hức trông đợi điều gì |
| `pv_look_014` | 3 | LOOK | 14 | Look to sb for sth | Trông cậy vào ai |
| `pv_look_015` | 3 | LOOK | 15 | Look around | Tham quan |
| `pv_make_001` | 3 | MAKE | 1 | Make up for | Bù đắp / bồi thường |
| `pv_make_002` | 3 | MAKE | 2 | Make up | Bịa chuyện |
| `pv_make_003` | 3 | MAKE | 3 | Make towards | Đi theo một hướng nhất định |
| `pv_make_004` | 3 | MAKE | 4 | Make use of | Tận dụng |
| `pv_make_005` | 3 | MAKE | 5 | Make off | Chạy trốn |
| `pv_make_006` | 3 | MAKE | 6 | Make of | Hiểu hoặc có ý kiến |
| `pv_make_007` | 3 | MAKE | 7 | Make for | Đưa ra kết quả hay tình huống |
| `pv_make_008` | 3 | MAKE | 8 | Make off with | Đánh cắp thứ gì đó |
| `pv_make_009` | 3 | MAKE | 9 | Make over | Thay đổi diện mạo |
| `pv_make_010` | 3 | MAKE | 10 | Make with | Đưa cho (thường bị bắt buộc) |
| `pv_make_011` | 3 | MAKE | 11 | Make away with | Ăn trộm, ăn cắp |
| `pv_make_012` | 3 | MAKE | 12 | Make up with | Giảng hòa |
| `pv_make_013` | 3 | MAKE | 13 | Make after | Đuổi theo |
| `pv_make_014` | 3 | MAKE | 14 | Make into | Chuyển cái này thành cái khác |
| `pv_make_015` | 3 | MAKE | 15 | Make out | Hiểu rõ / nhìn thấy rõ |
| `pv_take_001` | 4 | TAKE | 1 | Take after | Giống một ai đó trong gia đình (ngoại hình / tính cách) |
| `pv_take_002` | 4 | TAKE | 2 | Take back | Rút lại lời nói / mang đồ đi trả lại cửa hàng |
| `pv_take_003` | 4 | TAKE | 3 | Take someone in | Lừa gạt ai đó |
| `pv_take_004` | 4 | TAKE | 4 | Take up | Bắt đầu một sở thích, thói quen / chiếm không gian, thời gian |
| `pv_take_005` | 4 | TAKE | 5 | Take someone aback | Làm ai đó bất ngờ |
| `pv_take_006` | 4 | TAKE | 6 | Take over | Tiếp quản, nối nghiệp |
| `pv_take_007` | 4 | TAKE | 7 | Take against | Bắt đầu ghét ai đó |
| `pv_take_008` | 4 | TAKE | 8 | Take apart | Tháo rời các bộ phận của cái gì đó ra |
| `pv_take_009` | 4 | TAKE | 9 | Take out | Lấy cái gì đó ra / mời ai đó đi chơi |
| `pv_take_010` | 4 | TAKE | 10 | Take for | Nhầm tưởng là |
| `pv_take_011` | 4 | TAKE | 11 | Take down | Đánh bại / Hạ bệ |
| `pv_take_012` | 4 | TAKE | 12 | Take on | Tuyển dụng / Đảm nhận một công việc, trách nhiệm |
| `pv_take_013` | 4 | TAKE | 13 | Take through | Giải thích chi tiết |
| `pv_take_014` | 4 | TAKE | 14 | Take to | Bắt đầu yêu thích / Có thói quen |
| `pv_take_015` | 4 | TAKE | 15 | Take aside | Kéo ra một chỗ riêng |
| `pv_put_001` | 4 | PUT | 1 | Put off | Trì hoãn |
| `pv_put_002` | 4 | PUT | 2 | Put aside | Gạt sang một bên / Tiết kiệm (tiền, thời gian) |
| `pv_put_003` | 4 | PUT | 3 | Put on | Mặc (quần áo) / Tăng cân / Bật (thiết bị) |
| `pv_put_004` | 4 | PUT | 4 | Put up with | Chịu đựng (ai đó / việc gì đó) |
| `pv_put_005` | 4 | PUT | 5 | Put in | Dành (thời gian, công sức) vào việc gì |
| `pv_put_006` | 4 | PUT | 6 | Put out | Dập tắt (lửa) / Gây phiền hà cho ai |
| `pv_put_007` | 4 | PUT | 7 | Put back | Để lại chỗ cũ / Lùi lịch trình |
| `pv_put_008` | 4 | PUT | 8 | Put through | Nối máy (điện thoại) / Làm ai đó khổ sở |
| `pv_put_009` | 4 | PUT | 9 | Put away | Cất đi (vào đúng vị trí) / Tống vào tù |
| `pv_put_010` | 4 | PUT | 10 | Put across | Truyền đạt (ý tưởng) một cách rõ ràng |
| `pv_put_011` | 4 | PUT | 11 | Put over | Diễn đạt / Giải thích |
| `pv_put_012` | 4 | PUT | 12 | Put forward | Đề xuất (ý kiến, kế hoạch, ứng viên) |
| `pv_put_013` | 4 | PUT | 13 | Put forth | Đưa ra (nỗ lực, ý kiến) – trang trọng hơn |
| `pv_put_014` | 4 | PUT | 14 | Put together | Lắp ráp / Kết hợp / Chuẩn bị xong |
| `pv_turn_001` | 4 | TURN | 1 | Turn around | Quay đầu lại / Cải thiện, làm một doanh nghiệp / tình huống tốt lên |
| `pv_turn_002` | 4 | TURN | 2 | Turn away | Quay mặt đi chỗ khác / Từ chối không cho ai vào (cửa hàng, sự kiện) |
| `pv_turn_003` | 4 | TURN | 3 | Turn back | Quay trở lại đường cũ / Bắt ai đó phải quay về |
| `pv_turn_004` | 4 | TURN | 4 | Turn down | Vặn nhỏ (âm lượng, nhiệt độ) / Từ chối (một lời mời, lời đề nghị) |
| `pv_turn_005` | 4 | TURN | 5 | Turn in | Đi ngủ (giao tiếp) / Nộp bài, nộp báo cáo / Giao nộp tội phạm |
| `pv_turn_006` | 4 | TURN | 6 | Turn into | Trở thành, biến thành một cái gì đó khác |
| `pv_turn_007` | 4 | TURN | 7 | Turn off | Tắt (thiết bị, đèn) / Làm ai đó mất hứng (slang) |
| `pv_turn_008` | 4 | TURN | 8 | Turn out | Hóa ra là / Tham gia một sự kiện / Sản xuất ra cái gì đó |
| `pv_turn_009` | 4 | TURN | 9 | Turn to | Tìm đến ai đó để xin giúp đỡ, lời khuyên / Chuyển sang một trang sách |
| `pv_turn_010` | 4 | TURN | 10 | Turn up | Vặn to (âm lượng) / Xuất hiện (thường là bất ngờ hoặc sau khi bị mất) |
| `pv_cut_001` | 4 | CUT | 1 | Cut across | Đi ngược lại |
| `pv_cut_002` | 4 | CUT | 2 | Cut back | Cắt tỉa |
| `pv_cut_003` | 4 | CUT | 3 | Cut back on | Cắt giảm chi tiêu |
| `pv_cut_004` | 4 | CUT | 4 | Cut down | Làm nhục |
| `pv_cut_005` | 4 | CUT | 5 | Cut down on | Tiết chế |
| `pv_cut_006` | 4 | CUT | 6 | Cut in | Nói xen vào |
| `pv_cut_007` | 4 | CUT | 7 | Cut it out | Thôi đi! |
| `pv_cut_008` | 4 | CUT | 8 | Cut off | Cô lập |
| `pv_cut_009` | 4 | CUT | 9 | Cut out | Cắt bỏ, loại bỏ |
| `pv_cut_010` | 4 | CUT | 10 | Cut out on | Bỏ rơi |
| `pv_cut_011` | 4 | CUT | 11 | Cut through | Vượt qua |
| `pv_cut_012` | 4 | CUT | 12 | Cut up | Làm đau lòng |
| `pv_run_001` | 4 | RUN | 1 | Run across | Tình cờ thấy |
| `pv_run_002` | 4 | RUN | 2 | Run after | Theo đuổi |
| `pv_run_003` | 4 | RUN | 3 | Run against | Chạy đua |
| `pv_run_004` | 4 | RUN | 4 | Run along | Đi đi |
| `pv_run_005` | 4 | RUN | 5 | Run around | Chạy đôn chạy đáo |
| `pv_run_006` | 4 | RUN | 6 | Run away | Né tránh / Thoát ly |
| `pv_run_007` | 4 | RUN | 7 | Run by | Xin ý kiến / Tham khảo |
| `pv_run_008` | 4 | RUN | 8 | Run down | Chỉ trích / Xuống cấp |
| `pv_run_009` | 4 | RUN | 9 | Run for | Ứng cử |
| `pv_run_010` | 4 | RUN | 10 | Run in | Chạy thử máy móc |
| `pv_run_011` | 4 | RUN | 11 | Run off | Sao chép nhanh / Rời đi |
| `pv_run_012` | 4 | RUN | 12 | Run off with | Lừa dối / Cuỗm đi |
| `pv_run_013` | 4 | RUN | 13 | Run into | Chạm trán / Đâm vào |
| `pv_run_014` | 4 | RUN | 14 | Run over | Vượt quá / Kiểm tra lại |
| `pv_run_015` | 4 | RUN | 15 | Run past | Giải thích lại |
| `pv_wash_001` | 4 | WASH | 1 | Wash away | Gột rửa / Xóa tan |
| `pv_wash_002` | 4 | WASH | 2 | Wash out | Hủy bỏ do mưa |
| `pv_wash_003` | 4 | WASH | 3 | Wash up | Trôi dạt vào bờ / Rửa tay |
| `pv_wash_004` | 4 | WASH | 4 | Wash down | Uống kèm để trôi thức ăn |
| `pv_wash_005` | 4 | WASH | 5 | Wash over someone | Bao trùm / Phớt lờ |
| `pv_wash_006` | 4 | WASH | 6 | Wash off | Rửa trôi / Xóa sạch |