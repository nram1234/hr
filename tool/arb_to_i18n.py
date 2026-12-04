#!/usr/bin/env python3
"""Port the Dashboard ARB copy to i18next JSON for web/ (keys unchanged; {x} → {{x}}).

Writes web/src/locales/dashboard.{ar,en}.json (generated — don't edit; re-run after ARB changes).
Web-only keys live in web/src/locales/{ar,en}.json and override these.
"""
import json
import pathlib
import re

root = pathlib.Path(__file__).resolve().parent.parent
for lang in ("ar", "en"):
    arb = json.loads((root / f"Dashboard/lib/l10n/app_{lang}.arb").read_text(encoding="utf-8"))
    out = {}
    for k, v in arb.items():
        if k.startswith("@"):
            continue
        assert not re.search(r"\{\w+,\s*(plural|select)", v), f"ICU plural/select not supported: {k}"
        out[k] = re.sub(r"\{(\w+)\}", r"{{\1}}", v)
    p = root / f"web/src/locales/dashboard.{lang}.json"
    p.write_text(json.dumps(out, ensure_ascii=False, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print(f"{p.relative_to(root)}: {len(out)} keys")
