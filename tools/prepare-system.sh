#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

mkdir -p gsi
cd gsi

BASE="system-td-arm32_binder64-ab-vanilla.img"
OUTPUT="vina-os-0.1.0-alpha-channel.img"
URL="https://github.com/TrebleDroid/treble_experimentations/releases/download/ci-20230905"

curl -fL --retry 3 -C - \
"$URL/$BASE.xz" -o "$BASE.xz"

xz -t "$BASE.xz"
xz -dc "$BASE.xz" > "$BASE"

img2simg "$BASE" "$OUTPUT"

sha256sum "$OUTPUT"

echo "Vina OS system image prepared successfully."
