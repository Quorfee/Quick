#!/bin/sh
set -eu
ROOT="."
STRICT=0
RELEASE=0
for arg in "$@"; do
  case "$arg" in
    --strict) STRICT=1 ;;
    --release) RELEASE=1 ;;
    *) ROOT="$arg" ;;
  esac
done
if [ "$RELEASE" -eq 0 ] && [ -f "$ROOT/bootstrap.manifest.yaml" ]; then
  if awk '/^release:/{f=1; next} /^[^[:space:]]/{f=0} f && /enabled:[[:space:]]*true/{found=1} END{exit !found}' "$ROOT/bootstrap.manifest.yaml"; then
    RELEASE=1
  fi
fi
ERRORS=0
for dir in 00-seed 01-identity 02-governance 03-product 04-execution 05-hydration; do
  [ -d "$ROOT/$dir" ] || { echo "ERROR: Missing $dir/"; ERRORS=$((ERRORS + 1)); }
done
[ -f "$ROOT/bootstrap.manifest.yaml" ] || { echo "ERROR: Missing bootstrap.manifest.yaml"; ERRORS=$((ERRORS + 1)); }
if [ "$RELEASE" -eq 1 ]; then
  UNRESOLVED=$(grep -rn "\[UNRESOLVED\]" "$ROOT" --include="*.md" --include="*.yaml" --exclude-dir=".git" || true)
else
  UNRESOLVED=$(grep -rn "\[UNRESOLVED\]" "$ROOT" --include="*.md" --include="*.yaml" --exclude-dir=".git" --exclude-dir="06-distribution" || true)
fi
COUNT=$(printf "%s\n" "$UNRESOLVED" | sed '/^$/d' | wc -l | tr -d ' ')
echo "INFO: Active [UNRESOLVED] count = $COUNT (release=$RELEASE, strict=$STRICT)"
if [ "$STRICT" -eq 1 ] && [ "$COUNT" -gt 0 ]; then
  echo "ERROR: Strict gate failed."
  exit 1
fi
[ "$ERRORS" -eq 0 ]
