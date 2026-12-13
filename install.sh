#!/bin/sh
# quocchienn 2.1.0-vi — iOS 18 via Remote Pairing import
# curl -fsSL https://raw.githubusercontent.com/severlukacu-dotcom/Install-App-Without-Certificate/main/install.sh | sh

SHA256=da1975b3f5f38c7491715aef0231b50c8f353c7e44ece0416320b7eee1b9211a
VERSION=2.1.0-vi
BRANCH=main
FILE=ashell/bin/siboot.zip
BASE="https://raw.githubusercontent.com/severlukacu-dotcom/Install-App-Without-Certificate/${BRANCH}"
if [ -n "$SIBOOT_BASE" ]; then BASE="$SIBOOT_BASE"; fi

DOCS="$HOME/Documents"
WORK="$DOCS/.siboot/install"
ok=1
installed=0

if [ "$TERM_PROGRAM" != "a-Shell" ]; then echo "Chỉ chạy trong a-Shell."; ok=0; fi
if [ "$ok" = 1 ]; then
  rm -rf "$WORK"
  mkdir -p "$WORK" "$DOCS/bin" 2>/dev/null || { echo "Không ghi được $DOCS."; ok=0; }
fi
if [ "$ok" = 1 ]; then
  printf '%s\n' \
    'import hashlib, sys' \
    'path, want, done, base = sys.argv[1:5]' \
    'host = base.split("://")[-1].split("/")[0]' \
    'try:' \
    '    data = open(path, "rb").read()' \
    'except OSError:' \
    '    data = b""' \
    'if not data:' \
    '    print("Không tải được từ %s." % host); sys.exit(0)' \
    'got = hashlib.sha256(data).hexdigest()' \
    'if got != want:' \
    '    print("Sai mã từ %s." % host); print("  cần:", want); print("  có :", got); sys.exit(0)' \
    'for name in [m for m in list(sys.modules) if m == "siboot" or m.startswith("siboot.")]:' \
    '    del sys.modules[name]' \
    'sys.path.insert(0, path)' \
    'from siboot import update' \
    'version = update.place(path, want)' \
    'open(done, "w").write(version)' \
    'print("Đã cài quocchienn %s." % version)' \
    > "$WORK/check.py"
  URL="$BASE/$FILE"
  echo "Đang tải quocchienn $VERSION..."
  rm -f "$WORK/siboot.zip"
  curl -fsSL --connect-timeout 30 -o "$WORK/siboot.zip" "$URL"
  python3 "$WORK/check.py" "$WORK/siboot.zip" "$SHA256" "$WORK/done" "$BASE"
  if [ -f "$WORK/done" ]; then installed=1; echo "Lần sau: quocchienn"; else echo "Tải thất bại — hãy upload đúng ashell/bin/siboot.zip."; fi
  rm -rf "$WORK"
fi
if [ "$installed" = 1 ] && [ -z "$SIBOOT_NO_START" ]; then
  if [ -x "$DOCS/bin/quocchienn" ]; then python3 "$DOCS/bin/quocchienn"; else python3 "$DOCS/bin/siboot"; fi
fi
