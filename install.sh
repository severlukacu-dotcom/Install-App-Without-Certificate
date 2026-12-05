#!/bin/sh
# quocchienn - Cài App Không Chứng Chỉ
# curl -fsSL https://raw.githubusercontent.com/severlukacu-dotcom/Install-App-Without-Certificate/main/install.sh | sh

SHA256=4b296c5d944cf8d27fcb9f41b69cc8b2ea4f7bb97dd591320e4099d4d7fa3fc7
VERSION=2.1.0-vi
BRANCH=main
FILE=ashell/bin/siboot.zip
BASES="${SIBOOT_BASE:-https://raw.githubusercontent.com/severlukacu-dotcom/Install-App-Without-Certificate/$BRANCH https://cdn.jsdelivr.net/gh/severlukacu-dotcom/Install-App-Without-Certificate@$BRANCH https://fastly.jsdelivr.net/gh/severlukacu-dotcom/Install-App-Without-Certificate@$BRANCH https://gcore.jsdelivr.net/gh/severlukacu-dotcom/Install-App-Without-Certificate@$BRANCH}"

DOCS="$HOME/Documents"
WORK="$DOCS/.siboot/install"
ok=1
installed=0

if [ "$TERM_PROGRAM" != "a-Shell" ]; then
  echo "Chỉ chạy trong a-Shell / a-Shell mini."
  ok=0
fi

if [ "$ok" = 1 ]; then
  rm -rf "$WORK"
  if ! mkdir -p "$WORK" "$DOCS/bin" 2>/dev/null; then
    echo "Không ghi được $DOCS."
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
    '    print("Không tải được từ %s." % host)' \
    'elif hashlib.sha256(data).hexdigest() != want:' \
    '    print("Sai mã kiểm tra từ %s." % host)' \
    'else:' \
    '    for name in [m for m in sys.modules if m == "siboot" or m.startswith("siboot.")]:' \
    '        del sys.modules[name]' \
    '    sys.path.insert(0, path)' \
    '    from siboot import update' \
    '    version = update.place(path, want)' \
    '    with open(done, "w") as f:' \
    '        f.write(version)' \
    '    print("Đã cài %s." % version)' \
    > "$WORK/check.py"

  echo "Đang tải quocchienn $VERSION..."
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
    echo "Tải thất bại. Thử lại sau."
  fi
  rm -rf "$WORK"
fi

if [ "$installed" = 1 ] && [ -z "$SIBOOT_NO_START" ]; then
  python3 "$DOCS/bin/siboot"
fi
