#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p dist/typ-de
find dist/typ-de -name '*.typ' -delete

for f in src-de/*.md; do
  base=$(basename "$f" .md)
  prefix=${base%%-*}
  pandoc -f markdown -t typst --shift-heading-level-by=1 "$f" \
    -o "dist/typ-de/${prefix}.typ"
done

typst compile --font-path fonts book-de.typ 'dist/Erst wenn die KI die Welt regiert, leben wir besser.pdf'
echo "Built: Erst wenn die KI die Welt regiert, leben wir besser.pdf"
