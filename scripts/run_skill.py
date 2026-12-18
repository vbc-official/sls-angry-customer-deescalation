#!/usr/bin/env python3
"""Python runner and input validator for sls-angry-customer-deescalation."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
