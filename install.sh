#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

OWNER_REPO="shyaian72-stack/Shyaian-Termux-APT"
BRANCH="main"
BASE_URL="https://raw.githubusercontent.com/${OWNER_REPO}/${BRANCH}"
PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"

if [ ! -d "$PREFIX/bin" ]; then
  echo "Error: Termux environment not detected. Run this inside Termux." >&2
  exit 1
fi
if ! command -v curl >/dev/null 2>&1; then
  echo "Installing curl..."
  pkg install -y curl
fi

tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
echo "Downloading Shyaian..."
if ! curl -fL --retry 2 "${BASE_URL}/bin/Shyaian" -o "$tmp"; then
  echo "Download failed. Check that bin/Shyaian is uploaded to ${OWNER_REPO} on branch ${BRANCH}." >&2
  exit 1
fi
install -m 755 "$tmp" "$PREFIX/bin/Shyaian"
echo
echo "Shyaian installed!"
echo "Run: Shyaian"
echo "Stop with Ctrl+C."
