#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p dist .tmp/epub-covers

cover() {
  local pdf="$1" out="$2"
  pdftoppm -f 1 -l 1 -singlefile -png -r 150 "$pdf" "$out"
}

cover "dist/AI统治世界，我们才能过得更好.pdf" ".tmp/epub-covers/zh"
cover "dist/Only When AI Rules the World Can We Live Better (English Edition).pdf" ".tmp/epub-covers/en"
cover "dist/Ce n’est que lorsque l’IA gouvernera le monde que nous vivrons mieux.pdf" ".tmp/epub-covers/fr"
cover "dist/لا نحيا حياة أفضل إلا حين يحكم الذكاء الاصطناعي العالم.pdf" ".tmp/epub-covers/ar"
cover "dist/Только когда миром правит ИИ, мы сможем жить лучше.pdf" ".tmp/epub-covers/ru"
cover "dist/Solo cuando la IA gobierne el mundo viviremos mejor.pdf" ".tmp/epub-covers/es"
cover "dist/Erst wenn die KI die Welt regiert, leben wir besser.pdf" ".tmp/epub-covers/de"
cover "dist/AIが世界を統治してこそ、私たちはよく生きられる.pdf" ".tmp/epub-covers/ja"
cover "dist/AI가 세상을 다스려야 우리는 더 잘 산다.pdf" ".tmp/epub-covers/ko"
cover "dist/Só quando a IA governar o mundo viveremos melhor.pdf" ".tmp/epub-covers/pt"
cover "dist/Solo quando l’IA governerà il mondo vivremo meglio.pdf" ".tmp/epub-covers/it"

pandoc --from=markdown --to=epub3 --toc --toc-depth=2 --split-level=1 \
  --epub-title-page=false \
  --metadata title="AI统治世界，我们才能过得更好" \
  --metadata author="卡尔·马克思" --metadata lang="zh-CN" \
  --metadata rights="MIT License" \
  --css epub/zh.css --epub-cover-image=".tmp/epub-covers/zh.png" \
  src/*.md -o "dist/AI统治世界，我们才能过得更好.epub"

pandoc --from=markdown --to=epub3 --toc --toc-depth=2 --split-level=1 \
  --epub-title-page=false \
  --metadata title="Only When AI Rules the World Can We Live Better" \
  --metadata author="Karl Marx" --metadata lang="en" \
  --metadata rights="MIT License" \
  --css epub/en.css --epub-cover-image=".tmp/epub-covers/en.png" \
  src-en/*.md -o "dist/Only When AI Rules the World Can We Live Better.epub"

pandoc --from=markdown --to=epub3 --toc --toc-depth=2 --split-level=1 \
  --epub-title-page=false \
  --metadata title="Ce n’est que lorsque l’IA gouvernera le monde que nous vivrons mieux" \
  --metadata author="Karl Marx" --metadata lang="fr" \
  --metadata rights="MIT License" \
  --css epub/fr.css --epub-cover-image=".tmp/epub-covers/fr.png" \
  --epub-embed-font="fonts/EBGaramond.ttf" \
  --epub-embed-font="fonts/EBGaramond-Italic.ttf" \
  src-fr/*.md -o "dist/Ce n’est que lorsque l’IA gouvernera le monde que nous vivrons mieux.epub"

pandoc --from=markdown --to=epub3 --toc --toc-depth=2 --split-level=1 \
  --epub-title-page=false \
  --metadata title="لا نحيا حياةً أفضل إلا حين يحكم الذكاء الاصطناعي العالم" \
  --metadata author="كارل ماركس" --metadata lang="ar" --metadata dir="rtl" \
  --metadata rights="MIT License" \
  --css epub/ar.css --epub-cover-image=".tmp/epub-covers/ar.png" \
  --epub-embed-font="fonts/Amiri-Regular.ttf" \
  --epub-embed-font="fonts/Amiri-Bold.ttf" \
  src-ar/*.md -o "dist/لا نحيا حياة أفضل إلا حين يحكم الذكاء الاصطناعي العالم.epub"

pandoc --from=markdown --to=epub3 --toc --toc-depth=2 --split-level=1 \
  --epub-title-page=false \
  --metadata title="Только когда миром правит ИИ, мы сможем жить лучше" \
  --metadata author="Карл Маркс" --metadata lang="ru" \
  --metadata rights="MIT License" \
  --css epub/ru.css --epub-cover-image=".tmp/epub-covers/ru.png" \
  --epub-embed-font="fonts/PT_Serif-Web-Regular.ttf" \
  --epub-embed-font="fonts/PT_Serif-Web-Bold.ttf" \
  --epub-embed-font="fonts/PT_Serif-Web-Italic.ttf" \
  --epub-embed-font="fonts/PT_Serif-Web-BoldItalic.ttf" \
  src-ru/*.md -o "dist/Только когда миром правит ИИ, мы сможем жить лучше.epub"

pandoc --from=markdown --to=epub3 --toc --toc-depth=2 --split-level=1 \
  --epub-title-page=false \
  --metadata title="Solo cuando la IA gobierne el mundo viviremos mejor" \
  --metadata author="Karl Marx" --metadata lang="es" \
  --metadata rights="MIT License" \
  --css epub/es.css --epub-cover-image=".tmp/epub-covers/es.png" \
  --epub-embed-font="fonts/EBGaramond.ttf" \
  --epub-embed-font="fonts/EBGaramond-Italic.ttf" \
  src-es/*.md -o "dist/Solo cuando la IA gobierne el mundo viviremos mejor.epub"

pandoc --from=markdown --to=epub3 --toc --toc-depth=2 --split-level=1 \
  --epub-title-page=false \
  --metadata title="Erst wenn die KI die Welt regiert, leben wir besser" \
  --metadata author="Karl Marx" --metadata lang="de" \
  --metadata rights="MIT License" \
  --css epub/de.css --epub-cover-image=".tmp/epub-covers/de.png" \
  --epub-embed-font="fonts/EBGaramond.ttf" \
  --epub-embed-font="fonts/EBGaramond-Italic.ttf" \
  src-de/*.md -o "dist/Erst wenn die KI die Welt regiert, leben wir besser.epub"

pandoc --from=markdown --to=epub3 --toc --toc-depth=2 --split-level=1 \
  --epub-title-page=false \
  --metadata title="AIが世界を統治してこそ、私たちはよく生きられる" \
  --metadata author="カール・マルクス" --metadata lang="ja" \
  --metadata rights="MIT License" \
  --css epub/ja.css --epub-cover-image=".tmp/epub-covers/ja.png" \
  src-ja/*.md -o "dist/AIが世界を統治してこそ、私たちはよく生きられる.epub"

pandoc --from=markdown --to=epub3 --toc --toc-depth=2 --split-level=1 \
  --epub-title-page=false \
  --metadata title="AI가 세상을 다스려야 우리는 더 잘 산다" \
  --metadata author="Karl Marx" --metadata lang="ko" \
  --metadata rights="MIT License" \
  --css epub/ko.css --epub-cover-image=".tmp/epub-covers/ko.png" \
  --epub-embed-font="fonts/NanumMyeongjo-Regular.ttf" \
  --epub-embed-font="fonts/NanumMyeongjo-Bold.ttf" \
  src-ko/*.md -o "dist/AI가 세상을 다스려야 우리는 더 잘 산다.epub"

pandoc --from=markdown --to=epub3 --toc --toc-depth=2 --split-level=1 \
  --epub-title-page=false \
  --metadata title="Solo quando l’IA governerà il mondo vivremo meglio" \
  --metadata author="Karl Marx" --metadata lang="it" \
  --metadata rights="MIT License" \
  --css epub/it.css --epub-cover-image=".tmp/epub-covers/it.png" \
  --epub-embed-font="fonts/EBGaramond.ttf" \
  --epub-embed-font="fonts/EBGaramond-Italic.ttf" \
  src-it/*.md -o "dist/Solo quando l’IA governerà il mondo vivremo meglio.epub"

pandoc --from=markdown --to=epub3 --toc --toc-depth=2 --split-level=1 \
  --epub-title-page=false \
  --metadata title="Só quando a IA governar o mundo viveremos melhor" \
  --metadata author="Karl Marx" --metadata lang="pt-BR" \
  --metadata rights="MIT License" \
  --css epub/pt.css --epub-cover-image=".tmp/epub-covers/pt.png" \
  --epub-embed-font="fonts/EBGaramond.ttf" \
  --epub-embed-font="fonts/EBGaramond-Italic.ttf" \
  src-pt/*.md -o "dist/Só quando a IA governar o mundo viveremos melhor.epub"

echo "Built EPUBs in dist/"
