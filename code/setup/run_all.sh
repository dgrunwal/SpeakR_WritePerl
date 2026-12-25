#!/usr/bin/env bash
# run_all.sh - Runs every chapter script in order and reports pass/fail.
cd "$(dirname "$0")/.."
pass=0; fail=0
for f in ch*/*.pl; do
  if perl "$f" > /dev/null 2>&1; then pass=$((pass+1)); echo "ok    $f"
  else fail=$((fail+1)); echo "FAIL  $f"; fi
done
echo "$pass passed, $fail failed"
