#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p dist/typ-en
find dist/typ-en -name '*.typ' -delete

for f in src-en/*.md; do
  base=$(basename "$f" .md)
  prefix=${base%%-*}
  pandoc -f markdown -t typst --shift-heading-level-by=1 "$f" \
    -o "dist/typ-en/${prefix}.typ"
done

typst compile book-en.typ "dist/Only When AI Rules the World Can We Live Better (English Edition).pdf"
echo "Built: dist/Only When AI Rules the World Can We Live Better (English Edition).pdf"
