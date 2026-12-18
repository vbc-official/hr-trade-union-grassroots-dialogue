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
  "id": "074",
  "slug": "hr-trade-union-grassroots-dialogue",
  "title": "Tổ chức đối thoại định kỳ và hạch toán kinh phí công đoàn 2%",
  "description": "Hướng dẫn doanh nghiệp thực hiện nghĩa vụ tổ chức Đối thoại định kỳ tại nơi làm việc, Hội nghị người lao động và tính toán, trích nộp, quyết toán Kinh phí công đoàn 2% đúng quy định pháp luật lao động và Luật Công đoàn 2024.",
  "category": "Nhân sự, Lao động, Lương & BHXH 2026",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Tình trạng tổ chức công đoàn",
      "detail": "Doanh nghiệp đã có Công đoàn cơ sở (CĐCS) hay chưa có CĐCS."
    },
    {
      "field": "Quỹ tiền lương đóng BHXH hàng tháng",
      "detail": "Tổng quỹ lương làm căn cứ đóng BHXH bắt buộc của toàn bộ người lao động."
    },
    {
      "field": "Số lượng lao động hiện tại",
      "detail": "Tổng số NLĐ để xác định số lượng thành viên đại diện đối thoại."
    },
    {
      "field": "Nội dung cần đối thoại / tham vấn",
      "detail": "Tình hình sản xuất kinh doanh, thực hiện HĐLĐ, điều kiện làm việc, quy chế mới hoặc kiến nghị của NLĐ."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Xác định nghĩa vụ trích nộp Kinh phí công đoàn 2% và Đoàn phí",
      "actions": [
        "Kinh phí công đoàn (KPCĐ) = 2% quỹ tiền lương làm căn cứ đóng BHXH cho NLĐ: Doanh nghiệp BẮT BUỘC đóng dù đã thành lập CĐCS hay chưa.",
        "Đoàn phí công đoàn (hiện hành theo hướng dẫn Tổng LĐLĐ): Chỉ thu đối với người là đoàn viên công đoàn (nếu chưa có CĐCS và chưa có đoàn viên thì không thu đoàn phí của NLĐ)."
      ]
    },
    {
      "stepTitle": "Hạch toán và phân phối KPCĐ đúng tỷ lệ",
      "actions": [
        "Nộp 2% KPCĐ cho Công đoàn cấp trên quản lý trực tiếp (thường cùng kỳ đóng BHXH hàng tháng).",
        "Nếu đã có CĐCS: Công đoàn cấp trên trích lại phần tỷ lệ quy định (theo Luật Công đoàn 2024 và hướng dẫn tài chính công đoàn) cho CĐCS chi hoạt động chăm lo đời sống NLĐ; doanh nghiệp được hạch toán khoản 2% KPCĐ vào chi phí hợp lệ khi tính thuế TNDN."
      ]
    },
    {
      "stepTitle": "Chuẩn bị và bầu nhóm đại diện đối thoại tại nơi làm việc",
      "actions": [
        "Mỗi bên (NSDLĐ và NLĐ) cử ít nhất 03 đại diện tham gia đối thoại (nếu chưa có CĐCS thì tổ chức cho NLĐ bầu nhóm đại diện đối thoại).",
        "Chuẩn bị nội dung đối thoại và gửi cho bên kia trước ít nhất 05 ngày làm việc."
      ]
    },
    {
      "stepTitle": "Tổ chức cuộc họp Đối thoại định kỳ và lập Biên bản",
      "actions": [
        "Tổ chức đối thoại định kỳ ít nhất 01 lần trong năm; đảm bảo có đủ thành phần đại diện hai bên theo khoản 3 Điều 39 NĐ 145/2020/NĐ-CP.",
        "Lập Biên bản đối thoại có chữ ký của đại diện các bên và công bố công khai các nội dung đã thống nhất tại nơi làm việc trong vòng 03 ngày làm việc kể từ ngày kết thúc."
      ]
    },
    {
      "stepTitle": "Theo dõi thực hiện cam kết và lưu trữ hồ sơ",
      "actions": [
        "Theo dõi tiến độ giải quyết các kiến nghị của NLĐ nêu trong biên bản đối thoại.",
        "Lưu trữ đầy đủ Biên bản đối thoại, Quy chế dân chủ ở cơ sở để xuất trình khi thanh tra lao động kiểm tra."
      ]
    }
  ],
  "rules": [
    "Kinh phí công đoàn phải đóng hàng tháng = 2% x Tổng quỹ tiền lương làm căn cứ đóng BHXH bắt buộc của NLĐ (là chi phí của doanh nghiệp, không trừ vào lương NLĐ).",
    "Tần suất đối thoại bắt buộc: Định kỳ ít nhất 01 lần/năm; Ngoài ra bắt buộc đối thoại theo vụ việc khi ban hành Nội quy lao động, Thang bảng lương, Quy chế đánh giá hoàn thành công việc, hoặc khi cắt giảm lao động theo Điều 42.",
    "Công khai kết quả đối thoại: Trong thời hạn 03 ngày làm việc kể từ ngày kết thúc đối thoại."
  ],
  "pitfalls": [
    "Hiểu nhầm rằng công ty chưa thành lập Công đoàn cơ sở thì không phải đóng Kinh phí công đoàn 2% (dẫn đến bị truy thu 2% nhiều năm liền).",
    "Khấu trừ 2% Kinh phí công đoàn từ tiền lương của người lao động (trái luật, chỉ được thu đoàn phí từ đoàn viên theo quy định).",
    "Bỏ qua thủ tục tổ chức Đối thoại định kỳ hàng năm và không có Quy chế dân chủ ở cơ sở, dễ bị xử phạt khi thanh tra Sở Lao động."
  ],
  "checklist": [
    "Bảng tính và kế hoạch trích nộp Kinh phí công đoàn 2% hàng tháng.",
    "Quy chế dân chủ ở cơ sở tại nơi làm việc chuẩn Nghị định 145/2020/NĐ-CP.",
    "Bộ hồ sơ tổ chức Đối thoại định kỳ (Thông báo, Danh sách đại diện, Nội dung gửi trước 5 ngày, Biên bản đối thoại).",
    "Thông báo công khai kết quả đối thoại tại nơi làm việc trong 03 ngày làm việc."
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
