#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="194"
SKILL_SLUG="sls-angry-customer-deescalation"
REPO_URL="https://github.com/vbc-official/sls-angry-customer-deescalation.git"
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
  printf '  - %s: %s\n' "Bối cảnh sự cố & Kênh phát sinh" "Nội dung bức xúc của khách hàng, kênh liên hệ (Hotline, Comment công khai, Review 1 sao) và lịch sử đơn hàng."
  printf '  - %s: %s\n' "Khung thẩm quyền đền bù nhanh (Empowerment)" "Mức ngân sách/quà tặng/voucher tối đa CSKH được phép tự quyết ngay lập tức để xoa dịu khách mà không cần chờ sếp."
  printf '  - %s: %s\n' "Giới hạn ranh giới giao tiếp" "Quy định xử lý khi khách hàng có lời lẽ lăng mạ nặng nề hoặc đe dọa nhân viên."
  printf '  - %s: %s\n' "Đầu mối xử lý khủng hoảng" "Thông tin liên hệ Quản lý CSKH và Bộ phận Truyền thông/Pháp lý khi sự việc có dấu hiệu lan truyền."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Kịch bản hạ nhiệt 5 bước (H.E.A.R.D) kèm danh sách câu nên nói và câu cấm kỵ trên Hotline."
  printf '%s\n' "2. [ ] Quy trình phản ứng với bình luận tiêu cực/review 1 sao trên Facebook, TikTok, Google Maps."
  printf '%s\n' "3. [ ] Bảng hạn mức quyền tự quyết đền bù nhanh (Service Recovery Matrix) cho nhân viên CSKH."
  printf '%s\n' "4. [ ] Quy trình xử lý tình huống khách hàng xúc phạm nhân viên quá giới hạn."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Kiểm soát bản thân và Lắng nghe trọn vẹn (Hear)"
  printf '   - %s\n' "Giữ bình tĩnh, hạ tông giọng xuống trầm và chậm hơn khách hàng; tuyệt đối không ngắt lời khi khách đang trút giận."
  printf '   - %s\n' "Ghi chép lại các dữ kiện chính và cảm xúc của khách để chứng tỏ sự lắng nghe thực sự."
  printf '%s\n' "2. Đồng cảm và Xin lỗi chân thành không bào chữa (Empathize & Apologize)"
  printf '   - %s\n' "Công nhận cảm xúc bực bội của khách hàng trước khi giải thích đúng sai (ví dụ: 'Em rất hiểu sự bức xúc của anh/chị khi gặp trải nghiệm không mong muốn này')."
  printf '   - %s\n' "Đưa ra lời xin lỗi trực diện về trải nghiệm khách đang gặp phải, tránh dùng các từ đổ lỗi như 'nhưng', 'do hệ thống', 'tại bên vận chuyển'."
  printf '%s\n' "3. Xử lý bình luận công khai trên Mạng xã hội theo quy tắc 30 phút"
  printf '   - %s\n' "Trả lời bình luận công khai trong vòng <= 30-60 phút với thái độ cầu thị, nhận trách nhiệm tiếp nhận và mời khách vào Inbox/Hotline riêng để bảo mật thông tin đơn hàng."
  printf '   - %s\n' "Tuyệt đối KHÔNG xóa bình luận khiếu nại thật hoặc tranh cãi tay đôi dưới phần bình luận (chỉ ẩn/xóa nội dung spam, chứa từ ngữ thô tục vi phạm tiêu chuẩn cộng đồng)."
  printf '%s\n' "4. Đưa ra phương án khắc phục cụ thể và vượt kỳ vọng (Resolve)"
  printf '   - %s\n' "Nêu rõ giải pháp, thời hạn hoàn thành chính xác và sử dụng quyền hạn đền bù nhanh (hoàn tiền, đổi mới hỏa tốc, tặng voucher) nếu lỗi thuộc về doanh nghiệp."
  printf '   - %s\n' "Với trường hợp khách hiểu nhầm hoặc lỗi từ phía khách, giải thích nhẹ nhàng dựa trên bằng chứng và hỗ trợ tối đa trong phạm vi cho phép."
  printf '%s\n' "5. Theo dõi sau xử lý và giữ ranh giới bảo vệ nhân viên"
  printf '   - %s\n' "Gọi lại hoặc nhắn tin xác nhận khách đã hài lòng sau khi sự cố được giải quyết; nếu phù hợp, nhờ khách cập nhật lại đánh giá."
  printf '   - %s\n' "Áp dụng quy trình cảnh báo 2 lần và chuyển cấp cho Quản lý nếu khách hàng tiếp tục chửi bới, xúc phạm nhân phẩm nhân viên quá giới hạn."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Nguyên tắc 80/20 cảm xúc: Khi khách hàng đang giận dữ, 80% vấn đề là cảm xúc và chỉ 20% là logic; phải hạ nhiệt cảm xúc trước mới giải quyết được logic."
  printf '  * %s\n' "Tốc độ phản hồi mạng xã hội: <= 30 phút cho bình luận tiêu cực có nguy cơ lan truyền; chuyển vào Inbox riêng ngay sau câu chào công khai."
  printf '  * %s\n' "Quyền tự quyết CSKH (Service Recovery Empowerment): Trao quyền cho CSKH tự xử lý đền bù giá trị nhỏ (ví dụ: <= 200.000 - 500.000 VNĐ) ngay trong cuộc gọi để chốt sự hài lòng tức thì."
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
