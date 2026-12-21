#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p dist/typ-ru
find dist/typ-ru -name '*.typ' -delete

for f in src-ru/*.md; do
  base=$(basename "$f" .md)
  prefix=${base%%-*}
  pandoc -f markdown -t typst --shift-heading-level-by=1 "$f" \
    -o "dist/typ-ru/${prefix}.typ"
done

typst compile --font-path fonts book-ru.typ "dist/Только когда миром правит ИИ, мы сможем жить лучше.pdf"
echo "Built: dist/Только когда миром правит ИИ, мы сможем жить лучше.pdf"
