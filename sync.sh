#!/usr/bin/env bash
# Rebuild example outputs from ../test-field/ and copy artifacts in.
# Run from antigen-examples/ root. Then `git add -A && git commit && git push`.

set -euo pipefail

DEPLOY_DIR="$(cd "$(dirname "$0")" && pwd)"
SRC="$(cd "$DEPLOY_DIR/../test-field" 2>/dev/null && pwd || true)"

if [ -z "${SRC:-}" ] || [ ! -d "$SRC" ]; then
  echo "ERROR: source dir not found at \$DEPLOY_DIR/../test-field" >&2
  echo "expected: $DEPLOY_DIR/../test-field" >&2
  exit 1
fi

REPO_NAME="$(basename "$DEPLOY_DIR")"
BASE_PATH="/${REPO_NAME}/01/out"

echo "→ Rebuilding /01 with NEXT_BASE_PATH=$BASE_PATH"
pushd "$SRC/01" >/dev/null
NEXT_BASE_PATH="$BASE_PATH" pnpm next build
popd >/dev/null

echo "→ Wiping old artifacts"
rm -rf "$DEPLOY_DIR/01/out" "$DEPLOY_DIR/01/screenshots" \
       "$DEPLOY_DIR/02" "$DEPLOY_DIR/03"
mkdir -p "$DEPLOY_DIR/01/out" "$DEPLOY_DIR/01/screenshots" \
         "$DEPLOY_DIR/02/screenshots" "$DEPLOY_DIR/03"

echo "→ Copying /01/out and /01/screenshots"
cp -R "$SRC/01/out/." "$DEPLOY_DIR/01/out/"
cp -R "$SRC/01/screenshots/." "$DEPLOY_DIR/01/screenshots/"

echo "→ Copying /02 (HTML + screenshots)"
cp "$SRC/02/index.html" "$SRC/02/checkout.html" "$DEPLOY_DIR/02/"
cp -R "$SRC/02/screenshots/." "$DEPLOY_DIR/02/screenshots/"

echo "→ Copying /03 (gallery)"
cp "$SRC/03/index.html" "$DEPLOY_DIR/03/"

echo
echo "✓ done. Commit + push to deploy:"
echo "  git add -A && git commit -m 'sync $(date +%Y-%m-%d)' && git push"
