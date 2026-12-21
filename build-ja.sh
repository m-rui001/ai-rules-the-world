#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p dist/typ-ja
find dist/typ-ja -name '*.typ' -delete

for f in src-ja/*.md; do
  base=$(basename "$f" .md)
  prefix=${base%%-*}
  pandoc -f markdown -t typst --shift-heading-level-by=1 "$f" \
    -o "dist/typ-ja/${prefix}.typ"
done

typst compile --font-path fonts book-ja.typ 'dist/AIが世界を統治してこそ、私たちはよく生きられる.pdf'
echo "Built: AIが世界を統治してこそ、私たちはよく生きられる.pdf"
