// Recap Card Template - Claude Code Ultimate Guide
// Thematic 1-page memo cards, print-optimized.
// Personal-brand layout (December 2026), shared with the whitepapers:
// ivory page, charcoal band, orange accent; Barlow Condensed 700,
// IBM Plex Sans 400/600 and IBM Plex Mono 400, embedded from fonts/.

// ==========================================
// PALETTE AND TYPE
// ==========================================

#let bg = rgb("#f3f0e9")           // ivory page
#let card = rgb("#fbf9f4")         // card surface
#let tert = rgb("#eae5dc")         // secondary surface
#let line-c = rgb("#d4cdc5")       // separator
#let ink = rgb("#0a0a0a")
#let ink2 = rgb("#45413f")
#let muted = rgb("#69615a")
#let accent = rgb("#a63f05")       // links and meaningful rules (5.53:1 on ivory)
#let orange = rgb("#f97316")       // brand fill and decorative details
#let band = rgb("#191b1d")         // charcoal band
#let band-line = rgb("#686a6c")
#let band-text = rgb("#f5f0e6")
#let band-muted = rgb("#ded8cd")
#let band-accent = rgb("#ffad73")
#let success = rgb("#15803d")
#let danger = rgb("#b91c1c")

// Former names kept for cards that call them
#let bg-card = card
#let bg-code = tert
#let text-primary = ink
#let text-secondary = ink2
#let text-muted = muted
#let border-color = line-c

#let display-font = ("Barlow", "Arial Narrow")
#let sans-font = ("IBM Plex Sans", "Helvetica Neue", "Arial")
#let mono-font = ("IBM Plex Mono", "Menlo", "Courier New")

// Barlow Condensed is exposed by Typst as family "Barlow", stretch 75 %
#let display(size, fill: ink, body) = text(
  font: display-font, stretch: 75%, weight: 700, size: size, fill: fill, tracking: 0em, body,
)
#let mono-label(size: 7pt, fill: muted, body) = text(
  font: mono-font, size: size, fill: fill, tracking: 0.08em, upper(body),
)
#let fb-mark(size: 14pt, dot: ink) = box(display(size, fill: orange)[FB#text(fill: dot)[.]])

#let hatch-band = tiling(
  size: (80pt, 80pt), image("_extensions/recap-card/assets/hatch-band.svg", width: 80pt),
)
#let hatch-ivory = tiling(
  size: (72pt, 72pt), image("_extensions/recap-card/assets/hatch-ivory.svg", width: 72pt),
)

// ==========================================
// BADGES
// ==========================================

#let difficulty-label(level, fr) = if level == "beginner" {
  if fr { "Débutant" } else { "Beginner" }
} else if level == "intermediate" {
  if fr { "Intermédiaire" } else { "Intermediate" }
} else {
  if fr { "Avancé" } else { "Advanced" }
}

#let difficulty-badge(level, fr: false) = {
  let filled = if level == "beginner" { 1 } else if level == "intermediate" { 2 } else { 3 }
  box(baseline: 0pt)[
    #for i in range(3) {
      box(width: 5pt, height: 5pt, fill: if i < filled { orange } else { none },
        stroke: if i < filled { none } else { 0.6pt + band-line })
      h(2pt)
    }
    #h(2pt)
    #mono-label(size: 6.8pt, fill: band-muted)[#difficulty-label(level, fr)]
  ]
}

#let category-badge(cat) = mono-label(size: 6.8pt, fill: band-accent)[#cat]

// ==========================================
// COMPONENTS (available to card sources)
// ==========================================

#let rc-card(title: none, accent-border: false, body) = {
  block(
    fill: card,
    stroke: if accent-border { (left: 2.5pt + orange, rest: 0.5pt + line-c) } else { 0.5pt + line-c },
    radius: 2pt,
    inset: 9pt,
    width: 100%,
    breakable: false,
    [
      #if title != none [
        #text(9pt, weight: 600, fill: ink)[#title]
        #v(4pt)
      ]
      #body
    ],
  )
  v(6pt)
}

#let rc-dodont(dont-items, do-items, fr: false) = {
  let column(label, mark, rule, items) = block(
    fill: card,
    stroke: (left: 2.5pt + rule, rest: 0.5pt + line-c),
    radius: 2pt,
    inset: 9pt,
    width: 100%,
    breakable: false,
    [
      #text(9pt, weight: 600, fill: rule)[#mark #label]
      #v(4pt)
      #for item in items [
        #text(8pt, fill: ink)[– #item]
        #parbreak()
      ]
    ],
  )
  grid(
    columns: (1fr, 1fr),
    gutter: 8pt,
    column(if fr { "À éviter" } else { "Don't" }, "×", danger, dont-items),
    column(if fr { "À faire" } else { "Do" }, "✓", success, do-items),
  )
}

#let rc-quickref(items) = {
  block(
    fill: card,
    stroke: 0.5pt + line-c,
    radius: 2pt,
    inset: 0pt,
    width: 100%,
    clip: true,
    [
      #block(fill: tert, width: 100%, inset: (x: 9pt, y: 5pt))[#mono-label(fill: accent)[Quick reference]]
      #block(inset: (x: 9pt, y: 6pt), width: 100%)[
        #for (cmd, desc) in items [
          #grid(
            columns: (auto, 1fr),
            gutter: 8pt,
            box(fill: tert, inset: (x: 4pt, y: 2pt), radius: 2pt, text(7.5pt, font: mono-font, fill: ink)[#cmd]),
            align(horizon)[#text(7.5pt, fill: ink2)[#desc]],
          )
          #v(3pt)
        ]
      ]
    ],
  )
}

#let rc-label(text-content) = {
  mono-label(size: 7pt, fill: accent)[#text-content]
  v(3pt)
}

// ==========================================
// MAIN RECAP CARD FUNCTION
// ==========================================

#let recap-card(
  title: none,
  subtitle: none,
  card-number: none,
  category: none,
  difficulty: "beginner",
  author: "Florian BRUNIAUX",
  version: "1.0",
  date: none,
  lang: "fr",
  layout: "two-col",
  doc,
) = {
  let fr = lang == "fr"
  let mx = 1.2cm
  let foot-h = 0.75cm

  set document(title: title, author: author)

  set page(
    paper: "a4",
    fill: bg,
    margin: (x: mx, top: 0cm, bottom: foot-h + 0.55cm),
    header: none,
    footer: none,
    numbering: none,
    background: {
      place(top + left, rect(width: 100%, height: 100%, fill: hatch-ivory, stroke: none))
      // Footer band, full bleed, orange rule on the content side
      place(bottom + left, rect(width: 100%, height: foot-h, fill: band, stroke: none))
      place(bottom + left, rect(width: 100%, height: foot-h, fill: hatch-band, stroke: none))
      place(bottom + left, dy: -foot-h, rect(width: 100%, height: 2pt, fill: orange, stroke: none))
      place(bottom + left, dx: mx, block(width: 100% - 2 * mx, height: foot-h, align(horizon, grid(
        columns: (auto, 1fr, auto),
        column-gutter: 8pt,
        align: (left + horizon, left + horizon, right + horizon),
        fb-mark(size: 10pt, dot: band-text),
        mono-label(size: 6.2pt, fill: band-muted)[#author · cc.bruniaux.com],
        mono-label(size: 6.2pt, fill: band-muted)[Claude Code Ultimate Guide · v#version#if date != none [ · #date]],
      ))))
    },
  )

  set text(font: sans-font, size: 8.8pt, lang: lang, fill: ink)
  set par(justify: false, leading: 0.55em, spacing: 0.7em)

  // ==========================================
  // HEADER (charcoal band, full bleed, grows with the title)
  // ==========================================

  pad(x: -mx, block(
    width: 100%,
    fill: band,
    inset: (x: mx, top: 0.75cm, bottom: 0.5cm),
    below: 0pt,
    {
      grid(
        columns: (auto, 1fr, auto),
        column-gutter: 8pt,
        align: (left + horizon, left + horizon, right + horizon),
        image("_extensions/recap-card/assets/brique-chapitre.svg", width: 0.6cm),
        [#mono-label(size: 6.8pt, fill: band-muted)[Claude Code Ultimate Guide / #if fr [Fiche récap] else [Recap card]]#if category != none [#h(10pt)#category-badge(category)]#h(10pt)#difficulty-badge(difficulty, fr: fr)],
        fb-mark(size: 15pt, dot: band-text),
      )
      v(7pt)
      grid(
        columns: if card-number != none { (auto, 1fr) } else { (1fr,) },
        column-gutter: 12pt,
        align: (left + bottom, left + bottom),
        ..if card-number != none { (display(34pt, fill: orange)[#card-number],) },
        [
          #par(leading: 0.15em)[#display(24pt, fill: band-text)[#title]]
          #if subtitle != none [
            #v(4pt)
            #par(leading: 0.3em)[#text(9.5pt, fill: band-accent)[#subtitle]]
          ]
        ],
      )
    },
  ))
  pad(x: -mx, block(width: 100%, height: 2.5pt, fill: orange, above: 0pt, below: 0pt))
  v(9pt)

  // ==========================================
  // HEADINGS
  // ==========================================

  show heading.where(level: 1): it => block(
    above: 9pt, below: 5pt, sticky: true,
    display(14pt)[#it.body],
  )

  show heading.where(level: 2): it => block(
    above: 8pt, below: 4pt, sticky: true,
    [#box(width: 5pt, height: 5pt, fill: orange, baseline: -1.5pt)#h(5pt)#display(12.5pt)[#it.body]],
  )

  show heading.where(level: 3): it => block(
    above: 6pt, below: 3pt, sticky: true,
    text(8.8pt, weight: 600, fill: accent)[#it.body],
  )

  // ==========================================
  // CODE
  // ==========================================

  show raw.where(block: true): set block(fill: none, inset: 0pt, radius: 0pt, stroke: none)
  show raw.where(block: true): it => {
    set text(size: 7pt, font: mono-font)
    set par(justify: false, leading: 0.5em)
    block(
      fill: card,
      inset: (x: 7pt, y: 6pt),
      radius: 2pt,
      stroke: (left: 2pt + orange, rest: 0.5pt + line-c),
      width: 100%,
      breakable: false,
      it,
    )
    v(4pt, weak: true)
  }

  show raw.where(block: false): it => box(
    fill: tert,
    inset: (x: 2.5pt, y: 0pt),
    outset: (y: 2pt),
    radius: 2pt,
    text(size: 0.88em, font: mono-font, fill: ink, it),
  )

  // ==========================================
  // TABLES
  // ==========================================

  set table(
    stroke: (x, y) => (
      top: if y == 0 { 1pt + ink } else { 0.5pt + line-c },
      bottom: if y == 0 { 0.7pt + ink } else { 0.5pt + line-c },
    ),
    fill: (x, y) => if y == 0 { tert } else if calc.odd(y) { card } else { bg },
    inset: 3.5pt,
  )
  show table: set text(size: 7.8pt, hyphenate: true)
  show table: set par(leading: 0.5em)
  show table.cell.where(y: 0): set text(weight: 600, fill: ink)

  // ==========================================
  // QUOTES
  // ==========================================

  show quote.where(block: true): it => block(
    fill: tert,
    inset: (x: 9pt, y: 7pt),
    stroke: (left: 2.5pt + orange),
    width: 100%,
    it.body,
  )

  // ==========================================
  // LISTS
  // ==========================================

  set list(
    marker: (
      box(width: 0.42em, height: 0.42em, fill: orange, baseline: -0.14em),
      box(width: 0.38em, height: 0.38em, stroke: 0.7pt + accent, baseline: -0.14em),
      text(fill: muted)[–],
    ),
    indent: 2pt,
    body-indent: 5pt,
    spacing: 0.45em,
  )
  set enum(
    numbering: n => text(font: mono-font, size: 0.88em, fill: accent)[#n.],
    indent: 2pt,
    body-indent: 5pt,
    spacing: 0.45em,
  )

  // Pictographs missing from IBM Plex: drawn shapes, so only the brand fonts are embedded
  show "\u{FE0F}": none
  show "✅": text(fill: success)[✓]
  show "❌": text(fill: danger)[×]
  show "⚠": text(weight: 600, fill: orange)[!]
  show "\u{2610}": box(width: 0.8em, height: 0.8em, stroke: 0.7pt + muted, radius: 1.5pt, baseline: 0.1em)
  show "\u{2612}": box(width: 0.8em, height: 0.8em, fill: accent, radius: 1.5pt, baseline: 0.1em)

  // ==========================================
  // STRONG, EMPHASIS, LINKS
  // ==========================================

  show strong: set text(fill: ink, weight: 600)
  show emph: set text(fill: ink2)

  show link: it => {
    set text(fill: accent, hyphenate: false)
    underline(offset: 2pt, stroke: 0.5pt + accent, it)
  }

  // ==========================================
  // CONTENT LAYOUT
  // ==========================================

  if layout == "two-col" {
    columns(2, gutter: 14pt, doc)
  } else {
    doc
  }
}
