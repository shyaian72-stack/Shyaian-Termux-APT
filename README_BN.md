# Shyaian Termux Tool (APT package starter)

এটি একটি নিরাপদ demo terminal animation। `Shyaian` চালালে animation চলবে; `Ctrl+C` দিলে বন্ধ হবে।

## গুরুত্বপূর্ণ: `pkg install Shyaian` কীভাবে কাজ করবে

Termux-এর official repository-তে তোমার নিজস্ব package আগে থেকে থাকবে না। তাই প্রথমে এই project-টি নিজের GitHub repository-তে upload করে GitHub Pages/Actions চালু করতে হবে, তারপর প্রতিটি ব্যবহারকারীর Termux-এ একবার তোমার APT source যোগ করতে হবে। এর পর তারা চালাতে পারবে:

```bash
pkg update
pkg install shyaian
Shyaian
```

APT package-এর নাম convention অনুযায়ী lowercase `shyaian`; চালানোর command `Shyaian` বড় হাতের রাখা হয়েছে।

## নিজের GitHub repository তৈরি

1. GitHub-এ নতুন repository বানাও, যেমন `Shyaian-Termux-APT`।
2. ZIP extract করে এর ভেতরের ফাইলগুলো repository-র root-এ upload করো।
3. GitHub → Settings → Actions → General-এ workflow permissions-এ `Read and write permissions` অনুমোদন করো।
4. `Actions` tab-এ গিয়ে `Build and publish APT repo` workflow চালাও। Workflow `gh-pages` branch-এ package repository প্রকাশ করবে।
5. GitHub repository → Settings → Pages-এ source হিসেবে `Deploy from a branch`, branch `gh-pages`, folder `/(root)` বেছে নাও (যদি workflow শেষে Pages স্বয়ংক্রিয়ভাবে সক্রিয় না হয়)।
6. তোমার GitHub username ও repository নাম দিয়ে নিচের URL বদলে নাও: `https://USERNAME.github.io/REPO/`

## ব্যবহারকারীর Termux-এ প্রথমবার setup

তোমার প্রকাশিত Pages URL ব্যবহার করে এই কমান্ড চালাতে হবে (USERNAME এবং REPO বদলাবে):

```bash
echo "deb [trusted=yes] https://USERNAME.github.io/REPO stable main" > $PREFIX/etc/apt/sources.list.d/shyaian.list
pkg update
pkg install shyaian
Shyaian
```

`[trusted=yes]` এখানে setup সহজ রাখার জন্য ব্যবহার করা হয়েছে; এটি repository signature যাচাই এড়িয়ে যায়। পাবলিক ব্যবহারের জন্য signed APT repository যোগ করা বেশি নিরাপদ। অচেনা repository-তে এটি ব্যবহার কোরো না। নিজের repository-র URL যাচাই করে তবেই ব্যবহার করবে।

## Local build

Termux বা Debian-ভিত্তিক Linux-এ `dpkg-deb` লাগবে:

```bash
bash build-deb.sh
```

ফলাফল `dist/shyaian_1.0.0_all.deb`। সরাসরি local install-এর জন্য:

```bash
apt install ./dist/shyaian_1.0.0_all.deb
```

## কী করে

- শুধু terminal-এ decorative animation দেখায়।
- `Ctrl+C` বা exit signal এলে পরিষ্কারভাবে বন্ধ হয়।
- নেটওয়ার্কে কোনো অনুরোধ করে না, কোনো account/token/password নেয় না।
