"""Check a finished LaTeX build with only the Python standard library.

Run after latexmk, before any cleanup. --example adds invariants specific
to the shipped full sample. Never dump source snippets from the TeX log.
"""

import argparse
from pathlib import Path
import re
import sys


PROBLEMS = {
    "missing glyph": r"Missing character:",
    "unresolved references": r"undefined references|Reference .+ undefined",
    "unresolved citations": r"undefined citations|Citation .+ undefined|Please \(re\)run Biber",
    "duplicate destination": r"destination with the same identifier|duplicate destination",
    "stale labels": r"Label\(s\) may have changed|Rerun to get cross-references right",
}


def check(path, example=False):
    with path.with_suffix(".pdf").open("rb") as file:
        if file.read(5) != b"%PDF-":
            yield "PDF header missing"
    log = path.with_suffix(".log").read_text(encoding="utf-8", errors="replace")
    for label, pattern in PROBLEMS.items():
        if re.search(pattern, log, flags=re.I):
            yield label
    if re.search(r"^! |^.*:\d+: (?:LaTeX|Package .+) Error:", log, flags=re.M):
        yield "TeX error in log"
    for match in re.finditer(r"Overfull \\[hv]box \((\d+(?:\.\d+)?)pt too (?:wide|high)\)", log):
        if float(match[1]) > 1:
            yield f"layout overflow of {match[1]}pt (log line {log.count(chr(10), 0, match.start()) + 1})"
    if example:
        aux = path.with_suffix(".aux").read_text(encoding="utf-8")
        physical = re.search(r"\\@abspage@last\{(\d+)\}", aux)
        numbered = re.search(r"\\lastpage@lastpage\{(\d+)\}", aux)
        if not (physical and numbered and int(physical[1]) - int(numbered[1]) == 3):
            yield "expected a cover, abstract and contents before the numbered pages"
        if not re.search(r"\\contentsline\s*\{section\}.*\{1\}\{section\.1\}", aux):
            yield "first section should start on page 1"
        bbl = path.with_suffix(".bbl").read_text(encoding="utf-8")
        if r"\entry{" not in bbl:
            yield "Biber found no bibliography entries"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("document", nargs="?", type=Path, default=Path("main.tex"))
    parser.add_argument("--example", action="store_true", help="validate the bundled sample structure")
    args = parser.parse_args()
    try:
        issues = list(check(args.document, args.example))
    except (OSError, UnicodeError) as error:
        print(f"Cannot read build outputs. Run latexmk first. {error}", file=sys.stderr)
        return 2
    for issue in issues:
        print(f"Check: {issue}", file=sys.stderr)
    if not issues:
        print("Build checks passed.")
    return int(bool(issues))


if __name__ == "__main__":
    raise SystemExit(main())
