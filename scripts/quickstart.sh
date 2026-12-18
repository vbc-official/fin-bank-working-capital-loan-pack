#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="234"
SKILL_SLUG="fin-bank-working-capital-loan-pack"
REPO_URL="https://github.com/vbc-official/fin-bank-working-capital-loan-pack.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Hồ sơ pháp lý doanh nghiệp" "Giấy chứng nhận ĐKKD, Điều lệ công ty, Biên bản họp HĐQT/HĐTV về việc vay vốn và thế chấp, CCCD người đại diện."
  printf '  - %s: %s\n' "Báo cáo tài chính 2-3 năm gần nhất" "BCTC đã kiểm toán hoặc nộp thuế kèm Tờ khai thuế GTGT, Bảng cân đối phát sinh và Thuyết minh công nợ/tồn kho."
  printf '  - %s: %s\n' "Hồ sơ chứng minh đầu ra - đầu vào" "Hợp đồng kinh tế đầu vào/đầu ra, đơn đặt hàng (PO), sao kê tài khoản ngân hàng 6-12 tháng gần nhất."
  printf '  - %s: %s\n' "Tài sản bảo đảm (nếu có)" "Giấy chứng nhận quyền sử dụng đất, máy móc thiết bị, hàng tồn kho hoặc quyền đòi nợ dự kiến thế chấp."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng tính Nhu cầu vốn lưu động và Đề xuất hạn mức tín dụng chi tiết."
  printf '%s\n' "2. [ ] Bản Phương án sử dụng vốn vay và Dự báo dòng tiền trả nợ 12 tháng."
  printf '%s\n' "3. [ ] Bản giải trình chi tiết các khoản mục trọng yếu trên BCTC (Công nợ, Tồn kho, Doanh thu)."
  printf '%s\n' "4. [ ] Checklist toàn bộ hồ sơ pháp lý, tài chính và hồ sơ tài sản bảo đảm theo chuẩn ngân hàng."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Kiểm tra sức khỏe tài chính và điều kiện vay theo Thông tư 39/2016"
  printf '   - %s\n' "Kiểm tra lịch sử tín dụng (CIC) của doanh nghiệp và người đại diện theo pháp luật để đảm bảo không có nợ xấu nhóm 2-5."
  printf '   - %s\n' "Tính các chỉ số ngân hàng soi kỹ: Hệ số thanh toán hiện hành (>1.1), Hệ số nợ/Vốn chủ sở hữu, Khả năng trả nợ DSCR (>1.2) và lãi ròng 2 năm gần nhất."
  printf '%s\n' "2. Tính toán nhu cầu vốn lưu động và đề xuất hạn mức tối ưu"
  printf '   - %s\n' "Lập bảng tính Nhu cầu vốn lưu động (Working Capital Requirement) dựa trên kế hoạch doanh thu năm tới, chu kỳ tồn kho, phải thu và phải trả."
  printf '   - %s\n' "Xác định tỷ lệ vốn tự có tham gia phương án (thường tối thiểu 15-30% tổng nhu cầu vốn) để chứng minh năng lực đối ứng."
  printf '%s\n' "3. Soạn Phương án sử dụng vốn và Kế hoạch dòng tiền trả nợ"
  printf '   - %s\n' "Trình bày rõ mục đích vay (thanh toán tiền hàng, mở L/C, bảo lãnh), chu kỳ luân chuyển hàng hóa và nguồn thu trả nợ trực tiếp."
  printf '   - %s\n' "Lập bảng dự báo dòng tiền 12 tháng chứng minh nguồn thu từ hợp đồng đầu ra đủ trả gốc và lãi đúng hạn."
  printf '%s\n' "4. Chuẩn bị bộ giải trình các điểm nhạy cảm trên BCTC"
  printf '   - %s\n' "Giải trình trước các khoản mục dễ bị thẩm định viên thắc mắc: tồn kho tăng cao, phải thu quá hạn, tạm ứng nhân viên lớn hoặc vay mượn cá nhân."
  printf '   - %s\n' "Bổ sung bảng kê chi tiết hợp đồng đầu ra, danh sách khách hàng lớn và đối tác cung cấp uy tín."
  printf '%s\n' "5. Hoàn thiện hồ sơ pháp lý, tài sản bảo đảm và làm việc với ngân hàng"
  printf '   - %s\n' "Rà soát tính khớp nối giữa Nghị quyết HĐQT/HĐTV với Điều lệ công ty về thẩm quyền vay và thế chấp tài sản."
  printf '   - %s\n' "Chuẩn bị kịch bản trả lời phỏng vấn thẩm định thực địa (Site Visit) tại văn phòng, nhà xưởng hoặc kho hàng."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Hạn mức tín dụng tối đa hợp lý = Nhu cầu VLĐ bình quân kỳ kế hoạch - Vốn lưu động ròng tự có - Vay ngắn hạn tại các TCTD khác."
  printf '  * %s\n' "Vòng quay vốn lưu động = Doanh thu thuần / Vốn lưu động bình quân."
  printf '  * %s\n' "DSCR (Debt Service Coverage Ratio) = (EBITDA - Thuế đã nộp) / (Gốc vay phải trả + Lãi vay trong kỳ), ngân hàng thường yêu cầu >= 1.2x - 1.5x."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
