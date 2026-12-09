# Shyaian CMatrix-style Termux Tool

এটি তোমার ভিডিওর মতো কালো স্ক্রিনে সবুজ অক্ষর/সংখ্যা নিচে নামার animation দেখায়। সামনে কিছু উজ্জ্বল সাদা/সবুজ অক্ষরও থাকবে। এটি offline terminal animation; `Ctrl+C` দিলে বন্ধ হবে।

## GitHub-এ আপডেট
তোমার repository `shyaian72-stack/Shyaian-Termux-APT`-এ পুরোনো `bin/Shyaian` ফাইলটি এই ZIP-এর `bin/Shyaian` দিয়ে replace করে `main` branch-এ commit করো।

## নতুন ব্যবহারকারীর ইনস্টল
`install.sh`-ও repository root-এ upload করো। তারপর Termux-এ:

```bash
pkg install -y curl
bash -c "$(curl -fsSL https://raw.githubusercontent.com/shyaian72-stack/Shyaian-Termux-APT/main/install.sh)"
```

ইনস্টল হওয়ার পর যেকোনো directory থেকে:

```bash
Shyaian
```

বন্ধ করতে `Ctrl+C` চাপো।

Note: এই installer GitHub থেকে script download করে `$PREFIX/bin`-এ বসায়। এটি `pkg install shyaian` APT পদ্ধতি নয়।
