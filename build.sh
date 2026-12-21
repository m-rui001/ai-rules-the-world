#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p dist/typ
find dist/typ -name '*.typ' -delete

for f in src/*.md; do
  base=$(basename "$f" .md)
  prefix=${base%%-*}
  perl -Mutf8 -CSD -pe 's/^## [一二三四五六七八九十]+、/## /' "$f" \
    | pandoc -f markdown -t typst --shift-heading-level-by=1 \
    -o "dist/typ/${prefix}.typ"
done

typst compile book.typ "dist/AI统治世界，我们才能过得更好.pdf"
echo "Built: dist/AI统治世界，我们才能过得更好.pdf"
