#import "titlepage.typ": titlepage

#let dissertation(cfg, body) = {
  set document(
    title: cfg.title,
    author: cfg.author.name,
  )

  set text(
    font: ("Gentium", "Libertinus Serif"),
    size: 12pt,
    lang: cfg.at("lang", default: "en"),
    region: cfg.at("region", default: "US"),
  )

  // Title page (unnumbered)
  titlepage(cfg)

  // Main document page geometry and centered bottom page numbering
  set page(
    paper: "a4",
    margin: (inside: 3.5cm, outside: 2.5cm, top: 2.5cm, bottom: 2.5cm),
    numbering: "1",
    number-align: center,
  )

  set par(
    justify: true,
    leading: 0.8em,
    spacing: 0.8em,
    first-line-indent: 1.5em,
  )

  // Chapter and section headings
  set heading(numbering: "1.1")

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    v(1.2em)
    text(size: 19pt, weight: "bold")[#it]
    v(0.8em)
  }

  show heading.where(level: 2): it => {
    set par(first-line-indent: 0pt, justify: false)
    v(1em, weak: true)
    text(size: 14pt, weight: "bold")[#it]
    v(0.5em, weak: true)
  }

  show heading.where(level: 3): it => {
    set par(first-line-indent: 0pt, justify: false)
    v(0.8em, weak: true)
    text(size: 12pt, weight: "bold")[#it]
    v(0.4em, weak: true)
  }

  // Inline and block code styling
  show raw.where(block: false): it => box(
    fill: luma(242),
    inset: (x: 3pt, y: 0pt),
    outset: (y: 2.5pt),
    radius: 2pt,
    text(font: "DejaVu Sans Mono", size: 9.5pt, it),
  )

  show raw.where(block: true): it => {
    set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
    block(
      width: 100%,
      fill: luma(246),
      stroke: 0.5pt + luma(215),
      inset: 10pt,
      radius: 3pt,
      text(font: "DejaVu Sans Mono", size: 9pt, it),
    )
  }

  // Figures and tables
  show figure.caption: it => text(size: 10pt, fill: luma(70), it)

  // Table of Contents
  {
    set par(first-line-indent: 0pt, justify: false, leading: 0.65em)
    outline(
      title: [Table of Contents],
      indent: auto,
      depth: 3,
    )
  }

  // Body chapters
  body
}
