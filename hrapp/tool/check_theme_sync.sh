#!/usr/bin/env bash
# Fails (exit 1) if the mobile theme drifted from the design tokens:
#   1. hrapp/design/tokens.json must be byte-identical to web/design/tokens.json
#      (and to Dashboard/, while that reference project still exists);
#   2. every colour in tokens.json (light + dark) must appear in the matching
#      HrColors.light / HrColors.dark block of lib/core/theme/hr_colors.dart.
# Run from anywhere: hrapp/tool/check_theme_sync.sh
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
root="$here/.."
status=0

diff "$here/design/tokens.json" "$root/web/design/tokens.json" >/dev/null ||
  { echo "tokens.json differs from web/design/tokens.json" >&2; status=1; }
if [ -d "$root/Dashboard/lib/core/theme" ]; then
  diff -r "$here/lib/core/theme" "$root/Dashboard/lib/core/theme" >/dev/null ||
    { echo "lib/core/theme differs from Dashboard" >&2; status=1; }
fi

python3 - "$here/design/tokens.json" "$here/lib/core/theme/hr_colors.dart" <<'PY' || status=1
import json, re, sys
tokens = json.load(open(sys.argv[1], encoding="utf-8"))["color"]
src = open(sys.argv[2], encoding="utf-8").read().upper()
light, sep, dark = src.partition("STATIC CONST DARK")
if not sep:
    sys.exit("hr_colors.dart: no `static const dark` block")
bad = 0
for mode, block in (("light", light), ("dark", dark)):
    for name, value in tokens[mode].items():
        if isinstance(value, str) and re.fullmatch(r"#[0-9A-Fa-f]{6}", value):
            if "0XFF" + value[1:].upper() not in block:
                print(f"{mode} {name} {value} missing from HrColors.{mode}", file=sys.stderr)
                bad = 1
sys.exit(bad)
PY

if [ $status -eq 0 ]; then
  echo "theme in sync with design tokens"
else
  echo "theme OUT OF SYNC — update design/tokens.json and lib/core/theme together (and web/design)" >&2
fi
exit $status
