#!/usr/bin/env bash
# Gate before committing Dashboard work: analyzer must be clean and all tests green.
set -euo pipefail
cd "$(dirname "$0")/../Dashboard"
out=$(flutter analyze 2>&1 || true)
if ! grep -q "No issues found" <<<"$out"; then echo "$out" | grep "•" ; echo "ANALYZE FAILED" >&2; exit 1; fi
flutter test 2>&1 | tail -1 | tee /dev/stderr | grep -q "All tests passed" || { echo "TESTS FAILED" >&2; exit 1; }
../hrapp/tool/check_theme_sync.sh >/dev/null
echo "dashboard check OK"
