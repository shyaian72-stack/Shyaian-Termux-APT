#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
OWNER_REPO="shyaian72-stack/Shyaian-Termux-APT"
BRANCH="main"
BASE_URL="https://raw.githubusercontent.com/${OWNER_REPO}/${BRANCH}"
PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"
[ -d "$PREFIX/bin" ] || { echo "Run this inside Termux." >&2; exit 1; }
command -v curl >/dev/null 2>&1 || pkg install -y curl
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
echo "Downloading Shyaian CMatrix-style animation..."
curl -fL --retry 2 "${BASE_URL}/bin/Shyaian" -o "$tmp"
install -m 755 "$tmp" "$PREFIX/bin/Shyaian"
echo "Installed! Run: Shyaian"
