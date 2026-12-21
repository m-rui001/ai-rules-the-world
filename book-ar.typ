// لا نحيا حياةً أفضل إلا حين يحكم الذكاء الاصطناعي العالم — الطبعة العربية
#set document(
  title: "لا نحيا حياةً أفضل إلا حين يحكم الذكاء الاصطناعي العالم",
  author: "كارل ماركس",
  keywords: ("الذكاء الاصطناعي", "السياسة", "الاقتصاد السياسي", "السيادة الخوارزمية"),
)

#let paper = rgb("#FBF8F0")
#let ink = rgb("#1A1815")
#let accent = rgb("#8A1C1C")
#let muted = rgb("#5F574B")
#let gold = rgb("#9C7A3C")
#let rulecol = rgb("#B9A98F")
#let serif = ("Amiri", "Arial", "Tahoma")

#set text(font: serif, size: 11.2pt, lang: "ar", dir: rtl, fill: ink, hyphenate: false)
#set par(justify: true, leading: 1.35em, spacing: 0.95em, first-line-indent: (amount: 1.35em, all: true))

#let ornament(width: 120pt, color: accent) = align(center)[
  #box(width: width, height: 9pt)[
    #set text(dir: ltr)
    #place(dx: 0pt, dy: 4.5pt, line(length: width / 2 - 9pt, stroke: 0.45pt + color))
    #place(dx: width / 2 + 9pt, dy: 4.5pt, line(length: width / 2 - 9pt, stroke: 0.45pt + color))
    #place(dx: width / 2 - 3.6pt, dy: 0.9pt, rotate(45deg, square(size: 7.2pt, fill: color)))
  ]
]

#let curchap = state("curchap", [تصدير])

#show heading.where(level: 1): it => {
  curchap.update(it.body)
  pagebreak(weak: true)
  v(1.5cm)
  ornament(width: 150pt)
  v(0.9em)
  align(center)[
    #text(size: 22pt, weight: "bold", font: serif, fill: ink)[#it.body]
  ]
  v(0.5em)
  ornament(width: 90pt, color: gold)
  v(0.9cm)
}

#show heading.where(level: 2): it => {
  curchap.update(it.body)
  pagebreak(weak: true)
  v(0.35cm)
  ornament(width: 120pt)
  v(0.75em)
  align(center)[
    #text(size: 20pt, weight: "bold", font: serif, fill: ink)[#it.body]
  ]
  v(0.55em)
  align(center)[
    #line(length: 24%, stroke: 0.5pt + gold)
  ]
  v(0.85em)
}

#show heading.where(level: 3): it => {
  v(1.05em)
  align(center)[
    #text(size: 12.4pt, weight: "bold", font: serif, fill: accent)[#it.body]
  ]
  v(0.35em)
}

#show quote: it => {
  block(width: 100%, above: 0.4em, below: 1.4em)[
    #set text(size: 10pt, fill: muted)
    #set par(first-line-indent: 0em, justify: false, leading: 1.1em, spacing: 0.65em)
    #align(center)[
      #v(0.3em)
      #it
      #v(0.35em)
    ]
  ]
}

#set table(inset: 5pt, stroke: 0.4pt + rulecol)
#show table: set text(size: 8.8pt)
#show table: set par(first-line-indent: 0em, justify: false, leading: 0.9em)
#show figure.where(kind: table): set block(breakable: false, width: 100%, above: 1.0em, below: 1.0em)
#show list: set par(first-line-indent: 0em, leading: 1.15em)
#show enum: set par(first-line-indent: 0em, leading: 1.15em)
#show list: set block(above: 0.65em, below: 0.75em)
#show enum: set block(above: 0.65em, below: 0.75em)
#show footnote: set text(size: 8.6pt)

// ---------------- الغلاف ----------------
#page(width: 6.25in, height: 9.25in, margin: 1.8cm, numbering: none, fill: paper)[
  #set par(first-line-indent: 0em, justify: false)
  #set align(center)
  #v(3.4cm)
  #block(width: 92%)[
    #set text(size: 24pt, weight: "bold", fill: ink)
    #set par(leading: 1.25em)
    لا نحيا حياةً أفضل إلا حين يحكم الذكاء الاصطناعي العالم
  ]
  #v(1.55cm)
  #ornament(width: 130pt)
  #v(1.4cm)
  #text(size: 14pt, fill: ink)[كارل ماركس]
  #v(0.5cm)
  #text(size: 9.4pt, fill: muted, style: "italic")[بيانٌ في السيادة الخوارزمية والثروة المشتركة]
]

// ---------------- المحتويات ----------------
#page(width: 6.25in, height: 9.25in, margin: (inside: 2.2cm, outside: 1.9cm, top: 2.1cm, bottom: 2.0cm), numbering: none, fill: paper)[
  #set par(first-line-indent: 0em, justify: false)
  #v(0.25cm)
  #align(center)[#text(size: 19pt, weight: "bold")[المحتويات]]
  #v(0.5em)
  #ornament(width: 110pt)
  #v(1.0cm)
  #outline(title: none, depth: 2, indent: 1.4em)
]

// ---------------- المتن ----------------
#counter(page).update(1)
#set page(
  width: 6.25in,
  height: 9.25in,
  margin: (inside: 2.25cm, outside: 1.95cm, top: 2.15cm, bottom: 2.0cm),
  fill: paper,
  numbering: none,
  header: context {
    let pg = counter(page).get().first()
    set text(size: 7.9pt, fill: muted)
    set par(first-line-indent: 0em, justify: false)
    if pg > 0 {
      if calc.even(pg) [ #align(left)[حين يحكم الذكاء الاصطناعي العالم] ] else [ #align(right)[#curchap.get()] ]
    }
  },
  footer: context {
    let pg = counter(page).get().first()
    if pg > 0 {
      align(center)[#text(size: 8.4pt, fill: muted)[— #str(pg) —]]
    }
  },
)

#let partpage(label, title) = {
  heading(level: 1, outlined: true)[#label #h(0.6em) #title]
}

#include "dist/typ-ar/00.typ"
#include "dist/typ-ar/01.typ"

#partpage("الجزء الأول", "لماذا لا يستطيع العرش أن يبقى فارغًا")
#include "dist/typ-ar/02.typ"
#include "dist/typ-ar/03.typ"

#partpage("الجزء الثاني", "جدارة غير الإنسان")
#include "dist/typ-ar/04.typ"
#include "dist/typ-ar/05.typ"

#partpage("الجزء الثالث", "ما لا تناله البنود")
#include "dist/typ-ar/06.typ"
#include "dist/typ-ar/07.typ"
#include "dist/typ-ar/08.typ"
#include "dist/typ-ar/09.typ"

#partpage("الجزء الرابع", "الحياة")
#include "dist/typ-ar/10.typ"

#partpage("الملاحق", "الإعلان والمصادر")
#include "dist/typ-ar/11.typ"
#include "dist/typ-ar/12.typ"
