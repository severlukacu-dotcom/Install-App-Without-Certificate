#!/bin/sh
# Cài App Không Chứng Chỉ (bản Việt hóa của siboot)
# Dán vào a-Shell hoặc a-Shell mini rồi nhấn Return:
#   curl -fsSL https://raw.githubusercontent.com/severlukacu-dotcom/Install-App-Without-Certificate/main/install.sh | sh
#
# Bản này dựa trên siboot của FrizzleM, được Việt hóa độc lập.
# SHA256 và phiên bản bên dưới tương ứng với bản gốc đang dùng.

SHA256=6f696923727d3318984f2ee0fa9cc7e740f0f5f236e7f9ae34a75fd1739b7abe
VERSION=2.1.0
BRANCH=main
FILE=ashell/bin/siboot.zip

# Hiện tại vẫn tải từ repo gốc (FrizzleM). Khi đã Việt hóa xong phần Python
# sẽ chuyển sang host trên repo này.
BASES="${SIBOOT_BASE:-https://raw.githubusercontent.com/FrizzleM/siboot/$BRANCH https://cdn.jsdelivr.net/gh/FrizzleM/siboot@$BRANCH https://fastly.jsdelivr.net/gh/FrizzleM/siboot@$BRANCH https://gcore.jsdelivr.net/gh/FrizzleM/siboot@$BRANCH}"

DOCS="$HOME/Documents"
WORK="$DOCS/.siboot/install"
ok=1
installed=0

if [ "$TERM_PROGRAM" != "a-Shell" ]; then
  echo "Công cụ này chỉ chạy trong a-Shell hoặc a-Shell mini (miễn phí trên App Store)."
  echo "Hãy mở một trong hai ứng dụng đó rồi dán dòng lệnh sau:"
  echo "  curl -fsSL https://raw.githubusercontent.com/severlukacu-dotcom/Install-App-Without-Certificate/main/install.sh | sh"
  ok=0
fi

if [ "$ok" = 1 ]; then
  rm -rf "$WORK"
  if ! mkdir -p "$WORK" "$DOCS/bin" 2>/dev/null; then
    echo "Không thể ghi vào thư mục $DOCS."
    ok=0
  fi
fi

if [ "$ok" = 1 ]; then
  # check.py: kiểm tra SHA-256 rồi đặt bản build vào đúng chỗ
  printf '%s\n' \
    'import hashlib' \
    'import sys' \
    '' \
    'path, want, done, base = sys.argv[1:5]' \
    'host = base.split("://")[-1].split("/")[0]' \
    'try:' \
    '    with open(path, "rb") as f:' \
    '        data = f.read()' \
    'except OSError:' \
    '    data = b""' \
    'if not data:' \
    '    print("Không nhận được dữ liệu từ %s; đang thử nguồn tiếp theo." % host)' \
    'elif hashlib.sha256(data).hexdigest() != want:' \
    '    print("Bản tải từ %s không khớp với mã kiểm tra của script này." % host)' \
    'else:' \
    '    for name in [m for m in sys.modules if m == "siboot" or m.startswith("siboot.")]:' \
    '        del sys.modules[name]' \
    '    sys.path.insert(0, path)' \
    '    from siboot import update' \
    '    version = update.place(path, want)' \
    '    with open(done, "w") as f:' \
    '        f.write(version)' \
    '    print("Đã cài đặt siboot %s thành công." % version)' \
    > "$WORK/check.py"

  echo "Đang tải siboot $VERSION..."
  for base in $BASES; do
    if [ ! -f "$WORK/done" ]; then
      rm -f "$WORK/siboot.zip"
      curl -fsSL --connect-timeout 20 -o "$WORK/siboot.zip" "$base/$FILE"
      python3 "$WORK/check.py" "$WORK/siboot.zip" "$SHA256" "$WORK/done" "$base"
    fi
  done

  if [ -f "$WORK/done" ]; then
    installed=1
    echo "Lần sau chỉ cần gõ: siboot"
    echo ""
  else
    echo "Không thể tải được. Hãy kiểm tra kết nối mạng,"
    echo "đợi vài phút rồi dán lại dòng lệnh."
  fi
  rm -rf "$WORK"
fi

if [ "$installed" = 1 ] && [ -z "$SIBOOT_NO_START" ]; then
  python3 "$DOCS/bin/siboot"
fi
