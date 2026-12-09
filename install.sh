#!/data/data/com.termux/files/usr/bin/bash
set -e
pkg install -y python curl
mkdir -p "$PREFIX/bin"
curl -fsSL https://raw.githubusercontent.com/shyaian72-stack/Shyaian-Termux-APT/main/bin/Shyaian -o "$PREFIX/bin/Shyaian"
chmod +x "$PREFIX/bin/Shyaian"
echo 'Installed! Run: Shyaian'
