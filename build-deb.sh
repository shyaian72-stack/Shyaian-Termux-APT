#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
command -v dpkg-deb >/dev/null 2>&1 || {
  echo "dpkg-deb পাওয়া যায়নি। Termux-এ: pkg install dpkg" >&2
  exit 1
}
WORK="$ROOT/.build"
rm -rf "$WORK"
mkdir -p "$WORK/DEBIAN" "$WORK/data/data/com.termux/files/usr/bin" "$ROOT/dist"
cp "$ROOT/src/Shyaian" "$WORK/data/data/com.termux/files/usr/bin/Shyaian"
chmod 755 "$WORK/data/data/com.termux/files/usr/bin/Shyaian"
cat > "$WORK/DEBIAN/control" <<'CONTROL'
Package: shyaian
Version: 1.0.0
Section: misc
Priority: optional
Architecture: all
Maintainer: Shyaian <maintainer@example.invalid>
Description: Shyaian terminal animation demo for Termux
 A small offline terminal animation that exits cleanly on Ctrl+C.
CONTROL
dpkg-deb --root-owner-group --build "$WORK" "$ROOT/dist/shyaian_1.0.0_all.deb"
echo "Created: $ROOT/dist/shyaian_1.0.0_all.deb"
