#!/usr/bin/env python3
"""Python runner and input validator for fin-bank-working-capital-loan-pack."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "234",
  "slug": "fin-bank-working-capital-loan-pack",
  "title": "Lập bộ hồ sơ vay vốn lưu động và hạn mức tín dụng ngân hàng",
  "description": "Chuẩn bị trọn bộ hồ sơ xin cấp hạn mức tín dụng (Credit Line) hoặc vay vốn lưu động ngắn hạn tại ngân hàng thương mại Việt Nam, bao gồm phương án sử dụng vốn, giải trình dòng tiền trả nợ và tối ưu chỉ số tài chính thẩm định.",
  "category": "Tài chính Doanh nghiệp, Dòng tiền & Gọi vốn",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Hồ sơ pháp lý doanh nghiệp",
      "detail": "Giấy chứng nhận ĐKKD, Điều lệ công ty, Biên bản họp HĐQT/HĐTV về việc vay vốn và thế chấp, CCCD người đại diện."
    },
    {
      "field": "Báo cáo tài chính 2-3 năm gần nhất",
      "detail": "BCTC đã kiểm toán hoặc nộp thuế kèm Tờ khai thuế GTGT, Bảng cân đối phát sinh và Thuyết minh công nợ/tồn kho."
    },
    {
      "field": "Hồ sơ chứng minh đầu ra - đầu vào",
      "detail": "Hợp đồng kinh tế đầu vào/đầu ra, đơn đặt hàng (PO), sao kê tài khoản ngân hàng 6-12 tháng gần nhất."
    },
    {
      "field": "Tài sản bảo đảm (nếu có)",
      "detail": "Giấy chứng nhận quyền sử dụng đất, máy móc thiết bị, hàng tồn kho hoặc quyền đòi nợ dự kiến thế chấp."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm tra sức khỏe tài chính và điều kiện vay theo Thông tư 39/2016",
      "actions": [
        "Kiểm tra lịch sử tín dụng (CIC) của doanh nghiệp và người đại diện theo pháp luật để đảm bảo không có nợ xấu nhóm 2-5.",
        "Tính các chỉ số ngân hàng soi kỹ: Hệ số thanh toán hiện hành (>1.1), Hệ số nợ/Vốn chủ sở hữu, Khả năng trả nợ DSCR (>1.2) và lãi ròng 2 năm gần nhất."
      ]
    },
    {
      "stepTitle": "Tính toán nhu cầu vốn lưu động và đề xuất hạn mức tối ưu",
      "actions": [
        "Lập bảng tính Nhu cầu vốn lưu động (Working Capital Requirement) dựa trên kế hoạch doanh thu năm tới, chu kỳ tồn kho, phải thu và phải trả.",
        "Xác định tỷ lệ vốn tự có tham gia phương án (thường tối thiểu 15-30% tổng nhu cầu vốn) để chứng minh năng lực đối ứng."
      ]
    },
    {
      "stepTitle": "Soạn Phương án sử dụng vốn và Kế hoạch dòng tiền trả nợ",
      "actions": [
        "Trình bày rõ mục đích vay (thanh toán tiền hàng, mở L/C, bảo lãnh), chu kỳ luân chuyển hàng hóa và nguồn thu trả nợ trực tiếp.",
        "Lập bảng dự báo dòng tiền 12 tháng chứng minh nguồn thu từ hợp đồng đầu ra đủ trả gốc và lãi đúng hạn."
      ]
    },
    {
      "stepTitle": "Chuẩn bị bộ giải trình các điểm nhạy cảm trên BCTC",
      "actions": [
        "Giải trình trước các khoản mục dễ bị thẩm định viên thắc mắc: tồn kho tăng cao, phải thu quá hạn, tạm ứng nhân viên lớn hoặc vay mượn cá nhân.",
        "Bổ sung bảng kê chi tiết hợp đồng đầu ra, danh sách khách hàng lớn và đối tác cung cấp uy tín."
      ]
    },
    {
      "stepTitle": "Hoàn thiện hồ sơ pháp lý, tài sản bảo đảm và làm việc với ngân hàng",
      "actions": [
        "Rà soát tính khớp nối giữa Nghị quyết HĐQT/HĐTV với Điều lệ công ty về thẩm quyền vay và thế chấp tài sản.",
        "Chuẩn bị kịch bản trả lời phỏng vấn thẩm định thực địa (Site Visit) tại văn phòng, nhà xưởng hoặc kho hàng."
      ]
    }
  ],
  "rules": [
    "Hạn mức tín dụng tối đa hợp lý = Nhu cầu VLĐ bình quân kỳ kế hoạch - Vốn lưu động ròng tự có - Vay ngắn hạn tại các TCTD khác.",
    "Vòng quay vốn lưu động = Doanh thu thuần / Vốn lưu động bình quân.",
    "DSCR (Debt Service Coverage Ratio) = (EBITDA - Thuế đã nộp) / (Gốc vay phải trả + Lãi vay trong kỳ), ngân hàng thường yêu cầu >= 1.2x - 1.5x."
  ],
  "pitfalls": [
    "Nộp BCTC thuế có lãi quá mỏng hoặc lỗ giả tạo để né thuế, dẫn đến ngân hàng chấm điểm tín dụng thấp và từ chối cấp hạn mức.",
    "Đề xuất hạn mức vay vượt quá nhiều so với quy mô doanh thu thực tế và vòng quay vốn lưu động.",
    "Thiếu Nghị quyết của HĐTV/HĐQT/Đại hội đồng cổ đông đúng quy định Điều lệ khi thế chấp tài sản có giá trị lớn."
  ],
  "checklist": [
    "Bảng tính Nhu cầu vốn lưu động và Đề xuất hạn mức tín dụng chi tiết.",
    "Bản Phương án sử dụng vốn vay và Dự báo dòng tiền trả nợ 12 tháng.",
    "Bản giải trình chi tiết các khoản mục trọng yếu trên BCTC (Công nợ, Tồn kho, Doanh thu).",
    "Checklist toàn bộ hồ sơ pháp lý, tài chính và hồ sơ tài sản bảo đảm theo chuẩn ngân hàng."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
