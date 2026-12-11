// Cheatsheet Template - Claude Code Ultimate Guide
// Personal-brand layout (December 2026), shared with the whitepapers and recap cards:
// ivory pages, charcoal bands, orange accent; Barlow Condensed 700,
// IBM Plex Sans 400/600 and IBM Plex Mono 400, embedded from the whitepaper fonts/.
// The FR and EN copies are identical: labels follow the document language.

// ==========================================
// PALETTE AND TYPE
// ==========================================

#let bg = rgb("#f3f0e9")
#let card-fill = rgb("#fbf9f4")
#let tert = rgb("#eae5dc")
#let line-c = rgb("#d4cdc5")
#let ink = rgb("#0a0a0a")
#let ink2 = rgb("#45413f")
#let muted = rgb("#69615a")
#let accent = rgb("#a63f05")
#let orange = rgb("#f97316")
#let band = rgb("#191b1d")
#let band-line = rgb("#686a6c")
#let band-text = rgb("#f5f0e6")
#let band-muted = rgb("#ded8cd")
#let band-accent = rgb("#ffad73")
#let success = rgb("#15803d")
#let danger = rgb("#b91c1c")
#let warning = rgb("#b45309")

// Former names kept for sources that call them
#let bg-card = card-fill
#let bg-code = tert
#let text-primary = ink
#let text-secondary = ink2
#let text-muted = muted
#let border-color = line-c

#let display-font = ("Barlow", "Arial Narrow")
#let sans-font = ("IBM Plex Sans", "Helvetica Neue", "Arial")
#let mono-font = ("IBM Plex Mono", "Menlo", "Courier New")

#let display(size, fill: ink, body) = text(
  font: display-font, stretch: 75%, weight: 700, size: size, fill: fill, tracking: 0em, body,
)
#let mono-label(size: 7pt, fill: muted, body) = text(
  font: mono-font, size: size, fill: fill, tracking: 0.08em, upper(body),
)
#let fb-mark(size: 14pt, dot: ink) = box(display(size, fill: orange)[FB#text(fill: dot)[.]])

#let hatch-band = tiling(
  size: (80pt, 80pt), image("_extensions/whitepaper/assets/hatch-band.svg", width: 80pt),
)
#let hatch-ivory = tiling(
  size: (72pt, 72pt), image("_extensions/whitepaper/assets/hatch-ivory.svg", width: 72pt),
)

#let is-fr() = text.lang == "fr"

// ==========================================
// CONTEXT BAR
// ==========================================

#let context-bar(green: "0-50%", yellow: "50-70%", orange: "70-90%", red: "90%+") = {
  let zone(rule, fill, body) = rect(
    fill: fill,
    stroke: (top: 3pt + rule, rest: 0.5pt + line-c),
    inset: 7pt,
    width: 100%,
    align(center + horizon, text(8pt, weight: 600, fill: ink, body)),
  )
  block(width: 100%, breakable: false, grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    gutter: 0pt,
    zone(success, card-fill, green),
    zone(rgb("#d4a017"), card-fill, yellow),
    zone(rgb("#f97316"), card-fill, orange),
    zone(danger, card-fill, red),
  ))
}

// ==========================================
// CARD
// ==========================================

#let card(title: none, breakable: true, body) = {
  block(
    fill: card-fill,
    stroke: (left: 2.5pt + orange, rest: 0.5pt + line-c),
    radius: 2pt,
    inset: 12pt,
    width: 100%,
    breakable: breakable,
    [
      #if title != none [
        #display(15pt)[#title]
        #v(6pt)
      ]
      #body
    ],
  )
  v(10pt)
}

// ==========================================
// DO / DON'T
// ==========================================

#let do-dont(dont-items, do-items) = context {
  let fr = is-fr()
  let column(label, mark, rule, items) = block(
    fill: card-fill,
    stroke: (left: 2.5pt + rule, rest: 0.5pt + line-c),
    radius: 2pt,
    inset: 10pt,
    width: 100%,
    [
      #text(10pt, weight: 600, fill: rule)[#mark #label]
      #v(6pt)
      #for item in items [
        #text(size: 9pt, fill: ink)[– #item]
        #v(3pt)
      ]
    ],
  )
  block(width: 100%, breakable: false, grid(
    columns: (1fr, 1fr),
    gutter: 10pt,
    column(if fr { "À éviter" } else { "Don't" }, "×", danger, dont-items),
    column(if fr { "À faire" } else { "Do" }, "✓", success, do-items),
  ))
}

// ==========================================
// GOLDEN RULES
// ==========================================

#let golden-rules(rules) = context {
  card(title: if is-fr() { "Les règles d’or" } else { "The Golden Rules" }, breakable: false)[
    #for (i, rule) in rules.enumerate() [
      #grid(
        columns: (22pt, 1fr),
        gutter: 8pt,
        align: (left + horizon, left + horizon),
        display(20pt, fill: orange)[#if i < 9 [0]#str(i + 1)],
        text(9.5pt, fill: ink)[#rule],
      )
      #v(6pt, weak: true)
    ]
  ]
}

// ==========================================
// MAIN CHEATSHEET FUNCTION
// ==========================================

#let cheatsheet(
  title: [],
  subtitle: [],
  author: [],
  date: [],
  version: "1.0",
  series: none,
  paper: "a4",
  lang: "en",
  region: "US",
  font: sans-font,
  fontsize: 9.5pt,
  doc,
) = {
  let fr = lang == "fr"
  let mx = 1.4cm
  let head-h = 1.1cm
  let foot-h = 0.85cm

  set page(
    paper: paper,
    fill: bg,
    margin: (x: mx, top: head-h + 0.7cm, bottom: foot-h + 0.7cm),
    header: none,
    footer: none,
    numbering: "1",
    background: context {
      let first = counter(page).get().first() == 1
      place(top + left, rect(width: 100%, height: 100%, fill: hatch-ivory, stroke: none))
      if not first {
        place(top + left, rect(width: 100%, height: head-h, fill: band, stroke: none))
        place(top + left, rect(width: 100%, height: head-h, fill: hatch-band, stroke: none))
        place(top + left, dy: head-h, rect(width: 100%, height: 2.5pt, fill: orange, stroke: none))
        place(top + left, dx: mx, block(width: 100% - 2 * mx, height: head-h, align(horizon, grid(
          columns: (1fr, auto),
          align: (left + horizon, right + horizon),
          mono-label(size: 6.8pt, fill: band-muted)[#title],
          text(font: mono-font, size: 8pt, fill: band-accent)[#counter(page).display()],
        ))))
      }
      place(bottom + left, rect(width: 100%, height: foot-h, fill: band, stroke: none))
      place(bottom + left, rect(width: 100%, height: foot-h, fill: hatch-band, stroke: none))
      place(bottom + left, dy: -foot-h, rect(width: 100%, height: 2.5pt, fill: orange, stroke: none))
      place(bottom + left, dx: mx, block(width: 100% - 2 * mx, height: foot-h, align(horizon, grid(
        columns: (auto, 1fr, auto),
        column-gutter: 8pt,
        align: (left + horizon, left + horizon, right + horizon),
        fb-mark(size: 11pt, dot: band-text),
        mono-label(size: 6.5pt, fill: band-muted)[#author · cc.bruniaux.com],
        mono-label(size: 6.5pt, fill: band-muted)[#if series != none [#series · ]v#version],
      ))))
    },
  )

  set text(font: font, size: fontsize, lang: lang, region: region, fill: ink)
  set par(justify: false, leading: 0.55em)

  // ==========================================
  // HEADER (first page, charcoal band, full bleed)
  // ==========================================

  pad(x: -mx, top: -(head-h + 0.7cm), block(
    width: 100%,
    fill: band,
    inset: (x: mx, top: 0.9cm, bottom: 0.7cm),
    below: 0pt,
    {
      grid(
        columns: (auto, 1fr, auto),
        column-gutter: 8pt,
        align: (left + horizon, left + horizon, right + horizon),
        image("_extensions/whitepaper/assets/brique-chapitre.svg", width: 0.7cm),
        mono-label(size: 7.5pt, fill: band-muted)[#if series != none [#series] else [Claude Code Ultimate Guide] / Cheatsheet],
        fb-mark(size: 18pt, dot: band-text),
      )
      v(12pt)
      par(leading: 0.15em)[#display(36pt, fill: band-text)[#title]]
      v(6pt)
      par(leading: 0.3em)[#display(17pt, fill: orange)[#subtitle]]
      v(10pt)
      mono-label(size: 7.5pt, fill: band-accent)[v#version · #date]
    },
  ))
  pad(x: -mx, block(width: 100%, height: 2.5pt, fill: orange, above: 0pt, below: 0pt))
  v(14pt)

  // ==========================================
  // HEADINGS
  // ==========================================

  show heading.where(level: 1): it => {
    v(10pt, weak: true)
    block(breakable: false, sticky: true, below: 6pt)[
      #box(width: 6pt, height: 6pt, fill: orange, baseline: -2pt)#h(6pt)#display(17pt)[#it.body]
    ]
  }

  show heading.where(level: 2): it => {
    v(8pt, weak: true)
    block(breakable: false, sticky: true, below: 5pt, display(13.5pt, fill: accent)[#it.body])
  }

  show heading.where(level: 3): it => {
    v(6pt, weak: true)
    block(breakable: false, sticky: true, below: 4pt, text(10pt, weight: 600, fill: ink)[#it.body])
  }

  // ==========================================
  // CODE
  // ==========================================

  show raw.where(block: true): set block(fill: none, inset: 0pt, radius: 0pt, stroke: none)
  show raw.where(block: true): it => {
    set text(size: 7.8pt, font: mono-font)
    set par(justify: false, leading: 0.55em)
    block(
      fill: card-fill,
      inset: (x: 8pt, y: 7pt),
      radius: 2pt,
      stroke: (left: 2.5pt + orange, rest: 0.5pt + line-c),
      width: 100%,
      breakable: true,
      it,
    )
    v(6pt, weak: true)
  }

  show raw.where(block: false): it => box(
    fill: tert,
    inset: (x: 3pt, y: 0pt),
    outset: (y: 2.5pt),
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
    fill: (x, y) => if y == 0 { tert } else if calc.odd(y) { card-fill } else { bg },
    inset: 5pt,
  )
  show table: set text(size: 8.6pt)
  show table: set par(leading: 0.5em)
  show table.cell.where(y: 0): set text(weight: 600, fill: ink)

  // ==========================================
  // LISTS AND PICTOGRAPHS
  // ==========================================

  set list(
    marker: (
      box(width: 0.42em, height: 0.42em, fill: orange, baseline: -0.14em),
      box(width: 0.38em, height: 0.38em, stroke: 0.7pt + accent, baseline: -0.14em),
      text(fill: muted)[–],
    ),
    indent: 2pt,
    body-indent: 6pt,
  )
  set enum(numbering: n => text(font: mono-font, size: 0.88em, fill: accent)[#n.])

  let brick(c: orange) = box(width: 0.5em, height: 0.5em, fill: c, baseline: -0.02em)
  show "\u{FE0F}": none
  show "✅": text(fill: success)[✓]
  show "❌": text(fill: danger)[×]
  show "⚠": text(weight: 600, fill: orange)[!]
  show "🔶": brick()
  show "🚨": brick(c: danger)
  show regex("[📖📋🔍🤖⭐💡⚡📌📊🔄🎯🎨🔨🛡🆕🧩📚🔗✨🐛📝🔧📢🔒🚀💰🧠]"): brick()
  show "\u{2610}": box(width: 0.8em, height: 0.8em, stroke: 0.7pt + muted, radius: 1.5pt, baseline: 0.1em)
  show "\u{2612}": box(width: 0.8em, height: 0.8em, fill: accent, radius: 1.5pt, baseline: 0.1em)

  // ==========================================
  // LINKS, EMPHASIS
  // ==========================================

  show link: it => {
    set text(fill: accent, hyphenate: false)
    underline(offset: 2pt, stroke: 0.5pt + accent, it)
  }
  show strong: set text(fill: ink, weight: 600)
  show emph: set text(fill: ink2)

  // ==========================================
  // 2-COLUMN LAYOUT
  // ==========================================

  columns(2, gutter: 16pt, doc)
}
