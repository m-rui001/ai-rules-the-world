#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p dist/typ-pt
find dist/typ-pt -name '*.typ' -delete

for f in src-pt/*.md; do
  base=$(basename "$f" .md)
  prefix=${base%%-*}
  pandoc -f markdown -t typst --shift-heading-level-by=1 "$f" \
    -o "dist/typ-pt/${prefix}.typ"
done

typst compile --font-path fonts book-pt.typ 'dist/Só quando a IA governar o mundo viveremos melhor.pdf'
echo "Built: Só quando a IA governar o mundo viveremos melhor.pdf"
