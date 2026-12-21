#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p dist/typ-fr
find dist/typ-fr -name '*.typ' -delete

for f in src-fr/*.md; do
  base=$(basename "$f" .md)
  prefix=${base%%-*}
  pandoc -f markdown -t typst --shift-heading-level-by=1 "$f" \
    -o "dist/typ-fr/${prefix}.typ"
done

typst compile --font-path fonts book-fr.typ "dist/Ce n’est que lorsque l’IA gouvernera le monde que nous vivrons mieux.pdf"
echo "Built: dist/Ce n’est que lorsque l’IA gouvernera le monde que nous vivrons mieux.pdf"
