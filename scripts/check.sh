#!/usr/bin/env bash
# Repository checks. CI runs this same script. Run it locally with: bash scripts/check.sh
set -euo pipefail
fail=0

# 1. No mod jars, archives or modpack files: link to downloads instead.
bundled=$(git ls-files | grep -Ei '\.(jar|zip|mrpack)$' || true)
if [ -n "$bundled" ]; then
  echo "Error: these files must not be committed (link to the download instead):"
  echo "$bundled"
  fail=1
fi

# 2. No personal game data (worlds, logs, server lists, instance settings).
personal=$(git ls-files | grep -Ei '(^|/)(saves|world|logs|crash-reports|screenshots|journeymap)/|(^|/)(servers\.dat|options\.txt|command_history\.txt|instance\.cfg|usercache\.json)$' || true)
if [ -n "$personal" ]; then
  echo "Error: these files hold personal game data and must not be committed:"
  echo "$personal"
  fail=1
fi

# 3. No em dashes in text files.
emdash=$(printf '\xe2\x80\x94')
dashes=$(git grep -nIF -e "$emdash" -- . || true)
if [ -n "$dashes" ]; then
  echo "Error: em dashes found (use a comma, colon or new sentence instead):"
  echo "$dashes"
  fail=1
fi

# 4. Every mod list row has an exact version.
for list in mods/*.md; do
  missing=$(awk -F'|' '/^\| / && !/^\| (Mod|---)/ { v=$3; gsub(/ /,"",v); if (v=="") print FILENAME": "$2 }' "$list")
  if [ -n "$missing" ]; then
    echo "Error: mod list rows without an exact version:"
    echo "$missing"
    fail=1
  fi
done

if [ "$fail" -eq 0 ]; then
  echo "All checks passed."
fi
exit "$fail"
