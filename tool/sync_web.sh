#!/usr/bin/env bash
# Mirror web/ (monorepo, source of truth) into the standalone repo ~/work/hr-web and push it (Vercel deploys from there).
# Usage: tool/sync_web.sh "<commit message>"
set -euo pipefail
msg=${1:?commit message}
src="$(cd "$(dirname "$0")/../web" && pwd)"
dst="${HR_WEB_DIR:-$HOME/work/hr-web}"
[ -d "$dst/.git" ] || { echo "standalone repo not found at $dst"; exit 1; }
rsync -a --delete \
  --exclude .git --exclude node_modules --exclude dist --exclude coverage --exclude .vite \
  --exclude test-results --exclude playwright-report --exclude .vercel \
  --include '.env.example' --exclude '.env' --exclude '.env.*' --exclude .live.mjs --exclude .shot.mjs --exclude .gitignore --exclude .DS_Store \
  "$src/" "$dst/"
cd "$dst"
git add -A
if git diff --cached --quiet; then echo "hr-web: nothing to sync"; exit 0; fi
git -c user.name="$(git -C "$src" config user.name)" -c user.email="$(git -C "$src" config user.email)" commit -q -m "$msg"
git push -q origin main
git log --oneline -1
