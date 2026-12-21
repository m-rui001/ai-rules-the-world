#!/usr/bin/env python3
import json
import pathlib
import shlex
import sys

ROOT = pathlib.Path(__file__).resolve().parents[1]

CFG = {
    "es": dict(
        font='("EB Garamond", "Garamond", "Georgia", "Cambria")',
        size="11pt", leading="1.18em", spacing="0.86em", indent="1.35em",
        lang="es", region="es", hyph="true", footnote="8.2pt",
        cover_size="24pt", subtitle_style="italic", author_tracking="0.18em",
    ),
    "de": dict(
        font='("EB Garamond", "Garamond", "Georgia", "Cambria")',
        size="10.8pt", leading="1.17em", spacing="0.84em", indent="1.35em",
        lang="de", region="de", hyph="true", footnote="8.2pt",
        cover_size="23pt", subtitle_style="italic", author_tracking="0.18em",
    ),
    "pt": dict(
        font='("EB Garamond", "Garamond", "Georgia", "Cambria")',
        size="11pt", leading="1.18em", spacing="0.86em", indent="1.35em",
        lang="pt", region="br", hyph="true", footnote="8.2pt",
        cover_size="24pt", subtitle_style="italic", author_tracking="0.18em",
    ),
    "it": dict(
        font='("EB Garamond", "Garamond", "Georgia", "Cambria")',
        size="11pt", leading="1.18em", spacing="0.86em", indent="1.35em",
        lang="it", region="it", hyph="true", footnote="8.2pt",
        cover_size="23pt", subtitle_style="italic", author_tracking="0.18em",
    ),
    "ja": dict(
        font='("Noto Serif JP",)',
        size="10.6pt", leading="1.65em", spacing="0.65em", indent="1em",
        lang="ja", region="jp", hyph="false", footnote="8.6pt",
        cover_size="19pt", subtitle_style="normal", author_tracking="0.12em",
    ),
    "ko": dict(
        font='("NanumMyeongjo",)',
        size="10.6pt", leading="1.65em", spacing="0.65em", indent="1em",
        lang="ko", region="kr", hyph="false", footnote="8.6pt",
        cover_size="17.5pt", cover_width="97%", subtitle_style="normal", author_tracking="0.12em",
    ),
}


def j(value):
    return json.dumps(value, ensure_ascii=False)


def make(lang):
    src = ROOT / f"src-{lang}"
    meta = json.loads((src / "meta.json").read_text(encoding="utf-8"))
    c = CFG[lang]
    title = meta["title"]
    subtitle = meta.get("subtitle", "")
    author = meta["author"]
    if lang in {"es", "de", "pt", "it"}:
        author_display = author.upper()
    else:
        author_display = author
    parts = meta["parts"]
    if len(parts) != 5:
        raise ValueError(f"{lang}: expected 5 parts in meta.json, got {len(parts)}")
    pdf_name = title.replace("/", "–") + ".pdf"
    subtitle_rule = f'#set text(style: "{c["subtitle_style"]}")' if c["subtitle_style"] != "normal" else ""
    cover_width = c.get("cover_width", "90%")
    typ = f'''// {title} — {lang}
#let book_title = {j(title)}
#let book_subtitle = {j(subtitle)}
#let book_author = {j(author_display)}
#let running_title = {j(meta["running_title"])}
#let toc_title = {j(meta["toc_title"])}

#set document(title: book_title, author: {j(author)})

#let paper = rgb("#FBF8F0")
#let ink = rgb("#1A1815")
#let accent = rgb("#8A1C1C")
#let muted = rgb("#5F574B")
#let gold = rgb("#9C7A3C")
#let rulecol = rgb("#B9A98F")
#let serif = {c["font"]}

#set text(font: serif, size: {c["size"]}, lang: "{c["lang"]}", region: "{c["region"]}", fill: ink, hyphenate: {c["hyph"]})
#set par(justify: true, leading: {c["leading"]}, spacing: {c["spacing"]}, first-line-indent: (amount: {c["indent"]}, all: true))

#let ornament(width: 120pt, color: accent) = align(center)[
  #box(width: width, height: 9pt)[
    #place(dx: 0pt, dy: 4.5pt, line(length: width / 2 - 9pt, stroke: 0.45pt + color))
    #place(dx: width / 2 + 9pt, dy: 4.5pt, line(length: width / 2 - 9pt, stroke: 0.45pt + color))
    #place(dx: width / 2 - 3.6pt, dy: 0.9pt, rotate(45deg, square(size: 7.2pt, fill: color)))
  ]
]

#let curchap = state("curchap", [#book_title])

#show heading.where(level: 1): it => {{
  curchap.update(it.body)
  pagebreak(weak: true)
  v(1.5cm)
  ornament(width: 150pt)
  v(0.9em)
  align(center)[
    #text(size: 20pt, weight: "bold", font: serif, fill: ink)[#it.body]
  ]
  v(0.5em)
  ornament(width: 90pt, color: gold)
  v(0.9cm)
}}

#show heading.where(level: 2): it => {{
  curchap.update(it.body)
  pagebreak(weak: true)
  v(0.35cm)
  ornament(width: 120pt)
  v(0.75em)
  align(center)[
    #text(size: 18pt, weight: "bold", font: serif, fill: ink)[#it.body]
  ]
  v(0.55em)
  align(center)[
    #line(length: 24%, stroke: 0.5pt + gold)
  ]
  v(0.85em)
}}

#show heading.where(level: 3): it => {{
  v(1.05em)
  align(center)[
    #text(size: 11.8pt, weight: "bold", font: serif, fill: accent)[#it.body]
  ]
  v(0.35em)
}}

#show quote: it => {{
  block(width: 100%, above: 0.4em, below: 1.4em)[
    #set text(size: 9.6pt, fill: muted)
    #set par(first-line-indent: 0em, justify: false, leading: 1.0em, spacing: 0.65em)
    #align(center)[
      #v(0.3em)
      #it
      #v(0.35em)
    ]
  ]
}}

#set table(inset: 5pt, stroke: 0.4pt + rulecol)
#show table: set text(size: 8.6pt)
#show table: set par(first-line-indent: 0em, justify: false, leading: 0.85em)
#show figure.where(kind: table): set block(breakable: false, width: 100%, above: 1.0em, below: 1.0em)
#show list: set par(first-line-indent: 0em, leading: 1.05em)
#show enum: set par(first-line-indent: 0em, leading: 1.05em)
#show list: set block(above: 0.65em, below: 0.75em)
#show enum: set block(above: 0.65em, below: 0.75em)
#show footnote: set text(size: {c["footnote"]})

// ---------------- Cover ----------------
#page(width: 6.25in, height: 9.25in, margin: 1.8cm, numbering: none, fill: paper)[
  #set par(first-line-indent: 0em, justify: false)
  #set text(hyphenate: false)
  #set align(center)
  #v(3.5cm)
  #block(width: {cover_width})[
    #set text(size: {c["cover_size"]}, weight: "bold", fill: ink)
    #set par(leading: 1.14em)
    #book_title
  ]
  #v(1.5cm)
  #ornament(width: 130pt)
  #v(1.35cm)
  #text(size: 13pt, tracking: {c["author_tracking"]}, fill: ink)[#book_author]
  #v(0.5cm)
  {subtitle_rule}
  #text(size: 9.2pt, fill: muted)[#book_subtitle]
]

// ---------------- Contents ----------------
#page(width: 6.25in, height: 9.25in, margin: (inside: 2.2cm, outside: 1.9cm, top: 2.1cm, bottom: 2.0cm), numbering: none, fill: paper)[
  #set par(first-line-indent: 0em, justify: false)
  #v(0.25cm)
  #align(center)[#text(size: 18pt, weight: "bold")[#toc_title]]
  #v(0.5em)
  #ornament(width: 110pt)
  #v(1.0cm)
  #outline(title: none, depth: 2, indent: 1.4em)
]

// ---------------- Body ----------------
#counter(page).update(1)
#set page(
  width: 6.25in,
  height: 9.25in,
  margin: (inside: 2.25cm, outside: 1.95cm, top: 2.15cm, bottom: 2.0cm),
  fill: paper,
  numbering: none,
  header: context {{
    let pg = counter(page).get().first()
    set text(size: 7.7pt, fill: muted)
    set par(first-line-indent: 0em, justify: false)
    if pg > 0 {{
      if calc.even(pg) [ #align(left)[#running_title] ] else [ #align(right)[#curchap.get()] ]
    }}
  }},
  footer: context {{
    let pg = counter(page).get().first()
    if pg > 0 {{
      align(center)[#text(size: 8.2pt, fill: muted)[— #str(pg) —]]
    }}
  }},
)

#let partpage(label, title) = {{
  heading(level: 1, outlined: true)[#label · #title]
}}

#include "dist/typ-{lang}/00.typ"
#include "dist/typ-{lang}/01.typ"

#partpage({j(parts[0][0])}, {j(parts[0][1])})
#include "dist/typ-{lang}/02.typ"
#include "dist/typ-{lang}/03.typ"

#partpage({j(parts[1][0])}, {j(parts[1][1])})
#include "dist/typ-{lang}/04.typ"
#include "dist/typ-{lang}/05.typ"

#partpage({j(parts[2][0])}, {j(parts[2][1])})
#include "dist/typ-{lang}/06.typ"
#include "dist/typ-{lang}/07.typ"
#include "dist/typ-{lang}/08.typ"
#include "dist/typ-{lang}/09.typ"

#partpage({j(parts[3][0])}, {j(parts[3][1])})
#include "dist/typ-{lang}/10.typ"

#partpage({j(parts[4][0])}, {j(parts[4][1])})
#include "dist/typ-{lang}/11.typ"
#include "dist/typ-{lang}/12.typ"
'''
    (ROOT / f"book-{lang}.typ").write_text(typ, encoding="utf-8", newline="\n")

    out = shlex.quote(f"dist/{pdf_name}")
    build = f'''#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p dist/typ-{lang}
find dist/typ-{lang} -name '*.typ' -delete

for f in src-{lang}/*.md; do
  base=$(basename "$f" .md)
  prefix=${{base%%-*}}
  pandoc -f markdown -t typst --shift-heading-level-by=1 "$f" \\
    -o "dist/typ-{lang}/${{prefix}}.typ"
done

typst compile --font-path fonts book-{lang}.typ {out}
echo "Built: {pdf_name}"
'''
    (ROOT / f"build-{lang}.sh").write_text(build, encoding="utf-8", newline="\n")
    (ROOT / f"build-{lang}.sh").chmod(0o755)
    print(f"generated book-{lang}.typ and build-{lang}.sh ({pdf_name})")


if __name__ == "__main__":
    for lang in sys.argv[1:]:
        make(lang)
