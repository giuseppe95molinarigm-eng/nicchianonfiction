// ─────────────────────────────────────────────────────────────
//  SEAT OF THE CRIME — book design system
// ─────────────────────────────────────────────────────────────

// Trim 6 × 9 in, KDP bleed: +0.125 in on the outside edge, top and bottom.
#let bleed = 0.125in
#let page-w = 6in + bleed
#let page-h = 9in + 2 * bleed
#let m-inside = 0.75in
#let m-outside = 0.55in + bleed
#let m-top = 0.62in + bleed
#let m-bottom = 0.78in + bleed

#let ink = rgb("#111111")
#let gray-1 = luma(35%)
#let gray-2 = luma(55%)
#let gray-3 = luma(80%)
#let gray-4 = luma(92%)

#let f-display = "Anton"
#let f-label = "Bebas Neue"
#let f-body = "Crimson Text"
#let f-mono = "Courier Prime"
#let f-stamp = "Special Elite"

#let style = state("style", "A")
#let current-case = state("current-case", none)
#let footer-on = state("footer-on", true)
#let footer-label = state("footer-label", "")

// Markup strings from YAML → Typst content (escape Typst specials).
#let md(s) = {
  if s == none { return [] }
  let t = str(s).replace("\\", "\\\\").replace("$", "\\$").replace("#", "\\#").replace("@", "\\@").replace("<", "\\<").replace("*", "\\*").replace("`", "\\`")
  eval(t, mode: "markup")
}

// ── Toilet-paper roll icon ───────────────────────────────────
#let roll-svg(fill, stroke, hole) = {
  let s = "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 44 34'>"
  s += "<path d='M9 3 H33 A6 11 0 0 1 33 25 H9 Z' fill='" + fill + "' stroke='" + stroke + "' stroke-width='1.6' stroke-linejoin='round'/>"
  s += "<path d='M22 25 H33 A6 11 0 0 0 38 20.5 L38 30.5 Q35 32.5 32 30.5 Q29 28.5 26 30.5 Q24 31.8 22 30.5 Z' fill='" + fill + "' stroke='" + stroke + "' stroke-width='1.6' stroke-linejoin='round'/>"
  s += "<ellipse cx='9' cy='14' rx='6' ry='11' fill='" + fill + "' stroke='" + stroke + "' stroke-width='1.6'/>"
  s += "<ellipse cx='9' cy='14' rx='2.3' ry='4.4' fill='" + hole + "' stroke='" + stroke + "' stroke-width='1.2'/>"
  s += "</svg>"
  bytes(s)
}
#let roll(h: 12pt, on: true, dark: false) = {
  let svg = if dark {
    if on { roll-svg("#ffffff", "#111111", "#111111") } else { roll-svg("none", "#777777", "none") }
  } else {
    if on { roll-svg("#ffffff", "#111111", "#111111") } else { roll-svg("none", "#bbbbbb", "none") }
  }
  box(image(svg, format: "svg", height: h))
}
#let rolls(n, total: 3, h: 12pt, dark: false, gap: 3pt) = {
  let items = range(calc.max(n, total)).map(i => roll(h: h, on: i < n, dark: dark))
  box(stack(dir: ltr, spacing: gap, ..items))
}
#let level-name(n) = if n == 1 { "Quick Visit" } else if n == 2 { "Settle In" } else if n == 3 { "Cancel Your Plans" } else { "Legs Officially Asleep" }

// ── Small helpers ────────────────────────────────────────────
#let tag(t, size: 10pt, fill: ink, tracking: 0.06em) = text(font: f-label, size: size, fill: fill, tracking: tracking, t)
#let mono(t, size: 8.5pt, fill: ink) = text(font: f-mono, size: size, fill: fill, t)
#let checkbox(t) = box[#box(width: 8pt, height: 8pt, stroke: 0.8pt + ink, baseline: 1pt) #h(3pt) #tag(t, size: 10pt)]

#let ruled-lines(gap: 21pt, color: gray-3) = tiling(size: (20pt, gap))[
  #place(bottom, line(length: 20pt, stroke: 0.5pt + color))
]

// Black band bleeding off the top and the outside edge.
#let bleed-band(height, fill: ink) = context {
  let even = calc.even(here().page())
  let lm = if even { m-outside } else { m-inside }
  place(top + left, dx: -lm, dy: -m-top, float: false,
    block(width: page-w, height: height + m-top, fill: fill))
}

#let hint-flip(c) = align(center, rotate(180deg, reflow: true,
  block(width: 100%, inset: (y: 2pt))[
    #set par(justify: false)
    #tag("HINT", size: 9pt, fill: gray-1) #h(4pt) #text(font: f-body, size: 9.5pt, style: "italic", fill: gray-1, md(c.hint))
  ]))

#let verdict-row = {
  set align(center)
  checkbox("SOLVED IT") + h(14pt) + checkbox("PEEKED") + h(14pt) + checkbox("SOMEONE KNOCKED")
}

// ── Evidence blocks ──────────────────────────────────────────
#let statement-A(s) = block(width: 100%, breakable: false, inset: (left: 9pt, y: 1pt), stroke: (left: 2.2pt + ink), spacing: 9pt)[
  #tag(upper(s.name), size: 12.5pt)
  #if "role" in s and s.role != none { h(4pt); mono(upper(s.role), size: 7pt, fill: gray-1) }
  #v(-6pt)
  #text(size: 10.5pt)["#md(s.says)"]
  #if "note" in s and s.note != none {
    v(-5pt)
    block(text(font: f-mono, size: 8pt, fill: gray-1)[» #md(s.note)])
  }
]

#let statement-B(s) = block(width: 100%, breakable: false, spacing: 8pt)[
  #block(width: 100%, inset: (x: 5pt, y: 3pt), fill: gray-4, stroke: (bottom: 0.6pt + ink))[
    #mono("STATEMENT OF:", size: 7pt, fill: gray-1) #h(3pt) #text(font: f-mono, weight: "bold", size: 8.6pt, upper(s.name))
    #if "role" in s and s.role != none { h(1fr); mono(upper(s.role), size: 6.8pt, fill: gray-1) }
  ]
  #v(-4pt)
  #block(inset: (x: 5pt))[
    #text(size: 10.5pt)["#md(s.says)"]
    #if "note" in s and s.note != none {
      v(-5pt)
      text(font: f-mono, size: 7.6pt, fill: gray-1)[#text(weight: "bold")[OFFICER'S NOTE:] #md(s.note)]
    }
  ]
]

#let statement-C(s, i) = block(width: 100%, breakable: false, spacing: 9pt)[
  #grid(columns: (26pt, 1fr), column-gutter: 8pt,
    block(width: 26pt, height: 26pt, fill: ink, align(center + horizon, text(font: f-display, size: 15pt, fill: white, str(i + 1)))),
    [
      #text(font: f-display, size: 13pt, upper(s.name))
      #if "role" in s and s.role != none { h(3pt); tag(upper(s.role), size: 9pt, fill: gray-1) }
      #v(-6pt)
      #text(size: 10.5pt)["#md(s.says)"]
      #if "note" in s and s.note != none {
        v(-5pt)
        text(font: f-mono, size: 8pt, fill: gray-1)[» #md(s.note)]
      }
    ])
]

#let section-head(t) = context {
  let st = style.get()
  if st == "A" {
    block(spacing: 8pt)[#tag(t, size: 13pt, tracking: 0.12em) #box(width: 1fr, baseline: -3pt, line(length: 100%, stroke: 0.6pt + ink))]
  } else if st == "B" {
    block(spacing: 8pt)[#text(font: f-mono, weight: "bold", size: 9pt, tracking: 0.08em, upper(t)) #box(width: 1fr, baseline: -2.5pt, line(length: 100%, stroke: (paint: ink, thickness: 0.6pt, dash: "dashed")))]
  } else {
    block(spacing: 8pt, align(center)[#box(width: 1fr, baseline: -3pt, line(length: 100%, stroke: 1.4pt + ink)) #h(6pt) #text(font: f-display, size: 13pt, tracking: 0.08em, t) #h(6pt) #box(width: 1fr, baseline: -3pt, line(length: 100%, stroke: 1.4pt + ink))])
  }
}

#let render-table(e) = {
  if "title" in e { section-head(upper(e.title)) }
  let ncol = e.header.len()
  set par(justify: false)
  table(
    columns: if ncol == 2 { (1fr, 1fr) } else if ncol == 3 { (auto, 1fr, 1.6fr) } else if ncol == 4 { (1.25fr, auto, auto, 1.7fr) } else { (1.9fr, auto, auto, auto, 1.5fr) },
    stroke: (x, y) => (bottom: if y == 0 { 1pt + ink } else { 0.4pt + gray-3 }),
    inset: (x: 4pt, y: if ncol >= 3 and e.rows.flatten().any(c => c == " ") { 8.5pt } else { 4.2pt }),
    align: left + horizon,
    fill: (x, y) => if y == 0 { ink } else if calc.even(y) { gray-4 } else { none },
    ..e.header.map(h => text(font: f-label, size: 10.5pt, fill: white, tracking: 0.06em, upper(h))),
    ..e.rows.flatten().map(c => text(font: f-mono, size: 8.4pt, hyphenate: false, md(c))),
  )
}

#let render-note(e) = {
  block(width: 100%, breakable: false, inset: 12pt, stroke: (paint: ink, thickness: 1pt, dash: "loosely-dashed"), radius: 2pt, spacing: 12pt)[
    #tag(upper(e.at("title", default: "The note")), size: 10pt, fill: gray-1)
    #v(-2pt)
    #set par(justify: false, leading: 0.9em)
    #text(font: f-mono, size: 12.5pt, weight: "bold", tracking: 0.04em, e.text)
  ]
}

#let render-texts(e) = {
  section-head("GROUP CHAT, SELECTED MESSAGES")
  for it in e.items {
    block(breakable: false, spacing: 9pt)[
      #tag(upper(it.name), size: 11.5pt)
      #v(-5pt)
      #for m in it.msgs {
        block(spacing: 4pt, inset: (x: 8pt, y: 5pt), radius: 7pt, fill: gray-4, stroke: 0.4pt + gray-3, text(size: 10.2pt, md(m)))
      }
    ]
  }
}

#let render-poem(e) = {
  block(width: 100%, inset: (x: 16pt, y: 12pt), stroke: (left: 1pt + ink, right: 1pt + ink), spacing: 12pt)[
    #tag(upper(e.title), size: 10pt, fill: gray-1)
    #v(-2pt)
    #set par(justify: false, leading: 0.62em)
    #for l in e.lines { block(spacing: 5.5pt, text(size: 11.5pt, style: "italic", l)) }
  ]
}

#let render-alphabet() = {
  let letters = "ABCDEFGHIJKLMNOPQRSTUVWXYZ".clusters()
  block(spacing: 10pt, align(center, grid(columns: 13, column-gutter: 0pt, row-gutter: 0pt,
    ..letters.map(l => box(width: 17pt, height: 17pt, stroke: 0.4pt + gray-2, align(center + horizon, text(font: f-mono, weight: "bold", size: 9pt, l))))
  )))
}

#let render-keyboard() = {
  let rows = ("QWERTYUIOP", "ASDFGHJKL", "ZXCVBNM")
  let key(l) = box(width: 19pt, height: 19pt, radius: 2.5pt, stroke: 0.7pt + ink, fill: white, align(center + horizon, text(font: f-mono, weight: "bold", size: 9.5pt, l)))
  block(spacing: 10pt, align(center, stack(spacing: 3pt,
    ..rows.enumerate().map(((i, r)) => box(inset: (left: i * 9pt), stack(dir: ltr, spacing: 3pt, ..r.clusters().map(key))))
  )))
}

#let render-keypad() = {
  let keys = (("1", ""), ("2", "ABC"), ("3", "DEF"), ("4", "GHI"), ("5", "JKL"), ("6", "MNO"), ("7", "PQRS"), ("8", "TUV"), ("9", "WXYZ"), ("*", ""), ("0", ""), ("#", ""))
  block(spacing: 10pt, align(center, grid(columns: 3, column-gutter: 5pt, row-gutter: 5pt,
    ..keys.map(((n, l)) => box(width: 44pt, height: 28pt, radius: 4pt, stroke: 0.8pt + ink, align(center + horizon, stack(spacing: 2pt,
      text(font: f-display, size: 12pt, n), text(font: f-mono, size: 6.5pt, weight: "bold", if l == "" { " " } else { l })))))
  )))
}

// Logic grid for 3 categories (people × A, people × B, B × A)
#let render-grid(e) = {
  let ppl = e.people
  let A = e.cats.at(0)
  let B = e.cats.at(1)
  let n = ppl.len()
  let cell = if n <= 3 { 22pt } else if n == 4 { 20pt } else { 17pt }
  let head-h = if n <= 4 { 62pt } else { 70pt }
  let lab-w = if n <= 4 { 70pt } else { 64pt }
  let vhead(t) = box(height: head-h, width: cell, align(center + bottom, rotate(-90deg, reflow: true, text(font: f-mono, size: if t.len() <= 2 { 9.5pt } else { 7.6pt }, weight: "bold", t))))
  let hlab(t) = box(width: lab-w, height: cell, align(right + horizon, pad(right: 4pt, text(font: f-mono, size: 7.6pt, weight: "bold", t))))
  let empty = box(width: cell, height: cell, stroke: 0.5pt + ink)
  let catlab-top(t) = box(width: n * cell, align(center, tag(upper(t), size: 10pt)))
  let catlab-side(t) = box(height: n * cell, width: 14pt, align(center + horizon, rotate(-90deg, reflow: true, tag(upper(t), size: 10pt))))
  let block-of(k) = box(stroke: 1.4pt + ink, grid(columns: n, ..range(n * n).map(_ => empty)))
  align(center, grid(
    columns: (14pt, lab-w, n * cell, n * cell),
    rows: (auto, head-h, n * cell, n * cell),
    column-gutter: 0pt, row-gutter: 0pt,
    [], [], catlab-top(A.name), catlab-top(B.name),
    [], [], stack(dir: ltr, ..A.values.map(vhead)), stack(dir: ltr, ..B.values.map(vhead)),
    catlab-side("Who"), stack(..ppl.map(hlab)), block-of(0), block-of(1),
    catlab-side(B.name), stack(..B.values.map(hlab)), block-of(2), [],
  ))
}

#let render-seating(e) = {
  let r = 62pt
  let seat(i, lbl) = {
    let ang = 90deg - (i - 1) * 60deg
    let x = calc.cos(ang) * (r + 22pt)
    let y = -calc.sin(ang) * (r + 22pt)
    place(center + horizon, dx: x, dy: y, box(width: 40pt, height: 26pt, radius: 4pt, stroke: 0.9pt + ink, fill: white, align(center + horizon, stack(spacing: 2pt, text(font: f-display, size: 12pt, str(i)), text(font: f-mono, size: 6pt, lbl)))))
  }
  align(center, box(width: 240pt, height: 228pt, {
    place(center + horizon, circle(radius: r, stroke: 1.4pt + ink, fill: gray-4))
    place(center + horizon, tag("TABLE", size: 12pt, fill: gray-2))
    for i in range(1, 7) { seat(i, if i == 1 { "HOSTESS" } else { "" }) }
    place(bottom + center, dy: 4pt, box(fill: ink, inset: (x: 10pt, y: 3pt), text(font: f-label, size: 9pt, fill: white, tracking: 0.15em)[SIDEBOARD]))
  }))
}

#let render-clues(c) = {
  section-head("THE CLUES")
  set par(justify: false)
  for (i, cl) in c.clues.enumerate() {
    block(spacing: 7pt, grid(columns: (18pt, 1fr), column-gutter: 4pt,
      box(width: 16pt, height: 16pt, fill: ink, radius: 8pt, align(center + horizon, text(font: f-label, size: 11pt, fill: white, str(i + 1)))),
      text(size: 11pt, md(cl))))
  }
}

#let render-evidence(c) = context {
  let st = style.get()
  for e in c.at("evidence", default: ()) {
    if e.type == "statements" {
      section-head(if st == "B" { "Witness statements" } else if st == "C" { "THE USUAL SUSPECTS" } else { "THE STATEMENTS" })
      for (i, s) in e.items.enumerate() {
        if st == "A" { statement-A(s) } else if st == "B" { statement-B(s) } else { statement-C(s, i) }
      }
    } else if e.type == "table" { render-table(e) }
    else if e.type == "note" { render-note(e) }
    else if e.type == "texts" { render-texts(e) }
    else if e.type == "poem" { render-poem(e) }
    else if e.type == "alphabet" { render-alphabet() }
    else if e.type == "keyboard" { render-keyboard() }
    else if e.type == "keypad" { render-keypad() }
    else if e.type == "grid" { section-head("THE GRID"); render-grid(e) }
    else if e.type == "seating" { section-head("THE SEATING PLAN"); render-seating(e); v(14pt) }
  }
}

// ── Question + verdict area ──────────────────────────────────
#let question-box(c) = context {
  let st = style.get()
  if st == "A" {
    block(width: 100%, fill: ink, inset: (x: 11pt, y: 9pt), spacing: 10pt, breakable: false)[
      #tag("THE QUESTION", size: 10pt, fill: gray-3, tracking: 0.14em)
      #v(-6pt)
      #text(size: 12.5pt, fill: white, weight: "semibold", md(c.question))
    ]
  } else if st == "B" {
    block(width: 100%, stroke: 1.6pt + ink, inset: 2pt, spacing: 10pt, breakable: false,
      block(width: 100%, stroke: 0.6pt + ink, inset: (x: 9pt, y: 8pt))[
        #text(font: f-mono, weight: "bold", size: 8pt, tracking: 0.1em)[QUESTION FOR THE DETECTIVE]
        #v(-5pt)
        #text(size: 12.5pt, weight: "semibold", md(c.question))
      ])
  } else {
    block(width: 100%, stroke: (top: 2.5pt + ink, bottom: 2.5pt + ink), inset: (y: 8pt), spacing: 10pt, breakable: false, align(center)[
      #text(font: f-display, size: 12pt, tracking: 0.1em)[CAN YOU CRACK IT?]
      #v(-6pt)
      #text(size: 12.5pt, style: "italic", md(c.question))
    ])
  }
}

#let verdict-area(min: 60pt) = context {
  let st = style.get()
  let head = if st == "B" { text(font: f-mono, weight: "bold", size: 8pt, tracking: 0.1em)[DETECTIVE'S CONCLUSION] } else { tag("YOUR VERDICT", size: 11pt, tracking: 0.12em) }
  block(width: 100%, height: 1fr, spacing: 6pt)[
    #head
    #v(-4pt)
    #block(width: 100%, height: 1fr, fill: ruled-lines())
  ]
}

// ── Case headers (page 1) ────────────────────────────────────
#let case-number(n) = if n < 10 { "0" + str(n) } else { str(n) }

#let header-A(c, rl) = {
  bleed-band(1.32in)
  block(height: 1.32in, width: 100%, inset: (top: 0pt), spacing: 0pt, {
    grid(columns: (1fr, auto), align: (left + top, right + top),
      [#tag("CASE FILE", size: 12pt, fill: gray-3, tracking: 0.3em)
       #v(-14pt)
       #text(font: f-display, size: 46pt, fill: white, top-edge: "cap-height", bottom-edge: "baseline")[No. #case-number(c.n)]],
      [#v(4pt)
       #rolls(rl, h: 15pt, dark: true, total: calc.max(rl, 3))
       #v(-6pt)
       #tag(upper(level-name(rl)), size: 10pt, fill: gray-3, tracking: 0.14em)])
  })
  v(12pt)
  block(spacing: 5pt, text(font: f-display, size: 25pt, hyphenate: false, upper(c.title)))
  block(spacing: 12pt, mono(upper(c.location) + "  ·  " + upper(c.time), size: 7.8pt, fill: gray-1))
  line(length: 100%, stroke: 0.6pt + ink)
  v(4pt)
}

#let header-B(c, rl) = {
  // police form
  block(width: 100%, spacing: 0pt, stroke: 1.2pt + ink, {
    block(width: 100%, fill: ink, inset: (x: 8pt, y: 5pt), spacing: 0pt, grid(columns: (1fr, auto), align: horizon,
      text(font: f-mono, weight: "bold", size: 8pt, fill: white, tracking: 0.12em)[PORCELAIN FALLS P.D. · INCIDENT REPORT],
      text(font: f-mono, weight: "bold", size: 8pt, fill: white)[FORM 2-B]))
    let fld(l, v) = block(width: 100%, inset: (x: 6pt, y: 4pt), spacing: 0pt)[#set par(justify: false); #mono(l, size: 6.4pt, fill: gray-1)\ #v]
    grid(columns: (1fr, 1fr), stroke: 0.6pt + ink,
      fld("CASE NO.", text(font: f-display, size: 20pt, case-number(c.n))),
      fld("DIFFICULTY", [#v(1pt)#rolls(rl, h: 14pt, total: calc.max(rl, 3)) #h(4pt) #mono(upper(level-name(rl)), size: 7pt)]),
      fld("LOCATION", mono(c.location, size: 8.4pt)),
      fld("TIME OF INCIDENT", mono(c.time, size: 8.4pt)),
    )
  })
  v(16pt)
  block(spacing: 6pt, width: 100%, {
    set par(justify: false)
    text(font: f-stamp, size: 23pt, hyphenate: false, c.title)
    place(right + horizon, dx: 4pt, dy: 2pt, rotate(-8deg, box(stroke: 1.6pt + gray-2, inset: (x: 6pt, y: 3pt), radius: 2pt, text(font: f-stamp, size: 12pt, fill: gray-2, tracking: 0.1em)[OPEN CASE])))
  })
  v(10pt)
}

#let tape(w, txt: "CRIME SCENE · DO NOT FLUSH · ", h: 16pt) = block(width: w, height: h, fill: tiling(size: (14pt, 14pt))[
    #place(rect(width: 14pt, height: 14pt, fill: gray-3))
    #place(line(start: (0pt, 14pt), end: (14pt, 0pt), stroke: 3.2pt + gray-2))
  ], stroke: (top: 0.8pt + ink, bottom: 0.8pt + ink),
  align(center + horizon, box(fill: white, inset: (x: 5pt, y: 1.5pt), text(font: f-label, size: 10pt, tracking: 0.2em, fill: ink, txt.trim(" · ").trim()))))

#let header-C(c, rl) = context {
  let even = calc.even(here().page())
  let lm = if even { m-outside } else { m-inside }
  place(top + left, dx: -lm - 10pt, dy: -m-top + 0.56in, rotate(-3deg, tape(page-w + 20pt, txt: "CRIME SCENE  ·  DO NOT FLUSH", h: 18pt)))
  v(0.52in)
  align(center)[
    #rolls(rl, h: 13pt, total: calc.max(rl, 3))
    #v(-4pt)
    #v(-2pt)
    #tag("CASE No. " + case-number(c.n) + "  ·  " + upper(level-name(rl)), size: 11pt, tracking: 0.2em, fill: gray-1)
    #v(-2pt)
    #block(spacing: 8pt, text(font: f-display, size: 27pt, hyphenate: false, upper(c.title)))
    #grid(columns: (1fr, auto, 1fr), column-gutter: 6pt, align: horizon,
      line(length: 100%, stroke: 0.5pt + ink), mono(upper(c.location) + "  ·  " + upper(c.time), size: 7.2pt, fill: gray-1), line(length: 100%, stroke: 0.5pt + ink))
  ]
  v(6pt)
}

#let notes-fill() = context {
  let st = style.get()
  block(width: 100%, height: 1fr, spacing: 8pt)[
    #if st == "B" { text(font: f-mono, weight: "bold", size: 8pt, tracking: 0.1em)[INVESTIGATOR'S NOTES] } else { tag("DETECTIVE'S NOTES", size: 10.5pt, tracking: 0.12em, fill: gray-1) }
    #v(-4pt)
    #block(width: 100%, height: 1fr, fill: ruled-lines())
  ]
}

#let stamp-open() = place(top + right, dx: 6pt, dy: 52pt, rotate(12deg, box(stroke: 2pt + gray-2, inset: (x: 7pt, y: 4pt), radius: 3pt, text(font: f-stamp, size: 15pt, fill: gray-2, tracking: 0.1em)[OPEN CASE])))

// ── The two-page case spread ─────────────────────────────────
#let case-spread(c, rl) = {
  pagebreak(to: "even", weak: true)
  current-case.update(c)
  [#metadata(c.n) #label("case-" + str(c.n))]
  context {
    let st = style.get()
    if st == "A" { header-A(c, rl) } else if st == "B" { header-B(c, rl) } else { header-C(c, rl) }
  }
  {
    set par(justify: true, leading: 0.6em, spacing: 0.85em, first-line-indent: 0em)
    set text(size: 11pt)
    md(c.intro)
  }
  if c.kind == "grid" or "clues" in c {
    v(4pt)
    render-clues(c)
  }
  v(8pt)
  notes-fill()
  pagebreak()
  // page 2
  render-evidence(c)
  v(4pt)
  question-box(c)
  verdict-area()
  v(4pt)
  verdict-row
  v(6pt)
  hint-flip(c)
  [#metadata(c.n) #label("case-end-" + str(c.n))]
}
