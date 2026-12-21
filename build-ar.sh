#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p dist/typ-ar
find dist/typ-ar -name '*.typ' -delete

for f in src-ar/*.md; do
  base=$(basename "$f" .md)
  prefix=${base%%-*}
  pandoc -f markdown -t typst --shift-heading-level-by=1 "$f" \
    -o "dist/typ-ar/${prefix}.typ"
done

typst compile --font-path fonts book-ar.typ "dist/لا نحيا حياة أفضل إلا حين يحكم الذكاء الاصطناعي العالم.pdf"
echo "Built: dist/لا نحيا حياة أفضل إلا حين يحكم الذكاء الاصطناعي العالم.pdf"
