#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="074"
SKILL_SLUG="hr-trade-union-grassroots-dialogue"
REPO_URL="https://github.com/vbc-official/hr-trade-union-grassroots-dialogue.git"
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
  printf '  - %s: %s\n' "Tình trạng tổ chức công đoàn" "Doanh nghiệp đã có Công đoàn cơ sở (CĐCS) hay chưa có CĐCS."
  printf '  - %s: %s\n' "Quỹ tiền lương đóng BHXH hàng tháng" "Tổng quỹ lương làm căn cứ đóng BHXH bắt buộc của toàn bộ người lao động."
  printf '  - %s: %s\n' "Số lượng lao động hiện tại" "Tổng số NLĐ để xác định số lượng thành viên đại diện đối thoại."
  printf '  - %s: %s\n' "Nội dung cần đối thoại / tham vấn" "Tình hình sản xuất kinh doanh, thực hiện HĐLĐ, điều kiện làm việc, quy chế mới hoặc kiến nghị của NLĐ."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng tính và kế hoạch trích nộp Kinh phí công đoàn 2% hàng tháng."
  printf '%s\n' "2. [ ] Quy chế dân chủ ở cơ sở tại nơi làm việc chuẩn Nghị định 145/2020/NĐ-CP."
  printf '%s\n' "3. [ ] Bộ hồ sơ tổ chức Đối thoại định kỳ (Thông báo, Danh sách đại diện, Nội dung gửi trước 5 ngày, Biên bản đối thoại)."
  printf '%s\n' "4. [ ] Thông báo công khai kết quả đối thoại tại nơi làm việc trong 03 ngày làm việc."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Xác định nghĩa vụ trích nộp Kinh phí công đoàn 2% và Đoàn phí"
  printf '   - %s\n' "Kinh phí công đoàn (KPCĐ) = 2% quỹ tiền lương làm căn cứ đóng BHXH cho NLĐ: Doanh nghiệp BẮT BUỘC đóng dù đã thành lập CĐCS hay chưa."
  printf '   - %s\n' "Đoàn phí công đoàn (hiện hành theo hướng dẫn Tổng LĐLĐ): Chỉ thu đối với người là đoàn viên công đoàn (nếu chưa có CĐCS và chưa có đoàn viên thì không thu đoàn phí của NLĐ)."
  printf '%s\n' "2. Hạch toán và phân phối KPCĐ đúng tỷ lệ"
  printf '   - %s\n' "Nộp 2% KPCĐ cho Công đoàn cấp trên quản lý trực tiếp (thường cùng kỳ đóng BHXH hàng tháng)."
  printf '   - %s\n' "Nếu đã có CĐCS: Công đoàn cấp trên trích lại phần tỷ lệ quy định (theo Luật Công đoàn 2024 và hướng dẫn tài chính công đoàn) cho CĐCS chi hoạt động chăm lo đời sống NLĐ; doanh nghiệp được hạch toán khoản 2% KPCĐ vào chi phí hợp lệ khi tính thuế TNDN."
  printf '%s\n' "3. Chuẩn bị và bầu nhóm đại diện đối thoại tại nơi làm việc"
  printf '   - %s\n' "Mỗi bên (NSDLĐ và NLĐ) cử ít nhất 03 đại diện tham gia đối thoại (nếu chưa có CĐCS thì tổ chức cho NLĐ bầu nhóm đại diện đối thoại)."
  printf '   - %s\n' "Chuẩn bị nội dung đối thoại và gửi cho bên kia trước ít nhất 05 ngày làm việc."
  printf '%s\n' "4. Tổ chức cuộc họp Đối thoại định kỳ và lập Biên bản"
  printf '   - %s\n' "Tổ chức đối thoại định kỳ ít nhất 01 lần trong năm; đảm bảo có đủ thành phần đại diện hai bên theo khoản 3 Điều 39 NĐ 145/2020/NĐ-CP."
  printf '   - %s\n' "Lập Biên bản đối thoại có chữ ký của đại diện các bên và công bố công khai các nội dung đã thống nhất tại nơi làm việc trong vòng 03 ngày làm việc kể từ ngày kết thúc."
  printf '%s\n' "5. Theo dõi thực hiện cam kết và lưu trữ hồ sơ"
  printf '   - %s\n' "Theo dõi tiến độ giải quyết các kiến nghị của NLĐ nêu trong biên bản đối thoại."
  printf '   - %s\n' "Lưu trữ đầy đủ Biên bản đối thoại, Quy chế dân chủ ở cơ sở để xuất trình khi thanh tra lao động kiểm tra."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Kinh phí công đoàn phải đóng hàng tháng = 2% x Tổng quỹ tiền lương làm căn cứ đóng BHXH bắt buộc của NLĐ (là chi phí của doanh nghiệp, không trừ vào lương NLĐ)."
  printf '  * %s\n' "Tần suất đối thoại bắt buộc: Định kỳ ít nhất 01 lần/năm; Ngoài ra bắt buộc đối thoại theo vụ việc khi ban hành Nội quy lao động, Thang bảng lương, Quy chế đánh giá hoàn thành công việc, hoặc khi cắt giảm lao động theo Điều 42."
  printf '  * %s\n' "Công khai kết quả đối thoại: Trong thời hạn 03 ngày làm việc kể từ ngày kết thúc đối thoại."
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
