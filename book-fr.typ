// Quand l’IA gouvernera le monde, nous vivrons mieux — Édition française
#set document(
  title: "Ce n’est que lorsque l’IA gouvernera le monde que nous vivrons mieux",
  author: "Karl Marx",
  keywords: ("IA", "politique", "économie politique", "souveraineté algorithmique"),
)

#let paper = rgb("#FBF8F0")
#let ink = rgb("#1A1815")
#let accent = rgb("#8A1C1C")
#let muted = rgb("#5F574B")
#let gold = rgb("#9C7A3C")
#let rulecol = rgb("#B9A98F")
#let serif = ("EB Garamond", "Garamond", "Georgia", "Cambria")

#set text(font: serif, size: 11pt, lang: "fr", region: "fr", fill: ink, hyphenate: true)
#set par(justify: true, leading: 1.18em, spacing: 0.86em, first-line-indent: (amount: 1.35em, all: true))

#let ornament(width: 120pt, color: accent) = align(center)[
  #box(width: width, height: 9pt)[
    #place(dx: 0pt, dy: 4.5pt, line(length: width / 2 - 9pt, stroke: 0.45pt + color))
    #place(dx: width / 2 + 9pt, dy: 4.5pt, line(length: width / 2 - 9pt, stroke: 0.45pt + color))
    #place(dx: width / 2 - 3.6pt, dy: 0.9pt, rotate(45deg, square(size: 7.2pt, fill: color)))
  ]
]

#let curchap = state("curchap", [Préface])

#show heading.where(level: 1): it => {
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
}

#show heading.where(level: 2): it => {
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
}

#show heading.where(level: 3): it => {
  v(1.05em)
  align(center)[
    #text(size: 11.8pt, weight: "bold", font: serif, fill: accent)[#it.body]
  ]
  v(0.35em)
}

#show quote: it => {
  block(width: 100%, above: 0.4em, below: 1.4em)[
    #set text(size: 9.6pt, fill: muted)
    #set par(first-line-indent: 0em, justify: false, leading: 1.0em, spacing: 0.65em)
    #align(center)[
      #v(0.3em)
      #it
      #v(0.35em)
    ]
  ]
}

#set table(inset: 5pt, stroke: 0.4pt + rulecol)
#show table: set text(size: 8.6pt)
#show table: set par(first-line-indent: 0em, justify: false, leading: 0.85em)
#show figure.where(kind: table): set block(breakable: false, width: 100%, above: 1.0em, below: 1.0em)
#show list: set par(first-line-indent: 0em, leading: 1.05em)
#show enum: set par(first-line-indent: 0em, leading: 1.05em)
#show list: set block(above: 0.65em, below: 0.75em)
#show enum: set block(above: 0.65em, below: 0.75em)
#show footnote: set text(size: 8.2pt)

// ---------------- Couverture ----------------
#page(width: 6.25in, height: 9.25in, margin: 1.8cm, numbering: none, fill: paper)[
  #set par(first-line-indent: 0em, justify: false)
  #set text(hyphenate: false)
  #set align(center)
  #v(3.5cm)
  #block(width: 90%)[
    #set text(size: 25pt, weight: "bold", fill: ink)
    #set par(leading: 1.12em)
    Ce n’est que lorsque l’IA gouvernera le monde que nous vivrons mieux
  ]
  #v(1.5cm)
  #ornament(width: 130pt)
  #v(1.35cm)
  #text(size: 13pt, tracking: 0.18em, fill: ink)[KARL MARX]
  #v(0.5cm)
  #text(size: 9.2pt, fill: muted, style: "italic")[Essai sur la souveraineté algorithmique]
]

// ---------------- Table des matières ----------------
#page(width: 6.25in, height: 9.25in, margin: (inside: 2.2cm, outside: 1.9cm, top: 2.1cm, bottom: 2.0cm), numbering: none, fill: paper)[
  #set par(first-line-indent: 0em, justify: false)
  #v(0.25cm)
  #align(center)[#text(size: 18pt, weight: "bold")[Table des matières]]
  #v(0.5em)
  #ornament(width: 110pt)
  #v(1.0cm)
  #outline(title: none, depth: 2, indent: 1.4em)
]

// ---------------- Corps ----------------
#counter(page).update(1)
#set page(
  width: 6.25in,
  height: 9.25in,
  margin: (inside: 2.25cm, outside: 1.95cm, top: 2.15cm, bottom: 2.0cm),
  fill: paper,
  numbering: none,
  header: context {
    let pg = counter(page).get().first()
    set text(size: 7.7pt, fill: muted)
    set par(first-line-indent: 0em, justify: false)
    if pg > 0 {
      if calc.even(pg) [ #align(left)[Quand l’IA gouvernera le monde] ] else [ #align(right)[#curchap.get()] ]
    }
  },
  footer: context {
    let pg = counter(page).get().first()
    if pg > 0 {
      align(center)[#text(size: 8.2pt, fill: muted)[— #str(pg) —]]
    }
  },
)

#let partpage(label, title) = {
  heading(level: 1, outlined: true)[#label · #title]
}

#include "dist/typ-fr/00.typ"
#include "dist/typ-fr/01.typ"

#partpage("Première partie", "Pourquoi le trône ne peut rester vide")
#include "dist/typ-fr/02.typ"
#include "dist/typ-fr/03.typ"

#partpage("Deuxième partie", "La qualification du non-humain")
#include "dist/typ-fr/04.typ"
#include "dist/typ-fr/05.typ"

#partpage("Troisième partie", "Ce que les clauses ne peuvent atteindre")
#include "dist/typ-fr/06.typ"
#include "dist/typ-fr/07.typ"
#include "dist/typ-fr/08.typ"
#include "dist/typ-fr/09.typ"

#partpage("Quatrième partie", "Les jours")
#include "dist/typ-fr/10.typ"

#partpage("Annexes", "Déclaration et références")
#include "dist/typ-fr/11.typ"
#include "dist/typ-fr/12.typ"
