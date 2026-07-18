#!/bin/bash
# ══════════════════════════════════════════════════════════
#  Deploy "Sayap Angkasa" ke GitHub Pages (akun: rdwnilyas-coder)
#  Jalankan:  sh deploy-github.command
#  Hasil:     https://rdwnilyas-coder.github.io/burungterbang/
# ══════════════════════════════════════════════════════════
cd "$(dirname "$0")"
set -e
GH_USER="rdwnilyas-coder"
REPO="burungterbang"

echo "🕊️  Menyiapkan repo git…"
[ -d .git ] || git init -b main
git add index.html MAIN-LANGSUNG.html README.md jalankan-game.command deploy-github.command .nojekyll libs models
git commit -m "Sayap Angkasa — game 3D burung/naga dengan kontrol bodypose MediaPipe" || echo "   (tidak ada perubahan baru untuk di-commit)"

if command -v gh >/dev/null 2>&1; then
  echo "🚀 Memakai GitHub CLI (gh)…"
  gh repo create "$GH_USER/$REPO" --public --source=. --push || git push -u origin main
  echo "🌐 Mengaktifkan GitHub Pages…"
  gh api -X POST "repos/$GH_USER/$REPO/pages" \
     -f "source[branch]=main" -f "source[path]=/" 2>/dev/null \
     || echo "   (Pages sudah aktif atau aktifkan manual di Settings → Pages)"
else
  git remote get-url origin >/dev/null 2>&1 || git remote add origin "https://github.com/$GH_USER/$REPO.git"
  echo ""
  echo "➡️  Belum ada GitHub CLI. Lakukan 2 langkah:"
  echo "   1. Buat repo kosong bernama '$REPO' (Public) di: https://github.com/new"
  echo "   2. Tekan ENTER di sini untuk push…"
  read -r _
  git push -u origin main
  echo "➡️  Terakhir, aktifkan Pages di:"
  echo "   https://github.com/$GH_USER/$REPO/settings/pages"
  echo "   Source: 'Deploy from a branch' → Branch: main → / (root) → Save"
fi

echo ""
echo "✅ Selesai! Game akan online (±1-2 menit) di:"
echo "   🎮 https://$GH_USER.github.io/$REPO/"
