#!/bin/sh
# Cài App Không Chứng Chỉ
# curl -fsSL https://raw.githubusercontent.com/severlukacu-dotcom/Install-App-Without-Certificate/main/install.sh | sh

SHA256=69ff2a891368d29523767a4acb84faa36375625de847f71d0107b615058f2551
VERSION=2.1.0-vi
BRANCH=main
FILE=ashell/bin/siboot.zip
BASES="${SIBOOT_BASE:-https://raw.githubusercontent.com/severlukacu-dotcom/Install-App-Without-Certificate/$BRANCH https://cdn.jsdelivr.net/gh/severlukacu-dotcom/Install-App-Without-Certificate@$BRANCH https://fastly.jsdelivr.net/gh/severlukacu-dotcom/Install-App-Without-Certificate@$BRANCH https://gcore.jsdelivr.net/gh/severlukacu-dotcom/Install-App-Without-Certificate@$BRANCH}"

DOCS="$HOME/Documents"
WORK="$DOCS/.siboot/install"
ok=1
installed=0

if [ "$TERM_PROGRAM" != "a-Shell" ]; then
  echo "Công cụ này chỉ chạy trong a-Shell hoặc a-Shell mini."
  echo "  curl -fsSL https://raw.githubusercontent.com/severlukacu-dotcom/Install-App-Without-Certificate/main/install.sh | sh"
  ok=0
fi

if [ "$ok" = 1 ]; then
  rm -rf "$WORK"
  if ! mkdir -p "$WORK" "$DOCS/bin" 2>/dev/null; then
    echo "Không thể ghi vào $DOCS."
    ok=0
  fi
fi

if [ "$ok" = 1 ]; then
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
    '    print("Không nhận được dữ liệu từ %s." % host)' \
    'elif hashlib.sha256(data).hexdigest() != want:' \
    '    print("Bản tải từ %s không khớp mã kiểm tra." % host)' \
    'else:' \
    '    for name in [m for m in sys.modules if m == "siboot" or m.startswith("siboot.")]:' \
    '        del sys.modules[name]' \
    '    sys.path.insert(0, path)' \
    '    from siboot import update' \
    '    version = update.place(path, want)' \
    '    with open(done, "w") as f:' \
    '        f.write(version)' \
    '    print("Đã cài đặt %s thành công." % version)' \
    > "$WORK/check.py"

  echo "Đang tải Cài App Không Chứng Chỉ $VERSION..."
  for base in $BASES; do
    if [ ! -f "$WORK/done" ]; then
      rm -f "$WORK/siboot.zip"
      curl -fsSL --connect-timeout 20 -o "$WORK/siboot.zip" "$base/$FILE"
      python3 "$WORK/check.py" "$WORK/siboot.zip" "$SHA256" "$WORK/done" "$base"
    fi
  done

  if [ -f "$WORK/done" ]; then
    installed=1
    echo "Lần sau gõ: siboot"
  else
    echo "Không tải được. Kiểm tra mạng rồi thử lại."
  fi
  rm -rf "$WORK"
fi

if [ "$installed" = 1 ] && [ -z "$SIBOOT_NO_START" ]; then
  python3 "$DOCS/bin/siboot"
fi
