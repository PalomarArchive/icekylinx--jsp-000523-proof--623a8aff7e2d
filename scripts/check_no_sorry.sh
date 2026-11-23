#!/usr/bin/env bash
set -euo pipefail
if grep -RIn --include='*.lean' \
    -e '\b\(sorry\|admit\|sorryAx\|native_decide\|ofReduceBool\)\b' \
    -e '^[[:space:]]*\(\(public\|private\|protected\)[[:space:]]\+\)*axiom\b' \
    JSP523 JSP523.lean Solution.lean verification; then
  echo 'Found a placeholder, explicit axiom, or native certificate in proof sources.' >&2
  exit 1
else
  test "$?" -eq 1
fi
echo 'No placeholders, explicit axioms, or native certificates found in proof sources.'
