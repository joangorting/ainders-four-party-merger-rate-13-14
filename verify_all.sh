#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

echo "=== 1. Verifying SHA-256 checksums ==="
if command -v shasum >/dev/null 2>&1; then
  shasum -a 256 -c SHA256SUMS.txt
else
  sha256sum -c SHA256SUMS.txt
fi

echo "=== 2. Comment-stripped forbidden-token scan across all 13 Lean files ==="
python3 -E - << "PY"
import re, sys
from pathlib import Path
pat = re.compile(r"\b(sorry|admit|axiom|implemented_by|extern|native_decide|unsafe)\b")
def strip_lean_comments(src: str) -> str:
    out, i, n, depth = [], 0, len(src), 0
    while i < n:
        if depth == 0 and src[i:i+2] == "--":
            while i < n and src[i] != "\n": i += 1
        elif src[i:i+2] == "/-":
            depth += 1; i += 2
        elif depth > 0 and src[i:i+2] == "-/":
            depth -= 1; i += 2
        else:
            out.append(src[i] if depth == 0 else ("\n" if src[i] == "\n" else ""))
            i += 1
    return "".join(out)
files = sorted(Path(".").glob("*.lean"))
if len(files) != 13:
    sys.exit(f"expected 13 .lean files, found {len(files)}")
bad = []
for p in files:
    for ln, line in enumerate(strip_lean_comments(p.read_text()).splitlines(), 1):
        m = pat.search(line)
        if m: bad.append(f"{p.name}:{ln}: {m.group(0)}")
if bad:
    print("\n".join(bad), file=sys.stderr); sys.exit(1)
print(f"OK: Zero forbidden tokens across {len(files)} Lean files.")
PY

echo "=== 3. Running exact tensor checks and numerical sweeps (PYTHONOPTIMIZE=1 safe) ==="
python3 -O -E -B verify_crown_jewel_1.py

echo "=== 4. Checking 97 recorded Lean 4.34.1 axiom reports against source names ==="
python3 -E - << "PY"
import re, sys
from pathlib import Path
allowed = {"propext", "Classical.choice", "Quot.sound"}
txt = Path("lean_v110_unconditional.stdout").read_text()
matches = re.findall(r"^'([^'\n]+)' depends on axioms: \[([^\]]*)\]$", txt, flags=re.M)
names = {name for name, _ in matches}
expected = [name for p in Path(".").glob("*.lean")
            for name in re.findall(r"^#print axioms (\S+)$", p.read_text(), flags=re.M)]
if len(matches) != 97 or len(names) != 97 or len(expected) != 97 or names != set(expected):
    sys.exit("Expected 97 distinct axiom reports matching the Lean sources")
if not {"SharpTarget.unconditional_result", "OAI.Hierarchy.HasSpectralFlat.plane"} <= names:
    sys.exit("Missing unconditional theorem or upstream plane theorem")
for name, body in matches:
    axs = {x.strip() for x in body.split(",") if x.strip()}
    if not axs.issubset(allowed):
        sys.exit(f"Disallowed axioms for {name}: {axs - allowed}")
print("  lean_v110_unconditional.stdout: 97/97 names match, only standard axioms, 0 sorryAx")
PY

echo "=== 5. Re-verifying checksums after replay ==="
if command -v shasum >/dev/null 2>&1; then
  shasum -a 256 -c SHA256SUMS.txt
else
  sha256sum -c SHA256SUMS.txt
fi

echo "=== ALL CHECKS PASSED ==="
