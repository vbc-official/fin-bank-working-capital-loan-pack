# Lập bộ hồ sơ vay vốn lưu động và hạn mức tín dụng ngân hàng

> **Nhóm chuyên môn:** Tài chính Doanh nghiệp, Dòng tiền & Gọi vốn | **Kho độc lập:** `vbc-official/fin-bank-working-capital-loan-pack` | **Giấy phép:** MIT

Chuẩn bị trọn bộ hồ sơ xin cấp hạn mức tín dụng (Credit Line) hoặc vay vốn lưu động ngắn hạn tại ngân hàng thương mại Việt Nam, bao gồm phương án sử dụng vốn, giải trình dòng tiền trả nợ và tối ưu chỉ số tài chính thẩm định.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Lập bộ hồ sơ vay vốn lưu động và hạn mức tín dụng ngân hàng** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp cần vay vốn lưu động phục vụ nhập hàng, sản xuất mùa vụ hoặc mở rộng đơn hàng lớn.
- Cần tái cấp hoặc nâng hạn mức tín dụng hằng năm tại ngân hàng đang giao dịch hoặc mở rộng sang ngân hàng mới.
- Hồ sơ từng bị ngân hàng từ chối hoặc cắt giảm hạn mức do báo cáo tài chính chưa giải trình rõ năng lực trả nợ.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `fin-bank-working-capital-loan-pack` để thực hiện: Lập bộ hồ sơ vay vốn lưu động và hạn mức tín dụng ngân hàng."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Lập bộ hồ sơ vay vốn lưu động và hạn mức tín dụng ngân hàng."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Lập bộ hồ sơ vay vốn lưu động và hạn mức tín dụng ngân hàng."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Các tổ chức tín dụng 2024 và Thông tư 39/2016/TT-NHNN (được sửa đổi bởi Thông tư 06/2023/TT-NHNN, Thông tư 12/2024/TT-NHNN) về hoạt động cho vay của TCTD.
- Quy định về thẩm định nhu cầu vốn lưu động hợp lý (VLĐ cần thiết = Chi phí SXKD / Vòng quay VLĐ - Vốn tự có tham gia).
- Hệ thống chấm điểm tín dụng nội bộ ngân hàng thương mại (Financial & Non-financial Scoring).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Hồ sơ pháp lý doanh nghiệp** | Giấy chứng nhận ĐKKD, Điều lệ công ty, Biên bản họp HĐQT/HĐTV về việc vay vốn và thế chấp, CCCD người đại diện. |
| **Báo cáo tài chính 2-3 năm gần nhất** | BCTC đã kiểm toán hoặc nộp thuế kèm Tờ khai thuế GTGT, Bảng cân đối phát sinh và Thuyết minh công nợ/tồn kho. |
| **Hồ sơ chứng minh đầu ra - đầu vào** | Hợp đồng kinh tế đầu vào/đầu ra, đơn đặt hàng (PO), sao kê tài khoản ngân hàng 6-12 tháng gần nhất. |
| **Tài sản bảo đảm (nếu có)** | Giấy chứng nhận quyền sử dụng đất, máy móc thiết bị, hàng tồn kho hoặc quyền đòi nợ dự kiến thế chấp. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Hồ sơ pháp lý doanh nghiệp": "<Giấy chứng nhận ĐKKD, Điều lệ công ty, Biên bản >",
  "Báo cáo tài chính 2-3 năm gần nhất": "<BCTC đã kiểm toán hoặc nộp thuế kèm Tờ khai thuế>",
  "Hồ sơ chứng minh đầu ra - đầu vào": "<Hợp đồng kinh tế đầu vào/đầu ra, đơn đặt hàng (P>",
  "Tài sản bảo đảm (nếu có)": "<Giấy chứng nhận quyền sử dụng đất, máy móc thiết>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm tra sức khỏe tài chính và điều kiện vay theo Thông tư 39/2016
  - Kiểm tra lịch sử tín dụng (CIC) của doanh nghiệp và người đại diện theo pháp luật để đảm bảo không có nợ xấu nhóm 2-5.
  - Tính các chỉ số ngân hàng soi kỹ: Hệ số thanh toán hiện hành (>1.1), Hệ số nợ/Vốn chủ sở hữu, Khả năng trả nợ DSCR (>1.2) và lãi ròng 2 năm gần nhất.

### Bước 2: Tính toán nhu cầu vốn lưu động và đề xuất hạn mức tối ưu
  - Lập bảng tính Nhu cầu vốn lưu động (Working Capital Requirement) dựa trên kế hoạch doanh thu năm tới, chu kỳ tồn kho, phải thu và phải trả.
  - Xác định tỷ lệ vốn tự có tham gia phương án (thường tối thiểu 15-30% tổng nhu cầu vốn) để chứng minh năng lực đối ứng.

### Bước 3: Soạn Phương án sử dụng vốn và Kế hoạch dòng tiền trả nợ
  - Trình bày rõ mục đích vay (thanh toán tiền hàng, mở L/C, bảo lãnh), chu kỳ luân chuyển hàng hóa và nguồn thu trả nợ trực tiếp.
  - Lập bảng dự báo dòng tiền 12 tháng chứng minh nguồn thu từ hợp đồng đầu ra đủ trả gốc và lãi đúng hạn.

### Bước 4: Chuẩn bị bộ giải trình các điểm nhạy cảm trên BCTC
  - Giải trình trước các khoản mục dễ bị thẩm định viên thắc mắc: tồn kho tăng cao, phải thu quá hạn, tạm ứng nhân viên lớn hoặc vay mượn cá nhân.
  - Bổ sung bảng kê chi tiết hợp đồng đầu ra, danh sách khách hàng lớn và đối tác cung cấp uy tín.

### Bước 5: Hoàn thiện hồ sơ pháp lý, tài sản bảo đảm và làm việc với ngân hàng
  - Rà soát tính khớp nối giữa Nghị quyết HĐQT/HĐTV với Điều lệ công ty về thẩm quyền vay và thế chấp tài sản.
  - Chuẩn bị kịch bản trả lời phỏng vấn thẩm định thực địa (Site Visit) tại văn phòng, nhà xưởng hoặc kho hàng.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Hạn mức tín dụng tối đa hợp lý = Nhu cầu VLĐ bình quân kỳ kế hoạch - Vốn lưu động ròng tự có - Vay ngắn hạn tại các TCTD khác.
- Vòng quay vốn lưu động = Doanh thu thuần / Vốn lưu động bình quân.
- DSCR (Debt Service Coverage Ratio) = (EBITDA - Thuế đã nộp) / (Gốc vay phải trả + Lãi vay trong kỳ), ngân hàng thường yêu cầu >= 1.2x - 1.5x.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Nộp BCTC thuế có lãi quá mỏng hoặc lỗ giả tạo để né thuế, dẫn đến ngân hàng chấm điểm tín dụng thấp và từ chối cấp hạn mức.
- [!] Đề xuất hạn mức vay vượt quá nhiều so với quy mô doanh thu thực tế và vòng quay vốn lưu động.
- [!] Thiếu Nghị quyết của HĐTV/HĐQT/Đại hội đồng cổ đông đúng quy định Điều lệ khi thế chấp tài sản có giá trị lớn.

### Checklist đầu ra bắt buộc
- [ ] Bảng tính Nhu cầu vốn lưu động và Đề xuất hạn mức tín dụng chi tiết.
- [ ] Bản Phương án sử dụng vốn vay và Dự báo dòng tiền trả nợ 12 tháng.
- [ ] Bản giải trình chi tiết các khoản mục trọng yếu trên BCTC (Công nợ, Tồn kho, Doanh thu).
- [ ] Checklist toàn bộ hồ sơ pháp lý, tài chính và hồ sơ tài sản bảo đảm theo chuẩn ngân hàng.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/fin-bank-working-capital-loan-pack.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\fin-bank-working-capital-loan-pack` (Windows) hoặc `~/.gemini/config/plugins/fin-bank-working-capital-loan-pack` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/fin-bank-working-capital-loan-pack/` vào `.agents/skills/fin-bank-working-capital-loan-pack` hoặc `.claude/skills/fin-bank-working-capital-loan-pack`.

### Cấu trúc tệp trong Repository
```text
fin-bank-working-capital-loan-pack/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/fin-bank-working-capital-loan-pack/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
