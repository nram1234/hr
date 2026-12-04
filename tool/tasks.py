#!/usr/bin/env python3
"""Update TASKS.md: set a task's marker and recompute the summary table from the markers.

Usage:
  python3 tool/tasks.py done A-12        # [x]
  python3 tool/tasks.py start A-13       # [~]
  python3 tool/tasks.py block A-25 "reason"  # [!] + reason appended
  python3 tool/tasks.py todo A-13        # [ ]
  python3 tool/tasks.py summary          # only recompute the table
"""
import re
import sys
from pathlib import Path

PATH = Path(__file__).resolve().parent.parent / "TASKS.md"
MARK = {"done": "x", "start": "~", "block": "!", "todo": " "}
# summary rows: (step label, scope label, task-id prefix regex)
ROWS = [
    ("0", "Planning, git", r"S-"),
    ("1", "Backend (A)", r"A-(?!3[6-9]\b)"),
    ("2", "Mobile MVP (M)", r"M-"),
    ("3", "Dashboard MVP (D)", r"D-"),
    ("4", "Integration (I)", r"I-"),
    ("5a", "Phase 2 (P2)", r"P2-"),
    ("5b", "Phase 3 (P3)", r"P3-"),
    ("6", "React web (A-36…39 + W)", r"(?:A-3[6-9]\b|W-)"),
]


def set_marker(text: str, task: str, mark: str, reason: str | None) -> str:
    pat = re.compile(rf"^- \[.\] {re.escape(task)} ·(.*)$", re.M)
    m = pat.search(text)
    if not m:
        sys.exit(f"task {task} not found")
    rest = m.group(1)
    if reason:
        rest = f"{rest} · blocked: {reason}"
    return text[: m.start()] + f"- [{mark}] {task} ·{rest}" + text[m.end():]


def summary(text: str) -> str:
    lines = ["| Step | Scope | Total | Done | In progress | Blocked | Remaining |", "|---|---|---|---|---|---|---|"]
    tot = [0, 0, 0, 0, 0]
    for step, scope, prefix in ROWS:
        marks = re.findall(rf"^- \[(.)\] {prefix}", text, re.M)
        c = [len(marks), marks.count("x"), marks.count("~"), marks.count("!")]
        c.append(c[0] - c[1] - c[2] - c[3])
        tot = [a + b for a, b in zip(tot, c)]
        lines.append(f"| {step} | {scope} | " + " | ".join(map(str, c)) + " |")
    lines.append("| **All** | | " + " | ".join(f"**{n}**" for n in tot) + " |")
    table = "\n".join(lines)
    return re.sub(r"\| Step \| Scope \|.*?\n\| \*\*All\*\*[^\n]*", table, text, count=1, flags=re.S)


def main() -> None:
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    cmd = sys.argv[1]
    text = PATH.read_text()
    if cmd in MARK:
        text = set_marker(text, sys.argv[2], MARK[cmd], sys.argv[3] if cmd == "block" and len(sys.argv) > 3 else None)
    elif cmd != "summary":
        sys.exit(__doc__)
    PATH.write_text(summary(text))
    print(re.search(r"\| \*\*All\*\*[^\n]*", PATH.read_text()).group(0))


if __name__ == "__main__":
    main()
