#!/data/data/com.termux/files/usr/bin/bash
set -e
cd "$(dirname "$0")"
command -v git >/dev/null || pkg install -y git
command -v gh >/dev/null || pkg install -y gh
gh auth status >/dev/null 2>&1 || gh auth login
gh auth refresh -s workflow >/dev/null 2>&1 || true
U=$(gh api user -q .login)
git config user.name >/dev/null || git config user.name "$U"
git config user.email >/dev/null || git config user.email "$U@users.noreply.github.com"
[ -d .git ] || git init -q -b main
git add -A && git commit -qm "امتحانات توفاس" || true
gh repo create tofas-exams --public --source=. --remote=origin --push
gh api "repos/$U/tofas-exams/pages" -X POST -f build_type=workflow >/dev/null 2>&1 || true
sleep 3; gh workflow run pages.yml >/dev/null 2>&1 || true
echo "تم! تابع البناء: gh run watch"
echo "الموقع: https://$U.github.io/tofas-exams/"
echo "الـ APK هيظهر في: https://github.com/$U/tofas-exams/releases"
