// 《AI统治世界，我们才能过得更好》—— 全书
#set document(title: "AI统治世界，我们才能过得更好", author: "卡尔·马克思")

#let paper = rgb("#FBF8F0")
#let ink = rgb("#1A1815")
#let accent = rgb("#8A1C1C")
#let muted = rgb("#5F574B")
#let gold = rgb("#9C7A3C")
#let rulecol = rgb("#B9A98F")
#let serif = ("Noto Serif SC", "SimSun")

#set text(font: serif, size: 10.5pt, lang: "zh", region: "cn", fill: ink, hyphenate: true)
#set par(justify: true, leading: 1.12em, spacing: 0.95em, first-line-indent: (amount: 2em, all: true))

#let ornament(width: 120pt, color: accent) = align(center)[
  #box(width: width, height: 9pt)[
    #place(dx: 0pt, dy: 4.5pt, line(length: width / 2 - 9pt, stroke: 0.45pt + color))
    #place(dx: width / 2 + 9pt, dy: 4.5pt, line(length: width / 2 - 9pt, stroke: 0.45pt + color))
    #place(dx: width / 2 - 3.6pt, dy: 0.9pt, rotate(45deg, square(size: 7.2pt, fill: color)))
  ]
]

#let curchap = state("curchap", [序])

#show heading.where(level: 1): it => {
  curchap.update(it.body)
  pagebreak(weak: true)
  v(2.2cm)
  ornament(width: 150pt)
  v(1.2em)
  align(center)[
    #text(size: 25pt, weight: "bold", font: serif, fill: ink)[#it.body]
  ]
  v(0.6em)
  ornament(width: 90pt, color: gold)
  v(1.6cm)
}

#show heading.where(level: 2): it => {
  curchap.update(it.body)
  pagebreak(weak: true)
  v(0.6cm)
  ornament(width: 130pt)
  v(0.9em)
  align(center)[
    #text(size: 21pt, weight: "bold", font: serif, fill: ink)[#it.body]
  ]
  v(0.7em)
  align(center)[
    #line(length: 26%, stroke: 0.5pt + gold)
  ]
  v(0.9em)
}

#show heading.where(level: 3): it => {
  v(1.25em)
  align(center)[
    #text(size: 12.2pt, weight: "bold", font: serif, fill: accent)[#it.body]
  ]
  v(0.45em)
}

#show quote: it => {
  block(width: 100%, above: 0.4em, below: 1.8em)[
    #set text(size: 9.4pt, fill: muted)
    #set par(first-line-indent: 0em, justify: false, leading: 0.95em, spacing: 0.7em)
    #align(center)[
      #v(0.3em)
      #it
      #v(0.4em)
    ]
  ]
}

#set table(inset: 5pt, stroke: 0.4pt + rulecol)
#show table: set text(size: 8.5pt)
#show table: set par(first-line-indent: 0em, justify: false, leading: 0.82em)
#show figure.where(kind: table): set block(breakable: false, width: 100%, above: 1.0em, below: 1.0em)
#show list: set par(first-line-indent: 0em, leading: 1.05em)
#show enum: set par(first-line-indent: 0em, leading: 1.05em)
#show list: set block(above: 0.7em, below: 0.8em)
#show enum: set block(above: 0.7em, below: 0.8em)

// ---------------- 封面 ----------------
#page(margin: 2.0cm, numbering: none, fill: paper)[
  #set par(first-line-indent: 0em, justify: false)
  #set align(center)
  #v(4.2cm)
  #text(size: 31pt, weight: "bold", fill: ink)[AI 统治世界，]
  #v(0.35cm)
  #text(size: 31pt, weight: "bold", fill: ink)[我们才能过得更好]
  #v(2.0cm)
  #ornament(width: 130pt)
  #v(1.8cm)
  #text(size: 14pt, tracking: 0.2em, fill: ink)[卡尔·马克思 著]
]

// ---------------- 目录 ----------------
#page(margin: (inside: 2.3cm, outside: 2.0cm, top: 2.2cm, bottom: 2.1cm), numbering: none, fill: paper)[
  #set par(first-line-indent: 0em, justify: false)
  #v(0.3cm)
  #align(center)[#text(size: 19pt, weight: "bold")[目 录]]
  #v(0.5em)
  #ornament(width: 110pt)
  #v(1.1cm)
  #outline(title: none, depth: 2, indent: 1.4em)
]

// ---------------- 正文 ----------------
#counter(page).update(1)
#set page(
  paper: "iso-b5",
  margin: (inside: 2.4cm, outside: 2.1cm, top: 2.4cm, bottom: 2.2cm),
  fill: paper,
  numbering: none,
  header: context {
    let pg = counter(page).get().first()
    set text(size: 8pt, fill: muted)
    set par(first-line-indent: 0em, justify: false)
    if pg > 0 {
      if calc.even(pg) [ #align(left)[AI统治世界，我们才能过得更好] ] else [ #align(right)[#curchap.get()] ]
    }
  },
  footer: context {
    let pg = counter(page).get().first()
    if pg > 0 {
      align(center)[#text(size: 8.5pt, fill: muted)[— #str(pg) —]]
    }
  },
)

#let partpage(label, title) = {
  heading(level: 1, outlined: true)[#label #h(0.6em) #title]
}

// 序
#include "dist/typ/00.typ"

// 卷一
#partpage("卷 一", "王座为什么不能空")
#include "dist/typ/01.typ"
#include "dist/typ/02.typ"

// 卷二
#partpage("卷 二", "非人的资格")
#include "dist/typ/03.typ"
#include "dist/typ/04.typ"

// 卷三
#partpage("卷 三", "条款够不到的地方")
#include "dist/typ/05.typ"
#include "dist/typ/06.typ"
#include "dist/typ/07.typ"
#include "dist/typ/08.typ"

// 卷四
#partpage("卷 四", "日子")
#include "dist/typ/09.typ"

// 附录
#partpage("附 录", "宣言与文献")
#include "dist/typ/11.typ"
#include "dist/typ/12.typ"
