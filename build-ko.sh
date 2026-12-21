#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p dist/typ-ko
find dist/typ-ko -name '*.typ' -delete

for f in src-ko/*.md; do
  base=$(basename "$f" .md)
  prefix=${base%%-*}
  pandoc -f markdown -t typst --shift-heading-level-by=1 "$f" \
    -o "dist/typ-ko/${prefix}.typ"
done

typst compile --font-path fonts book-ko.typ 'dist/AI가 세상을 다스려야 우리는 더 잘 산다.pdf'
echo "Built: AI가 세상을 다스려야 우리는 더 잘 산다.pdf"
