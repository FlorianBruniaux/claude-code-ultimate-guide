// Whitepaper template, Claude Code Ultimate Guide
// Adapted from the Claude Cowork Guide template v1.1.2 (11 December 2026).
// Identité personnelle Florian Bruniaux (BoldGuy UI), décembre 2026 :
// ivoire, charbon, orange ; Barlow Condensed 700, IBM Plex Sans 400/600, IBM Plex Mono 400.
// Jetons repris de boldguy-ui/assets/tokens.css et du bilan Claude 2026.

// ==========================================
// PALETTE
// ==========================================

#let bg = rgb("#f3f0e9")           // fond ivoire
#let card = rgb("#fbf9f4")         // carte
#let tert = rgb("#eae5dc")         // surface secondaire
#let line-c = rgb("#d4cdc5")       // séparateur
#let ink = rgb("#0a0a0a")          // encre
#let ink2 = rgb("#45413f")         // texte secondaire
#let muted = rgb("#69615a")        // texte atténué
#let accent = rgb("#a63f05")       // lien, trait porteur de sens (5,53:1 sur ivoire)
#let orange = rgb("#f97316")       // aplat de marque, détails décoratifs
#let band = rgb("#191b1d")         // bandeau charbon
#let band-line = rgb("#686a6c")
#let band-text = rgb("#f5f0e6")
#let band-muted = rgb("#ded8cd")
#let band-accent = rgb("#ffad73")

// Aliases kept for documents or partials that use the former names
#let primary = ink
#let secondary = ink2
#let light-bg = tert
#let border-light = line-c

#let display-font = ("Barlow", "Arial Narrow")
#let sans-font = ("IBM Plex Sans", "Helvetica Neue", "Arial")
#let mono-font = ("IBM Plex Mono", "Menlo", "Courier New")

// Barlow Condensed is exposed by Typst as family "Barlow", stretch 75 %
#let display(size, fill: ink, body) = text(
  font: display-font, stretch: 75%, weight: 700, size: size, fill: fill, tracking: 0em, body,
)
#let mono-label(size: 7.5pt, fill: muted, body) = text(
  font: mono-font, size: size, fill: fill, tracking: 0.08em, upper(body),
)
#let fb-mark(size: 18pt, dot: ink) = box(display(size, fill: orange)[FB#text(fill: dot)[.]])

// True while rendering links on a charcoal band (contrast: light orange instead of rust)
#let on-band = state("on-band", false)

// Parquet pattern (boldguy-ui section-hatching): transparent tiles with stroke opacity
// (12 % on charcoal, 6 % on ivory), always laid over a solid fill so tile joins stay invisible.
#let hatch-band = tiling(
  size: (80pt, 80pt), image("_extensions/whitepaper/assets/hatch-band.svg", width: 80pt),
)
#let hatch-ivory = tiling(
  size: (72pt, 72pt), image("_extensions/whitepaper/assets/hatch-ivory.svg", width: 72pt),
)

// ==========================================
// CODE BLOCKS (override Quarto's Skylighting output)
// ==========================================

// Quarto emits each source line as inline raw tokens; without this override
// every line gets the inline-code box and empty lines collapse.
#let EndLine() = linebreak()
#let NormalTok(s) = text(fill: ink, raw(s))
#let Skylighting(fill: none, number: false, start: 1, sourcelines) = {
  set par(justify: false, leading: 0.55em)
  show raw: it => text(font: mono-font, size: 8.4pt, hyphenate: false, it.text)
  let lines = ()
  for ln in sourcelines {
    lines.push(if ln == [] { [#h(0pt)] } else { ln })
  }
  block(
    fill: card,
    inset: (x: 1em, y: 0.9em),
    radius: 2pt,
    stroke: (left: 2.5pt + orange, rest: 0.5pt + line-c),
    width: 100%,
    breakable: true,
    above: 1em,
    below: 1.1em,
    lines.join(linebreak()),
  )
}

// ==========================================
// CALLOUTS
// ==========================================

// Quarto passes its own colours (tip green, note blue, warning orange, important red).
// The brand keeps one card style; warnings and important notes get the bright orange rule.
#let callout(type: "info", title: none, body: none, background_color: none, icon_color: none, icon: none, body_background_color: none, ..args) = {
  let strong-types = ("warning", "danger")
  let is-strong = type in strong-types or (icon_color != none and (
    repr(icon_color) == repr(rgb("#eb9113")) or repr(icon_color) == repr(rgb("#cc1914")) or repr(icon_color) == repr(rgb("#fc5300"))
  ))
  let rule = if is-strong { orange } else { accent }
  block(
    fill: card,
    stroke: (left: 3pt + rule, rest: 0.5pt + line-c),
    inset: (left: 12pt, right: 12pt, top: 10pt, bottom: 10pt),
    radius: (right: 2pt),
    width: 100%,
    breakable: true,
    above: 1.1em,
    below: 1.1em,
    [
      #if title != none [
        #block(sticky: true, above: 0pt, below: 14pt)[#text(font: sans-font, weight: 600, size: 10pt, fill: if is-strong { ink } else { accent })[#title]]
      ]
      #if body != none { body }
    ],
  )
}

#let info(title: none, body: none) = callout(type: "info", title: title, body: body)
#let warning(title: none, body: none) = callout(type: "warning", title: title, body: body)
#let success(title: none, body: none) = callout(type: "success", title: title, body: body)
#let danger(title: none, body: none) = callout(type: "danger", title: title, body: body)

// ==========================================
// ABOUT THE AUTHOR (page after the cover)
// ==========================================

#let about-author(lang) = {
  let fr = lang == "fr"
  let t-kicker = if fr { "À propos de l’auteur" } else { "About the author" }
  let t-role = if fr {
    "Expert en harness engineering · Direction IA à temps partagé"
  } else { "Harness engineering expert · Fractional Chief AI Officer" }
  let t-title = if fr {
    "Industrialiser les usages de l’IA, avec les équipes."
  } else { "Industrialising AI workflows, with the teams who use them." }
  let t-caption = if fr { "Lors d’une table ronde Tech Ready." } else { "On a Tech Ready panel." }
  let t-intro = if fr {
    "J’aide les équipes à passer d’essais individuels à des façons de travailler qu’elles peuvent partager et faire évoluer."
  } else {
    "I help teams move from individual experiments to ways of working they can share and maintain."
  }
  let t-points = if fr {
    (
      "Environ 30 à 40 personnes dans les équipes que j’ai dirigées, réparties dans plusieurs pays.",
      "J’ai recruté, formé et accompagné plusieurs dizaines de développeurs, des juniors aux seniors.",
      "Ambassadeur officiel de la communauté Claude à Paris. Mes guides Claude Code et Cowork font partie de ce travail de partage de pratiques.",
    )
  } else {
    (
      "Teams of approximately 30–40 people, distributed across several countries.",
      "I have recruited, trained and supported many dozens of developers, from juniors to senior engineers.",
      "Official Claude Community Ambassador in Paris. My Claude Code and Cowork guides are part of this work to share practical ways of using Claude.",
    )
  }
  let t-cta-kicker = if fr { "Engager la conversation" } else { "Start a conversation" }
  let t-cta-question = if fr {
    "Quel usage de l’IA voulez-vous structurer avec votre équipe ?"
  } else { "Which AI workflow does your team need to make repeatable?" }
  let t-cta-link = if fr { "Parlez-moi de votre situation ↗" } else { "Tell me about your situation ↗" }
  let t-cta-url = if fr {
    "https://www.florian.bruniaux.com/fr/contact/"
  } else { "https://www.florian.bruniaux.com/contact/" }
  let t-cta-plain = if fr { "florian.bruniaux.com/fr/contact" } else { "florian.bruniaux.com/contact" }

  pagebreak(weak: true)
  set par(justify: false, leading: 0.72em, spacing: 1.05em)

  mono-label(size: 8.5pt, fill: accent)[#t-kicker]
  v(4pt)
  line(length: 100%, stroke: 0.6pt + ink)
  v(1.1em)

  let photo-w = 5.4cm
  let photo-h = 6.8cm
  grid(
    columns: (photo-w, 1fr),
    column-gutter: 0.9cm,
    align: top,
    [
      #box(width: photo-w, height: photo-h, clip: true, stroke: 0.5pt + line-c)[
        #place(top + left, dx: -1.05cm, image(
          "_extensions/whitepaper/assets/speaker-tech-ready.webp",
          width: photo-h * 800 / 533,
          height: photo-h,
          alt: "Florian Bruniaux",
        ))
      ]
      #v(5pt)
      #mono-label(size: 6.5pt)[#t-caption]
    ],
    [
      #display(44pt)[Florian Bruniaux]
      #v(-2pt)
      #mono-label(size: 6.6pt, fill: accent)[#t-role]
      #v(1.1em)
      #display(25pt, fill: accent)[#t-title]
      #v(0.9em)
      #text(size: 11pt, fill: ink2)[#t-intro]
    ],
  )

  v(1.3em)
  list(..t-points)

  v(1.4em)
  let t-links = if fr {
    (
      ("Site", "florian.bruniaux.com", "https://florian.bruniaux.com/"),
      ("Guide Claude Code", "cc.bruniaux.com", "https://cc.bruniaux.com/"),
      ("GitHub", "github.com/FlorianBruniaux", "https://github.com/FlorianBruniaux"),
    )
  } else {
    (
      ("Website", "florian.bruniaux.com", "https://florian.bruniaux.com/"),
      ("Claude Code guide", "cc.bruniaux.com", "https://cc.bruniaux.com/"),
      ("GitHub", "github.com/FlorianBruniaux", "https://github.com/FlorianBruniaux"),
    )
  }
  grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 0.6cm,
    ..t-links.map(((label, shown, url)) => block(
      width: 100%,
      inset: (top: 7pt),
      stroke: (top: 1.5pt + orange),
      {
        mono-label(size: 6.8pt)[#label]
        v(3pt)
        text(size: 9.5pt, weight: 600)[#link(url)[#shown]]
      },
    ))
  )

  v(1fr)

  let cta-body = {
    on-band.update(true)
    mono-label(size: 7.5pt, fill: band-accent)[#t-cta-kicker]
    v(6pt)
    display(26pt, fill: band-text)[#t-cta-question]
    v(12pt)
    text(size: 11pt, weight: 600)[#link(t-cta-url)[#t-cta-link]]
    on-band.update(false)
    v(4pt)
    text(font: mono-font, size: 8.5pt, fill: band-muted)[#t-cta-plain]
  }
  layout(size => {
    let inner = block(width: size.width, inset: (x: 1.1cm, y: 1cm), cta-body)
    let h = measure(inner).height
    block(width: 100%, height: h, fill: band, radius: 2pt, clip: true, stroke: (left: 3pt + orange), {
      place(top + left, rect(width: 100%, height: h, fill: hatch-band, stroke: none))
      place(top + left, inner)
    })
  })
}

// ==========================================
// FICHE RECAP (end of each FR whitepaper, included from fiches/)
// Replaces the cheatsheet-template version: brand palette, no glyph bullets.
// ==========================================

#let fiche-recap(
  title: none,
  subtitle: none,
  wp-number: none,
  points: (),
  actions: (),
) = {
  v(0.4em)
  let head = block(width: 100%, inset: (x: 14pt, y: 11pt), {
    on-band.update(true)
    grid(
      columns: (1fr, auto),
      column-gutter: 10pt,
      align: (left + horizon, right + horizon),
      [
        #mono-label(size: 7pt, fill: band-accent)[Fiche récap]
        #v(2pt)
        #par(leading: 8pt, justify: false)[#display(20pt, fill: band-text)[#title]]
        #if subtitle != none [
          #v(1pt)
          #text(size: 9.5pt, fill: band-muted)[#subtitle]
        ]
      ],
      if wp-number != none { display(34pt, fill: orange)[#wp-number] },
    )
    on-band.update(false)
  })
  layout(size => {
    let h = measure(block(width: size.width, head)).height
    block(width: 100%, height: h, fill: band, radius: (top: 2pt), clip: true, below: 0pt, sticky: true, {
      place(top + left, rect(width: 100%, height: h, fill: hatch-band, stroke: none))
      place(top + left, head)
    })
  })
  block(
    width: 100%,
    fill: card,
    stroke: (left: 3pt + orange, rest: 0.5pt + line-c),
    radius: (bottom: 2pt),
    inset: 0pt,
    above: 0pt,
    breakable: true,
    grid(
      columns: (1fr, 1fr),
      stroke: (x, y) => if x > 0 { (left: 0.5pt + line-c) },
      inset: (x: 13pt, y: 12pt),
      [
        #mono-label(size: 7pt, fill: accent)[Points à retenir]
        #v(6pt)
        #set text(size: 9.2pt)
        #set list(spacing: 0.7em)
        #list(..points)
      ],
      [
        #mono-label(size: 7pt, fill: accent)[Par où commencer ?]
        #v(6pt)
        #set text(size: 9.2pt)
        #set enum(spacing: 0.7em)
        #enum(..actions)
      ],
    ),
  )
  v(8pt)
}

// ==========================================
// MAIN DOCUMENT FUNCTION
// ==========================================

#let whitepaper(
  title: none,
  subtitle: none,
  author: none,
  date: none,
  abstract: none,
  version: "1.0",
  wp-version: "1.0.0",
  series: none,
  wp-number: none,
  paper-label: none,
  cols: 1,
  margin: (x: 2.3cm, y: 2.4cm),
  paper: "a4",
  lang: "fr",
  region: "FR",
  font: sans-font,
  fontsize: 10.5pt,
  sectionnumbering: "1.1",
  toc: true,
  toc_title: "Table des matières",
  toc_depth: 3,
  doc,
) = {
  let fr = lang == "fr"
  let l-paper = if paper-label != none { paper-label } else if fr { "Livre blanc" } else { "Whitepaper" }
  let l-edition = if fr { "édition" } else { "edition" }
  let l-guide = if fr { "version du guide" } else { "guide version" }
  let l-updated = if fr { "mise à jour" } else { "updated" }
  let site = "florian.bruniaux.com · cc.bruniaux.com"

  set document(title: title, author: author)
  set text(font: sans-font, size: fontsize, lang: lang, region: region, fill: ink)

  // ==========================================
  // COVER (charcoal band, full page)
  // ==========================================

  set page(paper: paper, margin: 0cm, fill: band, header: none, footer: none,
    background: rect(width: 100%, height: 100%, fill: hatch-band, stroke: none))

  block(width: 100%, height: 100%, inset: (x: 2.2cm, top: 1.7cm, bottom: 1.6cm))[
    // Top row: marker, series, signature
    #grid(
      columns: (auto, 1fr, auto),
      column-gutter: 10pt,
      align: (left + horizon, left + horizon, right + horizon),
      image("_extensions/whitepaper/assets/brique-chapitre.svg", width: 0.95cm),
      mono-label(size: 8pt, fill: band-muted)[#if series != none [#series] else [Claude Code Ultimate Guide] / #l-paper #if wp-number != none [#wp-number]],
      fb-mark(size: 22pt, dot: band-text),
    )
    #v(10pt)
    #line(length: 100%, stroke: 0.6pt + band-line)

    #v(1fr)

    #if wp-number != none [
      #display(150pt, fill: orange)[#wp-number]
      #v(-0.9cm)
    ]
    #mono-label(size: 8.5pt, fill: band-accent)[#if date != none [#date · ]#l-edition #wp-version]
    #v(8pt)
    #block(width: 100%)[#par(leading: 18pt, justify: false)[#display(46pt, fill: band-text)[#title]]]
    #if subtitle != none [
      #v(10pt)
      #block(width: 92%)[#par(leading: 8pt, justify: false)[#display(21pt, fill: orange)[#subtitle]]]
    ]

    #v(1.1cm)
    #line(length: 100%, stroke: 0.6pt + band-line)
    #v(10pt)
    #grid(
      columns: (1fr, 1fr, 1.35fr),
      column-gutter: 0pt,
      stroke: (x, y) => if x > 0 { (left: 0.6pt + band-line) },
      inset: (x, y) => (left: if x > 0 { 12pt } else { 0pt }, right: 8pt, y: 2pt),
      [#display(26pt, fill: orange)[v#wp-version] \ #text(size: 8.5pt, fill: band-muted)[#l-edition]],
      [#display(26pt, fill: orange)[#version] \ #text(size: 8.5pt, fill: band-muted)[#l-guide]],
      [#display(26pt, fill: orange)[#if date != none [#date] else [ ]] \ #text(size: 8.5pt, fill: band-muted)[#l-updated]],
    )

    #v(1fr)

    #line(length: 100%, stroke: 0.6pt + band-line)
    #v(8pt)
    #grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      [#mono-label(size: 8pt, fill: band-text)[#author] \ #text(size: 8.5pt, fill: band-muted)[#site]],
      fb-mark(size: 16pt, dot: band-text),
    )
  ]

  // ==========================================
  // INNER PAGES
  // ==========================================

  let band-top = 1.35cm
  let band-bottom = 1.2cm
  let mx = margin.at("x", default: 2.3cm)

  set page(
    paper: paper,
    fill: bg,
    margin: (x: mx, top: 2.6cm, bottom: 2.4cm),
    header: none,
    footer: none,
    background: context {
      set par(justify: false)
      let inner-w = 100% - 2 * mx
      place(top + left, rect(width: 100%, height: 100%, fill: hatch-ivory, stroke: none))
      // Header band, full bleed, orange rule on the content side
      place(top + left, rect(width: 100%, height: band-top, fill: band, stroke: none))
      place(top + left, rect(width: 100%, height: band-top, fill: hatch-band, stroke: none))
      place(top + left, dy: band-top, rect(width: 100%, height: 2.5pt, fill: orange, stroke: none))
      place(top + left, dx: mx, block(width: inner-w, height: band-top, align(horizon, grid(
        columns: (1fr, auto),
        column-gutter: 10pt,
        align: (left + horizon, right + horizon),
        mono-label(size: 7pt, fill: band-muted)[#title],
        text(font: mono-font, size: 8pt, fill: band-accent)[#counter(page).display()],
      ))))
      // Footer band
      place(bottom + left, rect(width: 100%, height: band-bottom, fill: band, stroke: none))
      place(bottom + left, rect(width: 100%, height: band-bottom, fill: hatch-band, stroke: none))
      place(bottom + left, dy: -band-bottom, rect(width: 100%, height: 2.5pt, fill: orange, stroke: none))
      place(bottom + left, dx: mx, block(width: inner-w, height: band-bottom, align(horizon, grid(
        columns: (auto, 1fr, auto),
        column-gutter: 8pt,
        align: (left + horizon, left + horizon, right + horizon),
        fb-mark(size: 11pt, dot: band-text),
        mono-label(size: 6.5pt, fill: band-muted)[#author · cc.bruniaux.com],
        mono-label(size: 6.5pt, fill: band-muted)[v#wp-version · Guide v#version#if date != none [ · #date]],
      ))))
    },
    numbering: "1",
  )

  counter(page).update(1)

  set par(justify: false, leading: 0.72em, spacing: 1.05em)

  // ==========================================
  // HEADINGS
  // ==========================================

  set heading(numbering: sectionnumbering)

  // H1: chapter, "01" in orange then the title, rule below
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    let num = if it.numbering != none {
      let n = counter(heading).get().first()
      if n < 10 { "0" + str(n) } else { str(n) }
    } else { none }
    v(0.3em)
    block(below: 0.4em, breakable: false)[
      #par(leading: 12pt, justify: false)[
        #if num != none [#display(30pt, fill: orange)[#num]#h(10pt)]#display(30pt)[#it.body]
      ]
    ]
    line(length: 100%, stroke: 0.6pt + ink)
    v(0.7em)
  }

  // H2: section, number in accent
  show heading.where(level: 2): it => {
    v(1.1em)
    block(below: 0.6em, breakable: false, sticky: true)[
      #par(leading: 8pt, justify: false)[
        #if it.numbering != none [#display(19pt, fill: accent)[#counter(heading).display(it.numbering)]#h(8pt)]#display(19pt)[#it.body]
      ]
    ]
  }

  show heading.where(level: 3): it => {
    v(0.8em)
    block(below: 0.5em, breakable: false, sticky: true)[
      #text(font: sans-font, weight: 600, size: 12pt, fill: ink)[#it.body]
    ]
  }

  show heading.where(level: 4): it => {
    v(0.6em)
    block(below: 0.4em, breakable: false, sticky: true)[
      #text(font: sans-font, weight: 600, size: 10.5pt, fill: ink2)[#it.body]
    ]
  }

  // ==========================================
  // LISTS: editorial brick bullet
  // ==========================================

  set list(
    marker: (
      box(width: 0.42em, height: 0.42em, fill: orange, baseline: -0.14em),
      box(width: 0.38em, height: 0.38em, stroke: 0.8pt + accent, baseline: -0.14em),
      text(fill: muted)[–],
    ),
    indent: 0.2em,
    body-indent: 0.7em,
    spacing: 0.75em,
  )
  set enum(
    numbering: n => text(font: mono-font, size: 0.88em, fill: accent)[#n.],
    indent: 0.1em,
    body-indent: 0.6em,
    spacing: 0.75em,
  )

  // Task-list boxes: the brand fonts have no ballot-box glyph
  show "\u{2610}": box(width: 0.8em, height: 0.8em, stroke: 0.7pt + muted, radius: 1.5pt, baseline: 0.1em)
  show "\u{2612}": box(width: 0.8em, height: 0.8em, fill: accent, radius: 1.5pt, baseline: 0.1em)

  // Emoji and geometric symbols missing from IBM Plex: drawn shapes or Plex glyphs,
  // so that only the four brand fonts are embedded (no colour emoji, no fallback font).
  // The sources keep their characters; this changes the rendering only.
  let brick(c: orange) = box(width: 0.5em, height: 0.5em, fill: c, baseline: -0.02em)
  let dot(c) = box(baseline: -0.02em, circle(radius: 0.3em, fill: c))
  show "\u{FE0F}": none
  show "✅": text(fill: accent)[✓]
  show "⚠": text(weight: 600, fill: orange)[!]
  show "📖": brick()
  show "📋": brick()
  show "🔍": brick()
  show "🤖": brick()
  show "⭐": brick()
  show "⏸": brick(c: muted)
  show "💡": box(baseline: -0.02em, circle(radius: 0.3em, stroke: 1pt + orange))
  show "🔴": dot(rgb("#b91c1c"))
  show "🟡": dot(rgb("#d4a017"))
  show "🟢": dot(rgb("#15803d"))
  show "🟣": dot(rgb("#7e22ce"))
  // Full-guide additions: the other pictographs of the guide become bricks
  show regex("[⚡📌📊🔄🎯🎨🔨🛡🆕🧩🐢🕐🌐🌍📚🔗✨🐛📝🔧📢🔒]"): brick()
  show "🟠": dot(orange)
  show "⚫": dot(ink)
  show "☠": brick(c: rgb("#b91c1c"))
  show "⎇": brick(c: muted)
  show "✗": "×"
  show "●": dot(ink)
  // Code diagrams: keep one monospace cell per symbol
  show "□": box(width: 0.6em, align(center, box(width: 0.48em, height: 0.48em, stroke: 0.7pt + muted, baseline: -0.02em)))
  show "▼": "↓"
  show "►": "→"
  show "◄": "←"

  // ==========================================
  // CODE
  // ==========================================

  // Quarto's preamble gives raw blocks a grey luma(230) box; the brand card replaces it
  show raw.where(block: true): set block(fill: none, inset: 0pt, radius: 0pt, stroke: none)
  show raw.where(block: true): it => {
    set text(size: 8.6pt, font: mono-font)
    set par(justify: false, leading: 0.6em)
    block(
      fill: card,
      inset: (x: 1em, y: 0.9em),
      radius: 2pt,
      stroke: (left: 2.5pt + orange, rest: 0.5pt + line-c),
      width: 100%,
      breakable: true,
      it,
    )
  }

  show raw.where(block: false): it => box(
    fill: tert,
    inset: (x: 3pt, y: 0pt),
    outset: (y: 2.5pt),
    radius: 2pt,
    text(size: 0.88em, font: mono-font, fill: ink, it),
  )

  // ==========================================
  // QUOTES (used for "En 5 lignes" summaries)
  // ==========================================

  show quote.where(block: true): it => block(
    fill: tert,
    inset: (x: 14pt, y: 11pt),
    stroke: (left: 3pt + orange),
    width: 100%,
    above: 1.2em,
    below: 1.2em,
    it.body,
  )

  // ==========================================
  // TABLES
  // ==========================================

  set table(
    stroke: (x, y) => (
      top: if y == 0 { 1.2pt + ink } else { 0.5pt + line-c },
      bottom: if y == 0 { 0.8pt + ink } else { 0.5pt + line-c },
    ),
    fill: (x, y) => if y == 0 { tert } else if calc.odd(y) { card } else { bg },
    inset: (x: 8pt, y: 7pt),
  )
  show table: set text(size: 9.3pt)
  show table: set par(justify: false, leading: 0.6em)
  show table: it => block(breakable: true, it)
  show table.cell.where(y: 0): set text(weight: 600, fill: ink)
  // A row never splits across pages (a lone half-row under a repeated header)
  set table.cell(breakable: false)

  // ==========================================
  // LINKS, EMPHASIS, RULES
  // ==========================================

  show link: it => context {
    let c = if on-band.get() { band-accent } else { accent }
    set text(fill: c, hyphenate: false)
    underline(offset: 2pt, stroke: 0.5pt + c, it)
  }

  show strong: set text(fill: ink, weight: 600)
  show emph: set text(fill: ink2)

  show line: it => {
    if it.length == 100% { it } else {
      v(0.8em)
      align(left)[#box(width: 18%, height: 2pt, fill: orange)]
      v(0.8em)
    }
  }

  // ==========================================
  // ABOUT THE AUTHOR (first inner page, before the contents)
  // ==========================================

  about-author(lang)
  pagebreak()

  // ==========================================
  // TABLE OF CONTENTS
  // ==========================================

  if toc {
    display(30pt)[#toc_title]
    v(-0.2em)
    line(length: 100%, stroke: 0.6pt + ink)
    v(1em)
    show outline.entry.where(level: 1): it => {
      v(0.55em, weak: true)
      text(weight: 600, fill: ink)[#it]
    }
    outline(title: none, depth: toc_depth, indent: 1.4em)
    pagebreak()
  }

  // ==========================================
  // CONTENT
  // ==========================================

  if cols == 1 { doc } else { columns(cols, doc) }
}
