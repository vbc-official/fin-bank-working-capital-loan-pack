import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
