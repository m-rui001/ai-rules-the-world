#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p dist/typ-es
find dist/typ-es -name '*.typ' -delete

for f in src-es/*.md; do
  base=$(basename "$f" .md)
  prefix=${base%%-*}
  pandoc -f markdown -t typst --shift-heading-level-by=1 "$f" \
    -o "dist/typ-es/${prefix}.typ"
done

typst compile --font-path fonts book-es.typ 'dist/Solo cuando la IA gobierne el mundo viviremos mejor.pdf'
echo "Built: Solo cuando la IA gobierne el mundo viviremos mejor.pdf"
