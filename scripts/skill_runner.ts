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
  "id": "194",
  "slug": "sls-angry-customer-deescalation",
  "title": "Kỹ năng hạ nhiệt và xử lý khách hàng bức xúc trên mạng xã hội/hotline",
  "description": "Trang bị quy trình và mẫu câu thực chiến giúp đội ngũ CSKH hạ nhiệt cảm xúc khách hàng đang tức giận trên Hotline hoặc bình luận tiêu cực trên mạng xã hội (Facebook, TikTok, Google Maps), chuyển hóa khủng hoảng thành cơ hội giữ chân khách hàng.",
  "category": "Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Bối cảnh sự cố & Kênh phát sinh",
      "detail": "Nội dung bức xúc của khách hàng, kênh liên hệ (Hotline, Comment công khai, Review 1 sao) và lịch sử đơn hàng."
    },
    {
      "field": "Khung thẩm quyền đền bù nhanh (Empowerment)",
      "detail": "Mức ngân sách/quà tặng/voucher tối đa CSKH được phép tự quyết ngay lập tức để xoa dịu khách mà không cần chờ sếp."
    },
    {
      "field": "Giới hạn ranh giới giao tiếp",
      "detail": "Quy định xử lý khi khách hàng có lời lẽ lăng mạ nặng nề hoặc đe dọa nhân viên."
    },
    {
      "field": "Đầu mối xử lý khủng hoảng",
      "detail": "Thông tin liên hệ Quản lý CSKH và Bộ phận Truyền thông/Pháp lý khi sự việc có dấu hiệu lan truyền."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm soát bản thân và Lắng nghe trọn vẹn (Hear)",
      "actions": [
        "Giữ bình tĩnh, hạ tông giọng xuống trầm và chậm hơn khách hàng; tuyệt đối không ngắt lời khi khách đang trút giận.",
        "Ghi chép lại các dữ kiện chính và cảm xúc của khách để chứng tỏ sự lắng nghe thực sự."
      ]
    },
    {
      "stepTitle": "Đồng cảm và Xin lỗi chân thành không bào chữa (Empathize & Apologize)",
      "actions": [
        "Công nhận cảm xúc bực bội của khách hàng trước khi giải thích đúng sai (ví dụ: 'Em rất hiểu sự bức xúc của anh/chị khi gặp trải nghiệm không mong muốn này').",
        "Đưa ra lời xin lỗi trực diện về trải nghiệm khách đang gặp phải, tránh dùng các từ đổ lỗi như 'nhưng', 'do hệ thống', 'tại bên vận chuyển'."
      ]
    },
    {
      "stepTitle": "Xử lý bình luận công khai trên Mạng xã hội theo quy tắc 30 phút",
      "actions": [
        "Trả lời bình luận công khai trong vòng <= 30-60 phút với thái độ cầu thị, nhận trách nhiệm tiếp nhận và mời khách vào Inbox/Hotline riêng để bảo mật thông tin đơn hàng.",
        "Tuyệt đối KHÔNG xóa bình luận khiếu nại thật hoặc tranh cãi tay đôi dưới phần bình luận (chỉ ẩn/xóa nội dung spam, chứa từ ngữ thô tục vi phạm tiêu chuẩn cộng đồng)."
      ]
    },
    {
      "stepTitle": "Đưa ra phương án khắc phục cụ thể và vượt kỳ vọng (Resolve)",
      "actions": [
        "Nêu rõ giải pháp, thời hạn hoàn thành chính xác và sử dụng quyền hạn đền bù nhanh (hoàn tiền, đổi mới hỏa tốc, tặng voucher) nếu lỗi thuộc về doanh nghiệp.",
        "Với trường hợp khách hiểu nhầm hoặc lỗi từ phía khách, giải thích nhẹ nhàng dựa trên bằng chứng và hỗ trợ tối đa trong phạm vi cho phép."
      ]
    },
    {
      "stepTitle": "Theo dõi sau xử lý và giữ ranh giới bảo vệ nhân viên",
      "actions": [
        "Gọi lại hoặc nhắn tin xác nhận khách đã hài lòng sau khi sự cố được giải quyết; nếu phù hợp, nhờ khách cập nhật lại đánh giá.",
        "Áp dụng quy trình cảnh báo 2 lần và chuyển cấp cho Quản lý nếu khách hàng tiếp tục chửi bới, xúc phạm nhân phẩm nhân viên quá giới hạn."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc 80/20 cảm xúc: Khi khách hàng đang giận dữ, 80% vấn đề là cảm xúc và chỉ 20% là logic; phải hạ nhiệt cảm xúc trước mới giải quyết được logic.",
    "Tốc độ phản hồi mạng xã hội: <= 30 phút cho bình luận tiêu cực có nguy cơ lan truyền; chuyển vào Inbox riêng ngay sau câu chào công khai.",
    "Quyền tự quyết CSKH (Service Recovery Empowerment): Trao quyền cho CSKH tự xử lý đền bù giá trị nhỏ (ví dụ: <= 200.000 - 500.000 VNĐ) ngay trong cuộc gọi để chốt sự hài lòng tức thì."
  ],
  "pitfalls": [
    "Xóa bình luận khiếu nại thật trên Facebook/TikTok khiến khách hàng tức giận chụp màn hình đăng lên các hội nhóm lớn gây khủng hoảng truyền thông.",
    "Cãi lý 'Anh/chị không đọc kỹ hướng dẫn trước khi dùng' ngay khi khách hàng đang nóng giận.",
    "Hứa suông 'Bên em sẽ kiểm tra lại rồi báo sau' mà không có mốc thời gian cụ thể, khiến khách hàng càng thêm mất niềm tin."
  ],
  "checklist": [
    "Kịch bản hạ nhiệt 5 bước (H.E.A.R.D) kèm danh sách câu nên nói và câu cấm kỵ trên Hotline.",
    "Quy trình phản ứng với bình luận tiêu cực/review 1 sao trên Facebook, TikTok, Google Maps.",
    "Bảng hạn mức quyền tự quyết đền bù nhanh (Service Recovery Matrix) cho nhân viên CSKH.",
    "Quy trình xử lý tình huống khách hàng xúc phạm nhân viên quá giới hạn."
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
