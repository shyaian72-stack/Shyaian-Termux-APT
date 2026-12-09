# Shyaian GitHub Installer (no cd after setup)

এই ZIP-এর ফাইলগুলো GitHub repository-র root-এ upload করতে হবে:
- `install.sh`
- `bin/Shyaian`

## GitHub setup
1. `https://github.com/shyaian72-stack/Shyaian-Termux-APT` খুলে `Add file → Upload files` চাপো।
2. ZIP extract করে `install.sh` এবং `bin` folder upload করো; `.github/workflows` দরকার নেই।
3. Commit to `main` করো।
4. Raw installer URL খোলো: `https://raw.githubusercontent.com/shyaian72-stack/Shyaian-Termux-APT/main/install.sh`

## Termux install command
Upload করার পর Termux-এ চালাও:

```bash
pkg install -y curl
bash -c "$(curl -fsSL https://raw.githubusercontent.com/shyaian72-stack/Shyaian-Termux-APT/main/install.sh)"
```

তারপর যেকোনো ফোল্ডার থেকে:
```bash
Shyaian
```
বন্ধ করতে Ctrl+C চাপো।

## Important
এটি GitHub থেকে installer script নিয়ে `Shyaian` command `$PREFIX/bin`-এ install করে। এতে `pkg install shyaian` কাজ করবে না; সেই কমান্ডের জন্য APT repository আলাদাভাবে দরকার।
