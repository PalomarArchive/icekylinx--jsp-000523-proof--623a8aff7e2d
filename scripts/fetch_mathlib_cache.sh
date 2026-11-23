#!/usr/bin/env bash
set -euo pipefail

# Request the Mathlib import closure used by this project.
modules=$(grep -Rh --include='*.lean' -E '^((public|meta) )*import Mathlib(\.|$)' \
  JSP523 JSP523.lean Challenge.lean Solution.lean verification | awk '{print $NF}' | sort -u)
mapfile -t imports <<< "$modules"
lake exe cache get "${imports[@]}"
