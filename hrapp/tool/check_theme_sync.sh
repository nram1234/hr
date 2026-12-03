#!/usr/bin/env bash
# Fails if this project's theme or design tokens differ from ../Dashboard (they must stay byte-identical).
# Run from anywhere: hrapp/tool/check_theme_sync.sh
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
other="$here/../Dashboard"
status=0
diff -r "$here/lib/core/theme" "$other/lib/core/theme" || status=1
diff "$here/design/tokens.json" "$other/design/tokens.json" || status=1
if [ $status -eq 0 ]; then
  echo "theme in sync with Dashboard"
else
  echo "theme OUT OF SYNC with Dashboard — copy the change to both projects" >&2
fi
exit $status
