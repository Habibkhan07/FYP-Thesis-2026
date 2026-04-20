#!/usr/bin/env bash
# Regenerate every .mmd in diagrams/ as a vector PDF in images/ch3/
# Usage: ./build-diagrams.sh          (build all)
#        ./build-diagrams.sh name     (build diagrams/name.mmd only)

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$ROOT/diagrams"
OUT_DIR="$ROOT/images/ch3"

if ! command -v mmdc >/dev/null 2>&1; then
    echo "ERROR: mmdc not found. Install it with:"
    echo "  npm install -g @mermaid-js/mermaid-cli"
    exit 1
fi

mkdir -p "$OUT_DIR"

# Pick which files to build
if [[ $# -gt 0 ]]; then
    targets=("$SRC_DIR/$1.mmd")
else
    shopt -s nullglob
    targets=("$SRC_DIR"/*.mmd)
    shopt -u nullglob
fi

if [[ ${#targets[@]} -eq 0 ]]; then
    echo "No .mmd files found in $SRC_DIR"
    exit 1
fi

built=0
failed=0
for src in "${targets[@]}"; do
    name="$(basename "$src" .mmd)"
    out="$OUT_DIR/$name.pdf"

    # If the target is a symlink (e.g. to the old raster PDF), remove it first
    # so mmdc writes a real file here instead of following the link.
    if [[ -L "$out" ]]; then
        rm "$out"
    fi

    printf "  -> %-30s " "$name"
    if mmdc -i "$src" -o "$out" -b transparent --pdfFit >/dev/null 2>&1; then
        echo "ok"
        built=$((built + 1))
    else
        echo "FAILED"
        failed=$((failed + 1))
    fi
done

echo
echo "Built $built diagram(s), $failed failed."
[[ $failed -eq 0 ]]
