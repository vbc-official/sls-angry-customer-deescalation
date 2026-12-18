# Kỹ năng hạ nhiệt và xử lý khách hàng bức xúc trên mạng xã hội/hotline

> **Nhóm chuyên môn:** Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng | **Kho độc lập:** `vbc-official/sls-angry-customer-deescalation` | **Giấy phép:** MIT

Trang bị quy trình và mẫu câu thực chiến giúp đội ngũ CSKH hạ nhiệt cảm xúc khách hàng đang tức giận trên Hotline hoặc bình luận tiêu cực trên mạng xã hội (Facebook, TikTok, Google Maps), chuyển hóa khủng hoảng thành cơ hội giữ chân khách hàng.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Kỹ năng hạ nhiệt và xử lý khách hàng bức xúc trên mạng xã hội/hotline** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Khách hàng gọi điện lên tổng đài lớn tiếng, chửi bới hoặc đe dọa khiếu nại lên cơ quan chức năng/báo chí.
- Xuất hiện bình luận tiêu cực, bài đăng bóc phốt sản phẩm/dịch vụ trên Fanpage, TikTok, hội nhóm hoặc đánh giá 1 sao trên Google Maps.
- Nhân viên CSKH mới dễ bị hoảng loạn, cãi tay đôi với khách hoặc vội vàng xóa bình luận khiến khủng hoảng bùng phát mạnh hơn.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `sls-angry-customer-deescalation` để thực hiện: Kỹ năng hạ nhiệt và xử lý khách hàng bức xúc trên mạng xã hội/hotline."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Kỹ năng hạ nhiệt và xử lý khách hàng bức xúc trên mạng xã hội/hotline."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Kỹ năng hạ nhiệt và xử lý khách hàng bức xúc trên mạng xã hội/hotline."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Mô hình xử lý cảm xúc L.E.A.R.N / H.E.A.R.D (Hear - Empathize - Apologize - Resolve - Diagnose).
- Nguyên tắc xử lý khủng hoảng truyền thông mạng xã hội: Phản hồi công khai nhanh, lịch sự - Kéo vào kênh riêng (Inbox/Hotline) để giải quyết - Cập nhật kết quả minh bạch.
- Luật Bảo vệ quyền lợi người tiêu dùng 19/2023/QH15 và Bộ luật Dân sự (quyền phản ánh của khách hàng và giới hạn bảo vệ danh dự nhân viên trước hành vi xúc phạm quá mức).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Bối cảnh sự cố & Kênh phát sinh** | Nội dung bức xúc của khách hàng, kênh liên hệ (Hotline, Comment công khai, Review 1 sao) và lịch sử đơn hàng. |
| **Khung thẩm quyền đền bù nhanh (Empowerment)** | Mức ngân sách/quà tặng/voucher tối đa CSKH được phép tự quyết ngay lập tức để xoa dịu khách mà không cần chờ sếp. |
| **Giới hạn ranh giới giao tiếp** | Quy định xử lý khi khách hàng có lời lẽ lăng mạ nặng nề hoặc đe dọa nhân viên. |
| **Đầu mối xử lý khủng hoảng** | Thông tin liên hệ Quản lý CSKH và Bộ phận Truyền thông/Pháp lý khi sự việc có dấu hiệu lan truyền. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Bối cảnh sự cố & Kênh phát sinh": "<Nội dung bức xúc của khách hàng, kênh liên hệ (H>",
  "Khung thẩm quyền đền bù nhanh (Empowerment)": "<Mức ngân sách/quà tặng/voucher tối đa CSKH được >",
  "Giới hạn ranh giới giao tiếp": "<Quy định xử lý khi khách hàng có lời lẽ lăng mạ >",
  "Đầu mối xử lý khủng hoảng": "<Thông tin liên hệ Quản lý CSKH và Bộ phận Truyền>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm soát bản thân và Lắng nghe trọn vẹn (Hear)
  - Giữ bình tĩnh, hạ tông giọng xuống trầm và chậm hơn khách hàng; tuyệt đối không ngắt lời khi khách đang trút giận.
  - Ghi chép lại các dữ kiện chính và cảm xúc của khách để chứng tỏ sự lắng nghe thực sự.

### Bước 2: Đồng cảm và Xin lỗi chân thành không bào chữa (Empathize & Apologize)
  - Công nhận cảm xúc bực bội của khách hàng trước khi giải thích đúng sai (ví dụ: 'Em rất hiểu sự bức xúc của anh/chị khi gặp trải nghiệm không mong muốn này').
  - Đưa ra lời xin lỗi trực diện về trải nghiệm khách đang gặp phải, tránh dùng các từ đổ lỗi như 'nhưng', 'do hệ thống', 'tại bên vận chuyển'.

### Bước 3: Xử lý bình luận công khai trên Mạng xã hội theo quy tắc 30 phút
  - Trả lời bình luận công khai trong vòng <= 30-60 phút với thái độ cầu thị, nhận trách nhiệm tiếp nhận và mời khách vào Inbox/Hotline riêng để bảo mật thông tin đơn hàng.
  - Tuyệt đối KHÔNG xóa bình luận khiếu nại thật hoặc tranh cãi tay đôi dưới phần bình luận (chỉ ẩn/xóa nội dung spam, chứa từ ngữ thô tục vi phạm tiêu chuẩn cộng đồng).

### Bước 4: Đưa ra phương án khắc phục cụ thể và vượt kỳ vọng (Resolve)
  - Nêu rõ giải pháp, thời hạn hoàn thành chính xác và sử dụng quyền hạn đền bù nhanh (hoàn tiền, đổi mới hỏa tốc, tặng voucher) nếu lỗi thuộc về doanh nghiệp.
  - Với trường hợp khách hiểu nhầm hoặc lỗi từ phía khách, giải thích nhẹ nhàng dựa trên bằng chứng và hỗ trợ tối đa trong phạm vi cho phép.

### Bước 5: Theo dõi sau xử lý và giữ ranh giới bảo vệ nhân viên
  - Gọi lại hoặc nhắn tin xác nhận khách đã hài lòng sau khi sự cố được giải quyết; nếu phù hợp, nhờ khách cập nhật lại đánh giá.
  - Áp dụng quy trình cảnh báo 2 lần và chuyển cấp cho Quản lý nếu khách hàng tiếp tục chửi bới, xúc phạm nhân phẩm nhân viên quá giới hạn.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc 80/20 cảm xúc: Khi khách hàng đang giận dữ, 80% vấn đề là cảm xúc và chỉ 20% là logic; phải hạ nhiệt cảm xúc trước mới giải quyết được logic.
- Tốc độ phản hồi mạng xã hội: <= 30 phút cho bình luận tiêu cực có nguy cơ lan truyền; chuyển vào Inbox riêng ngay sau câu chào công khai.
- Quyền tự quyết CSKH (Service Recovery Empowerment): Trao quyền cho CSKH tự xử lý đền bù giá trị nhỏ (ví dụ: <= 200.000 - 500.000 VNĐ) ngay trong cuộc gọi để chốt sự hài lòng tức thì.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Xóa bình luận khiếu nại thật trên Facebook/TikTok khiến khách hàng tức giận chụp màn hình đăng lên các hội nhóm lớn gây khủng hoảng truyền thông.
- [!] Cãi lý 'Anh/chị không đọc kỹ hướng dẫn trước khi dùng' ngay khi khách hàng đang nóng giận.
- [!] Hứa suông 'Bên em sẽ kiểm tra lại rồi báo sau' mà không có mốc thời gian cụ thể, khiến khách hàng càng thêm mất niềm tin.

### Checklist đầu ra bắt buộc
- [ ] Kịch bản hạ nhiệt 5 bước (H.E.A.R.D) kèm danh sách câu nên nói và câu cấm kỵ trên Hotline.
- [ ] Quy trình phản ứng với bình luận tiêu cực/review 1 sao trên Facebook, TikTok, Google Maps.
- [ ] Bảng hạn mức quyền tự quyết đền bù nhanh (Service Recovery Matrix) cho nhân viên CSKH.
- [ ] Quy trình xử lý tình huống khách hàng xúc phạm nhân viên quá giới hạn.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/sls-angry-customer-deescalation.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\sls-angry-customer-deescalation` (Windows) hoặc `~/.gemini/config/plugins/sls-angry-customer-deescalation` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/sls-angry-customer-deescalation/` vào `.agents/skills/sls-angry-customer-deescalation` hoặc `.claude/skills/sls-angry-customer-deescalation`.

### Cấu trúc tệp trong Repository
```text
sls-angry-customer-deescalation/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/sls-angry-customer-deescalation/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
