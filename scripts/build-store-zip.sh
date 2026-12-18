#!/bin/zsh
# Builds peek-store.zip for the Chrome Web Store: the extension/ folder with the "key" field removed
# (the store rejects it and assigns its own extension ID).
set -e
cd "$(dirname "$0")/.."
OUT="$PWD/peek-store.zip"
TMP="$(mktemp -d)"
cp -R extension/. "$TMP/"
python3 - "$TMP/manifest.json" <<'PY'
import json, sys
p = sys.argv[1]
m = json.load(open(p))
m.pop("key", None)
json.dump(m, open(p, "w"), indent=2)
PY
rm -f "$OUT"
(cd "$TMP" && zip -qr "$OUT" . -x '.DS_Store')
rm -rf "$TMP"
echo "Built $OUT (no key field). Upload this to the Web Store."
