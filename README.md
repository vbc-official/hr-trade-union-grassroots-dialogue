# Tổ chức đối thoại định kỳ và hạch toán kinh phí công đoàn 2%

> **Nhóm chuyên môn:** Nhân sự, Lao động, Lương & BHXH 2026 | **Kho độc lập:** `vbc-official/hr-trade-union-grassroots-dialogue` | **Giấy phép:** MIT

Hướng dẫn doanh nghiệp thực hiện nghĩa vụ tổ chức Đối thoại định kỳ tại nơi làm việc, Hội nghị người lao động và tính toán, trích nộp, quyết toán Kinh phí công đoàn 2% đúng quy định pháp luật lao động và Luật Công đoàn 2024.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Tổ chức đối thoại định kỳ và hạch toán kinh phí công đoàn 2%** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Khi doanh nghiệp cần tổ chức đối thoại định kỳ tại nơi làm việc (ít nhất 01 lần/năm) hoặc đối thoại khi có vụ việc (xây dựng quy chế, cắt giảm lao động, sa thải).
- Khi kế toán/nhân sự tính và trích nộp Kinh phí công đoàn 2% hàng tháng trên quỹ tiền lương làm căn cứ đóng BHXH.
- Khi thành lập Công đoàn cơ sở (CĐCS) hoặc tiếp nhận hướng dẫn từ Liên đoàn Lao động quận/huyện.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `hr-trade-union-grassroots-dialogue` để thực hiện: Tổ chức đối thoại định kỳ và hạch toán kinh phí công đoàn 2%."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Tổ chức đối thoại định kỳ và hạch toán kinh phí công đoàn 2%."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Tổ chức đối thoại định kỳ và hạch toán kinh phí công đoàn 2%."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Bộ luật Lao động 2019 (Điều 63, 64 về đối thoại tại nơi làm việc; Chương XIII về tổ chức đại diện người lao động tại cơ sở).
- Nghị định 145/2020/NĐ-CP (Điều 37 đến Điều 48 quy định chi tiết về thực hiện quy chế dân chủ ở cơ sở tại nơi làm việc).
- Luật Công đoàn 2024 (số 50/2024/QH15, có hiệu lực từ 01/07/2025) và Nghị định 191/2013/NĐ-CP (và văn bản thay thế/hướng dẫn) về tài chính công đoàn.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Tình trạng tổ chức công đoàn** | Doanh nghiệp đã có Công đoàn cơ sở (CĐCS) hay chưa có CĐCS. |
| **Quỹ tiền lương đóng BHXH hàng tháng** | Tổng quỹ lương làm căn cứ đóng BHXH bắt buộc của toàn bộ người lao động. |
| **Số lượng lao động hiện tại** | Tổng số NLĐ để xác định số lượng thành viên đại diện đối thoại. |
| **Nội dung cần đối thoại / tham vấn** | Tình hình sản xuất kinh doanh, thực hiện HĐLĐ, điều kiện làm việc, quy chế mới hoặc kiến nghị của NLĐ. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Tình trạng tổ chức công đoàn": "<Doanh nghiệp đã có Công đoàn cơ sở (CĐCS) hay ch>",
  "Quỹ tiền lương đóng BHXH hàng tháng": "<Tổng quỹ lương làm căn cứ đóng BHXH bắt buộc của>",
  "Số lượng lao động hiện tại": "<Tổng số NLĐ để xác định số lượng thành viên đại >",
  "Nội dung cần đối thoại / tham vấn": "<Tình hình sản xuất kinh doanh, thực hiện HĐLĐ, đ>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Xác định nghĩa vụ trích nộp Kinh phí công đoàn 2% và Đoàn phí
  - Kinh phí công đoàn (KPCĐ) = 2% quỹ tiền lương làm căn cứ đóng BHXH cho NLĐ: Doanh nghiệp BẮT BUỘC đóng dù đã thành lập CĐCS hay chưa.
  - Đoàn phí công đoàn (hiện hành theo hướng dẫn Tổng LĐLĐ): Chỉ thu đối với người là đoàn viên công đoàn (nếu chưa có CĐCS và chưa có đoàn viên thì không thu đoàn phí của NLĐ).

### Bước 2: Hạch toán và phân phối KPCĐ đúng tỷ lệ
  - Nộp 2% KPCĐ cho Công đoàn cấp trên quản lý trực tiếp (thường cùng kỳ đóng BHXH hàng tháng).
  - Nếu đã có CĐCS: Công đoàn cấp trên trích lại phần tỷ lệ quy định (theo Luật Công đoàn 2024 và hướng dẫn tài chính công đoàn) cho CĐCS chi hoạt động chăm lo đời sống NLĐ; doanh nghiệp được hạch toán khoản 2% KPCĐ vào chi phí hợp lệ khi tính thuế TNDN.

### Bước 3: Chuẩn bị và bầu nhóm đại diện đối thoại tại nơi làm việc
  - Mỗi bên (NSDLĐ và NLĐ) cử ít nhất 03 đại diện tham gia đối thoại (nếu chưa có CĐCS thì tổ chức cho NLĐ bầu nhóm đại diện đối thoại).
  - Chuẩn bị nội dung đối thoại và gửi cho bên kia trước ít nhất 05 ngày làm việc.

### Bước 4: Tổ chức cuộc họp Đối thoại định kỳ và lập Biên bản
  - Tổ chức đối thoại định kỳ ít nhất 01 lần trong năm; đảm bảo có đủ thành phần đại diện hai bên theo khoản 3 Điều 39 NĐ 145/2020/NĐ-CP.
  - Lập Biên bản đối thoại có chữ ký của đại diện các bên và công bố công khai các nội dung đã thống nhất tại nơi làm việc trong vòng 03 ngày làm việc kể từ ngày kết thúc.

### Bước 5: Theo dõi thực hiện cam kết và lưu trữ hồ sơ
  - Theo dõi tiến độ giải quyết các kiến nghị của NLĐ nêu trong biên bản đối thoại.
  - Lưu trữ đầy đủ Biên bản đối thoại, Quy chế dân chủ ở cơ sở để xuất trình khi thanh tra lao động kiểm tra.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Kinh phí công đoàn phải đóng hàng tháng = 2% x Tổng quỹ tiền lương làm căn cứ đóng BHXH bắt buộc của NLĐ (là chi phí của doanh nghiệp, không trừ vào lương NLĐ).
- Tần suất đối thoại bắt buộc: Định kỳ ít nhất 01 lần/năm; Ngoài ra bắt buộc đối thoại theo vụ việc khi ban hành Nội quy lao động, Thang bảng lương, Quy chế đánh giá hoàn thành công việc, hoặc khi cắt giảm lao động theo Điều 42.
- Công khai kết quả đối thoại: Trong thời hạn 03 ngày làm việc kể từ ngày kết thúc đối thoại.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Hiểu nhầm rằng công ty chưa thành lập Công đoàn cơ sở thì không phải đóng Kinh phí công đoàn 2% (dẫn đến bị truy thu 2% nhiều năm liền).
- [!] Khấu trừ 2% Kinh phí công đoàn từ tiền lương của người lao động (trái luật, chỉ được thu đoàn phí từ đoàn viên theo quy định).
- [!] Bỏ qua thủ tục tổ chức Đối thoại định kỳ hàng năm và không có Quy chế dân chủ ở cơ sở, dễ bị xử phạt khi thanh tra Sở Lao động.

### Checklist đầu ra bắt buộc
- [ ] Bảng tính và kế hoạch trích nộp Kinh phí công đoàn 2% hàng tháng.
- [ ] Quy chế dân chủ ở cơ sở tại nơi làm việc chuẩn Nghị định 145/2020/NĐ-CP.
- [ ] Bộ hồ sơ tổ chức Đối thoại định kỳ (Thông báo, Danh sách đại diện, Nội dung gửi trước 5 ngày, Biên bản đối thoại).
- [ ] Thông báo công khai kết quả đối thoại tại nơi làm việc trong 03 ngày làm việc.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/hr-trade-union-grassroots-dialogue.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\hr-trade-union-grassroots-dialogue` (Windows) hoặc `~/.gemini/config/plugins/hr-trade-union-grassroots-dialogue` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/hr-trade-union-grassroots-dialogue/` vào `.agents/skills/hr-trade-union-grassroots-dialogue` hoặc `.claude/skills/hr-trade-union-grassroots-dialogue`.

### Cấu trúc tệp trong Repository
```text
hr-trade-union-grassroots-dialogue/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/hr-trade-union-grassroots-dialogue/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
