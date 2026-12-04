#!/usr/bin/env bash
# Gate for web/: typecheck, lint, tests, token-only check, build (+ bundle size). Usage: tool/web_check.sh [--e2e]
set -euo pipefail
cd "$(dirname "$0")/../web"
PM=npm; command -v pnpm >/dev/null 2>&1 && [ -f pnpm-lock.yaml ] && PM=pnpm
run() { echo "▶ $*"; "$@"; }
run $PM run typecheck
run $PM run lint
run $PM run test
echo "▶ token-only check (no hex colours in src/components, src/features, src/app)"
if grep -rnE '#[0-9a-fA-F]{3,8}\b' src/components src/features src/app 2>/dev/null | grep -vE '^\S+:\s*[0-9]+:\s*(//|\*)'; then
  echo "✗ hard-coded hex colour — use tokens (src/styles/tokens.css via Tailwind theme)"; exit 1
fi
run $PM run build
echo "▶ bundle size"
find dist/assets -type f \( -name '*.js' -o -name '*.css' \) -exec sh -c 'printf "%8s gz  %s\n" "$(gzip -c "$1" | wc -c | tr -d " ")" "$(basename "$1")"' _ {} \;
if [ "${1:-}" = "--e2e" ]; then
  # live auth e2e uses the seed password (never committed); skipped when absent
  if [ -z "${E2E_PASSWORD:-}" ] && [ -f ../hrapp/supabase/.env ]; then
    E2E_PASSWORD="$(grep -E '^SEED_PASSWORD=' ../hrapp/supabase/.env | head -1 | cut -d= -f2-)"; export E2E_PASSWORD
  fi
  run $PM run e2e
fi
echo "✓ web gate green"
