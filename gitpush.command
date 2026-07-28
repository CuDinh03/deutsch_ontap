#!/bin/bash
# Push thư mục deutsch-a1-ontap lên GitHub (CuDinh03/deutsch_ontap, nhánh main)
cd "/Users/dinhcu/Documents/Deutsch/files/deutsch-a1-ontap" || { echo "Không tìm thấy thư mục."; read; exit 1; }

echo "=== Các file đã thay đổi ==="
git status --short
echo

if git diff --quiet && git diff --cached --quiet && [ -z "$(git ls-files --others --exclude-standard)" ]; then
  echo "Không có thay đổi nào. Không cần push."
  echo
  echo "=== Bấm Enter để đóng ==="
  read
  exit 0
fi

DEFAULT_MSG="update: A2 Sprechen Teil 2 - tab bai noi lien mach (ghep 2 Stichwoerter/khoi)"
echo "Nhập commit message rồi Enter."
echo "(Để trống rồi Enter = dùng mặc định: $DEFAULT_MSG)"
read -r -p "> " MSG
[ -z "$MSG" ] && MSG="$DEFAULT_MSG"

git add -A
git commit -m "$MSG" || { echo "Commit thất bại."; read; exit 1; }

echo
echo "=== Đang push lên origin/main ==="
if git push origin main; then
  echo
  echo "PUSH THÀNH CÔNG."
  echo "Web sẽ cập nhật sau ~1 phút (GitHub Actions build lại Pages)."
  echo "Xem tiến trình: https://github.com/CuDinh03/deutsch_ontap/actions"
else
  echo
  echo "PUSH THẤT BẠI. Thử: git pull --rebase origin main   rồi chạy lại file này."
fi

echo
echo "=== Bấm Enter để đóng ==="
read
