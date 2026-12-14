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

echo "=== 2. Running exact-arithmetic Python verification (PYTHONOPTIMIZE=1 safe) ==="
python3 -O -E -B verify_crown_jewel_1.py

echo "=== 3. Checking Lean 4.34.1 axiom receipts (67 declarations total) ==="
TOTAL=0
for f in lean_check.stdout lean_oai_bridge.stdout lean_operational.stdout; do
  if [[ ! -f "$f" ]]; then
    echo "ERROR: $f missing" >&2
    exit 1
  fi
  if grep -q "sorryAx" "$f"; then
    echo "ERROR: sorryAx detected in $f" >&2
    exit 1
  fi
  CNT="$(grep -c "depends on axioms:" "$f" || true)"
  TOTAL=$((TOTAL + CNT))
  echo "  $f: ${CNT} declarations checked (0 sorryAx)"
done
echo "  TOTAL Lean 4.34.1 declarations checked: ${TOTAL} (expected 67)"
if [[ "$TOTAL" -ne 67 ]]; then
  echo "ERROR: expected 67 Lean declarations, found $TOTAL" >&2
  exit 1
fi

echo "=== 4. Re-verifying checksums after replay ==="
if command -v shasum >/dev/null 2>&1; then
  shasum -a 256 -c SHA256SUMS.txt
else
  sha256sum -c SHA256SUMS.txt
fi

echo "=== ALL CHECKS PASSED ==="
