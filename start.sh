#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

PACKS_DIR="${STUDIO_PACKS_DIR:-$PWD/studio-packs}"
if [[ ! -f "$PACKS_DIR/studio-boot.pack.gz" || ! -f "$PACKS_DIR/DataModelPatch.rbxm" ]]; then
  echo "==> Studio packs missing in $PACKS_DIR; fetching Roblox Studio content from setup.rbxcdn.com…"
  python3 scripts/build-web-bundle.py --fetch --out-dir "$PACKS_DIR"
fi

export STUDIO_PACKS_DIR="$PACKS_DIR"
export HOSTS="${HOSTS:-127.0.0.1}"
export PORT="${PORT:-8088}"
exec node scripts/serve-web.mjs
