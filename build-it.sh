#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p dist/typ-it
find dist/typ-it -name '*.typ' -delete

for f in src-it/*.md; do
  base=$(basename "$f" .md)
  prefix=${base%%-*}
  pandoc -f markdown -t typst --shift-heading-level-by=1 "$f" \
    -o "dist/typ-it/${prefix}.typ"
done

typst compile --font-path fonts book-it.typ 'dist/Solo quando l’IA governerà il mondo vivremo meglio.pdf'
echo "Built: Solo quando l’IA governerà il mondo vivremo meglio.pdf"
