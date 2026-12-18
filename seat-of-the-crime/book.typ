// SEAT OF THE CRIME — interior, 6 × 9 in with bleed (KDP)
#import "lib.typ": *
#import "page.typ": book-setup

// ── Edit these before publishing ──
#let author = sys.inputs.at("author", default: "Ida Clue")
#let year = "2026"
#let isbn = sys.inputs.at("isbn", default: "978-3-6971-6480-4")
#let logo = sys.inputs.at("logo", default: "")

#show: book-setup
#style.update("C")
#set document(title: "Seat of the Crime", author: author)

#let p1 = yaml("content/part1.yaml")
#let p2 = yaml("content/part2.yaml")
#let p3 = yaml("content/part3.yaml")
#let all-cases = p1 + p2 + p3
#let flash = yaml("content/flash.yaml")
#let rolls-of(c) = c.at("rolls", default: if c.n <= 18 { 1 } else if c.n <= 36 { 2 } else { 3 })

#let page-of(lbl) = context { str(locate(label(lbl)).page()) }

// ── Full-bleed pages ─────────────────────────────────────────
#let art-page(file) = page(margin: 0pt, fill: ink, footer: none, header: none,
  image(file, width: 100%, height: 100%, fit: "cover"))

#let dark-page(body) = page(fill: ink, footer: none, header: none, {
  set text(fill: white)
  set par(justify: false)
  body
})

#let divider(part, name, n, tagline, range-text, art) = {
  current-case.update(none)
  art-page(art)
  dark-page({
    place(top + left, dx: -m-inside - 10pt, dy: 0.9in, rotate(-4deg, tape(page-w + 30pt, txt: "CRIME SCENE  ·  DO NOT FLUSH", h: 20pt)))
    v(2.3in)
    align(center)[
      #tag(part, size: 16pt, fill: gray-3, tracking: 0.45em)
      #v(-4pt)
      #text(font: f-display, size: 50pt, fill: white, hyphenate: false, upper(name))
      #v(-2pt)
      #rolls(n, total: 4, h: 26pt, dark: true, gap: 6pt)
      #v(14pt)
      #block(width: 78%, text(font: f-body, size: 14pt, style: "italic", fill: white, tagline))
      #v(16pt)
      #mono(range-text, size: 9pt, fill: gray-3)
    ]
  })
}

// ── Flash-case interlude (two facing pages) ──────────────────
#let flash-card(f) = block(width: 100%, breakable: false, spacing: 14pt, stroke: (top: 1.4pt + ink), inset: (top: 7pt))[
  #grid(columns: (auto, 1fr), column-gutter: 7pt, align: horizon,
    box(fill: ink, inset: (x: 5pt, y: 3pt), text(font: f-display, size: 11pt, fill: white, f.id)),
    text(font: f-display, size: 14pt, upper(f.title)))
  #v(-2pt)
  #text(size: 11pt, md(f.text))
  #v(-2pt)
  #grid(columns: (auto, 1fr), column-gutter: 6pt, align: bottom, tag("YOUR ANSWER", size: 9.5pt, fill: gray-1), line(length: 100%, stroke: 0.5pt + gray-2))
  #v(2pt)
  #line(length: 100%, stroke: 0.5pt + gray-2)
]
#let interlude(k, items) = {
  pagebreak(to: "even", weak: true)
  current-case.update(none)
  [#metadata(k) #label("coffee-" + str(k))]
  footer-label.update("COFFEE BREAK No. " + str(k) + "  ·  FLASH CASES")
  align(center)[
    #tag("COFFEE BREAK No. " + str(k), size: 12pt, tracking: 0.35em, fill: gray-1)
    #v(-8pt)
    #text(font: f-display, size: 30pt)[FLASH CASES]
    #v(-8pt)
    #text(size: 11.5pt, style: "italic")[Six thirty-second mysteries. Solve each one before the hand dryer stops.]
  ]
  v(4pt)
  set par(justify: true, leading: 0.58em)
  for f in items.slice(0, 3) { flash-card(f) }
  v(1fr)
  align(center, mono("ANSWERS ON PAGE " , size: 8pt, fill: gray-1) + text(font: f-mono, size: 8pt, fill: gray-1, page-of("fa-" + str(k))))
  pagebreak()
  for f in items.slice(3, 6) { flash-card(f) }
  v(1fr)
  align(center, tape(100%, txt: "BACK TO WORK, DETECTIVE", h: 18pt))
}

// ═════════════════════════════════════════════════════════════
//  FRONT MATTER
// ═════════════════════════════════════════════════════════════
#footer-on.update(false)

// 1 — half title
#v(2.6in)
#align(center)[
  #text(font: f-display, size: 30pt)[SEAT OF THE CRIME]
  #v(-8pt)
  #rolls(3, h: 13pt)
]
#pagebreak()

// 2 — this case file belongs to
#v(0.6in)
#align(center)[
  #tag("PORCELAIN FALLS POLICE DEPARTMENT", size: 12pt, tracking: 0.3em, fill: gray-1)
  #v(-6pt)
  #text(font: f-display, size: 30pt)[THIS CASE FILE\ BELONGS TO]
]
#v(18pt)
#let fill-line(lbl) = block(spacing: 22pt, grid(columns: (auto, 1fr), column-gutter: 8pt, align: bottom,
  tag(lbl, size: 13pt, tracking: 0.1em), line(length: 100%, stroke: 0.7pt + ink)))
#fill-line("DETECTIVE")
#fill-line("BADGE No.")
#fill-line("ASSIGNED BY")
#v(14pt)
#tag("REASON FOR ASSIGNMENT", size: 13pt, tracking: 0.1em)
#v(-2pt)
#{
  set text(size: 12pt)
  let opt(t) = block(spacing: 11pt)[#box(width: 10pt, height: 10pt, stroke: 0.9pt + ink, baseline: 1pt) #h(6pt) #t]
  opt[You spend _way_ too long in there.]
  opt[You think you're smarter than everyone.]
  opt[You read the shampoo bottle. Twice.]
  opt[All of the above.]
}
#v(1fr)
#align(center, box(stroke: 2pt + gray-2, inset: (x: 10pt, y: 5pt), radius: 3pt, rotate(-0deg, text(font: f-stamp, size: 16pt, fill: gray-2, tracking: 0.12em)[CLASSIFIED · BATHROOM USE ONLY])))
#v(0.3in)
#pagebreak()

// 3 — title page
#v(0.2in)
#align(center)[
  #block(spacing: 0pt, {set par(leading: 0.25em); text(font: f-display, size: 46pt, hyphenate: false)[SEAT OF THE\ CRIME]})
  #v(8pt)
  #text(font: f-mono, size: 12pt)[Crack the Case Before Someone Knocks]
  #v(6pt)
  #image("art/title.jpg", width: 88%)
  #v(4pt)
  #tag("68 BITE-SIZED BATHROOM MYSTERIES", size: 14pt, tracking: 0.2em)
  #v(-6pt)
  #rolls(3, h: 14pt) #h(6pt) #tag("DIFFICULTY RATED IN TOILET PAPER ROLLS", size: 11pt, tracking: 0.12em, fill: gray-1)
]
#v(1fr)
#align(center, text(font: f-label, size: 15pt, tracking: 0.2em, upper(author)))
#v(0.2in)
#pagebreak()

// 4 — copyright (publisher's imprint page, from the distributor's template)
#v(1fr)
#{
  set text(size: 8.6pt, fill: ink, hyphenate: false)
  set par(justify: false, leading: 0.5em, spacing: 0.5em)
  let gap = v(0.7em)
  if logo != "" { block(spacing: 0.8em, image(logo, height: 0.42in)) }
  [Lucid Page Media \ (an imprint of Orbita Media GmbH) \ Ericusspitze 4 \ 20457 Hamburg \ Germany]
  gap
  [Website: https://lucidpagemedia.com \ Contact: contact\@lucidpagemedia.com]
  gap
  [*1st Edition* \ Copyright © #year #author]
  if isbn != "" { [ \ ISBN: #isbn] }
  gap
  [All rights reserved. No part of this publication may be reproduced, in whole or in part, without the publisher’s prior written permission.]
  gap
  [The cover image and the illustrations in this book were created using generative artificial intelligence. They are illustrative depictions and not photographic images.]
  gap
  [This is a work of fiction. Names, characters, places, plumbing fixtures and incidents are products of the author’s imagination or are used fictitiously. Any resemblance to actual persons, living or dead, or to actual bathroom incidents, is purely coincidental.]
  gap
  [No toilets were harmed in the making of this book. Several were mildly inconvenienced.]
}
#v(0.4in)
#pagebreak()

// 5 — memo from the chief
#footer-label.update("BRIEFING")
#box(width: 100%, stroke: (bottom: 1.4pt + ink), inset: (bottom: 8pt))[
  #tag("INTER-OFFICE MEMO  ·  PORCELAIN FALLS P.D.", size: 11pt, tracking: 0.2em, fill: gray-1)
  #v(-6pt)
  #text(font: f-display, size: 30pt)[WELCOME TO THE SQUAD]
  #v(-6pt)
  #grid(columns: (auto, 1fr), column-gutter: 8pt, row-gutter: 5pt,
    mono("TO:", size: 8.5pt), mono("The Detective holding this book", size: 8.5pt),
    mono("FROM:", size: 8.5pt), mono("Chief Moe Throneberry", size: 8.5pt),
    mono("RE:", size: 8.5pt), mono("Your new assignment (urgent, but take your time)", size: 8.5pt))
]
#v(6pt)
#{
  set par(justify: true, spacing: 0.95em)
  set text(size: 11.5pt)
  [Detective,

  Welcome to the squad. Porcelain Falls is a quiet town with a loud crime rate, and we need someone who can think on their feet. Or, as it turns out, on their seat.

  Inside this file are fifty cases, plus eighteen flash cases for when you're only passing through. Each case fits on two facing pages: the story on the left, the statements and evidence on the right. Read carefully. Every clue you need is right there on the page. Nothing is hidden elsewhere, and no lab coat is required. All it takes is your eyes, your brain and a little common sense about how the world works: what day comes after Tuesday, why you never leave a sandwich alone with a dog, that sort of thing.

  Write down your verdict. If you're stuck, turn the book upside down and read the hint printed upside down at the bottom of the page. Then check the solutions at the back, keep score in the Case Log and earn your rank.

  The cases get harder as you go, and they're rated in toilet paper rolls. Start with a Quick Visit. Work your way up to Cancel Your Plans. And one final case is waiting at the very end for those whose legs can take it.

  One last thing, Detective. If someone knocks, you are entitled to finish the paragraph.]
  v(10pt)
  align(right)[#text(font: f-stamp, size: 15pt)[Chief Moe Throneberry]\ #mono("P.S. Wash your hands.", size: 8.5pt, fill: gray-1)]
}
#pagebreak()

// 6 — the difficulty scale + anatomy
#align(center)[
  #tag("BEFORE YOU SIT DOWN", size: 12pt, tracking: 0.3em, fill: gray-1)
  #v(-8pt)
  #text(font: f-display, size: 30pt)[THE DIFFICULTY SCALE]
]
#v(4pt)
#let scale-row(n, name, desc) = block(spacing: 13pt, breakable: false, grid(columns: (1.25in, 1fr), column-gutter: 12pt, align: (left + horizon, left + horizon),
  rolls(n, total: 4, h: 15pt, gap: 2pt),
  [#text(font: f-display, size: 15pt, upper(name)) \ #text(size: 11pt, style: "italic", desc)]))
#scale-row(1, "Quick Visit", "In and out. Two minutes, tops. Cases 1 to 18.")
#scale-row(2, "Settle In", "Read every word, then read it again. Cases 19 to 36.")
#scale-row(3, "Cancel Your Plans", "Timetables, logic grids and cunning liars. Cases 37 to 49.")
#scale-row(4, "Legs Officially Asleep", "The final case. Pins and needles guaranteed. Case 50.")
#v(10pt)
#section-head("HOW A CASE WORKS")
#{
  set text(size: 11pt)
  set par(justify: false)
  let step(n, title, body) = block(spacing: 10pt, breakable: false, grid(columns: (22pt, 1fr), column-gutter: 8pt,
    box(width: 20pt, height: 20pt, fill: ink, radius: 10pt, align(center + horizon, text(font: f-label, size: 13pt, fill: white, str(n)))),
    [#text(font: f-display, size: 12pt, upper(title)) \ #body]))
  step(1, "The left page", [The case file: what happened, where and when. Clue-hunting starts here.])
  step(2, "The right page", [The suspects' statements, the evidence and the question you need to answer.])
  step(3, "Your verdict", [Write down your answer, then check a box: _Solved it_, _Peeked_ or _Someone knocked_.])
  step(4, "The hint", [Stuck? It's printed upside down at the bottom of the right page.])
  step(5, "The solution", [Every answer is explained in full at the back of the book, starting on page #page-of("solutions-start").])
}
#pagebreak()

// 7 — rules of the throne
#align(center)[
  #tag("OFFICIAL REGULATIONS", size: 12pt, tracking: 0.3em, fill: gray-1)
  #v(-8pt)
  #text(font: f-display, size: 30pt)[THE RULES OF THE THRONE]
]
#v(8pt)
#{
  let rule(n, body) = block(spacing: 14pt, breakable: false, grid(columns: (34pt, 1fr), column-gutter: 8pt, align: (right + top, left + top),
    text(font: f-display, size: 22pt, str(n) + "."), pad(top: 4pt, text(size: 12pt, body))))
  set par(justify: false)
  rule(1)[One case per sitting. Two if it's been that kind of day.]
  rule(2)[Everything you need is on the two pages of the case. No special knowledge required, just common sense and a suspicious mind.]
  rule(3)[Hints are printed upside down. Turning the book upside down is the only exercise this book requires.]
  rule(4)[The solutions are at the back. No peeking, unless your legs have gone completely numb.]
  rule(5)[If someone knocks, you are legally entitled to finish the paragraph.]
  rule(6)[Never accuse a family member based on this book. Not out loud, anyway.]
  rule(7)[Wash your hands. A detective is only as good as their hygiene.]
}
#v(1fr)
#align(center, tape(100%, txt: "NOW TAKE A SEAT", h: 20pt))
#v(0.2in)
#pagebreak()

// 8–9 — contents
#let toc-row(c) = block(spacing: 5.2pt, grid(columns: (22pt, auto, 1fr, auto), column-gutter: 4pt, align: bottom,
  mono(case-number(c.n), size: 8pt, fill: gray-1),
  text(size: 10.5pt, c.title),
  box(width: 100%, repeat(text(fill: gray-2, size: 8pt, " . "))),
  text(font: f-label, size: 11pt, page-of("case-" + str(c.n)))))
#let toc-part(name, n) = block(spacing: 9pt, above: 13pt)[#rolls(n, total: 4, h: 11pt) #h(4pt) #text(font: f-display, size: 13pt, upper(name))]
#v(0.08in)
#align(center, text(font: f-display, size: 30pt)[CONTENTS])
#v(2pt)
#toc-part("Part One: Quick Visit", 1)
#for c in p1 { toc-row(c) }
#toc-part("Part Two: Settle In", 2)
#for c in p2.slice(0, 9) { toc-row(c) }
#pagebreak()
#for c in p2.slice(9) { toc-row(c) }
#toc-part("Part Three: Cancel Your Plans", 3)
#for c in p3.slice(0, 13) { toc-row(c) }
#toc-part("The Final Case: Legs Officially Asleep", 4)
#toc-row(p3.at(13))
#v(10pt)
#let toc-extra(name, pg) = block(spacing: 5.2pt, grid(columns: (auto, 1fr, auto), column-gutter: 4pt, align: bottom, text(font: f-display, size: 12pt, name), box(width: 100%, repeat(text(fill: gray-2, size: 8pt, " . "))), text(font: f-label, size: 11pt, pg)))
#toc-extra([FLASH CASES: COFFEE BREAKS 1–3], [#page-of("coffee-1"), #page-of("coffee-2"), #page-of("coffee-3")])
#toc-extra([THE SOLUTIONS], page-of("solutions-start"))
#toc-extra([FLASH CASE ANSWERS], page-of("fa-1"))
#toc-extra([THE RESTROOM GUESTBOOK], page-of("guestbook"))
#toc-extra([CASE LOG & DETECTIVE RANK], page-of("case-log"))
#toc-extra([WRITE YOUR OWN CASE], page-of("write-own"))
#pagebreak()

// ═════════════════════════════════════════════════════════════
//  THE CASES
// ═════════════════════════════════════════════════════════════
#footer-on.update(true)
#divider("PART ONE", "Quick Visit", 1, [Eighteen short cases for a short stay. In and out. Probably.], "CASES 1–18", "art/part1.jpg")
#for c in p1 { case-spread(c, rolls-of(c)) }

#interlude(1, flash.slice(0, 6))
#divider("PART TWO", "Settle In", 2, [The suspects are getting smarter. Read every word, and keep an eye on the clock.], "CASES 19–36", "art/part2.jpg")
#for c in p2 { case-spread(c, rolls-of(c)) }

#interlude(2, flash.slice(6, 12))
#divider("PART THREE", "Cancel Your Plans", 3, [Timetables, logic grids and liars who lie about lying. Get comfortable. You'll be here a while.], "CASES 37–49", "art/part3.jpg")
#for c in p3.slice(0, 13) { case-spread(c, rolls-of(c)) }

#interlude(3, flash.slice(12, 18))
#divider("THE FINAL CASE", "Legs Officially Asleep", 4, [Everything you've learned, one last time. Some of the faces may look familiar.], "CASE 50", "art/finale.jpg")
#case-spread(p3.at(13), 4)

// ═════════════════════════════════════════════════════════════
//  SOLUTIONS
// ═════════════════════════════════════════════════════════════
#current-case.update(none)
#art-page("art/solutions.jpg")
#dark-page({
  place(top + left, dx: -m-inside - 10pt, dy: 0.9in, rotate(-4deg, tape(page-w + 30pt, txt: "CASE CLOSED  ·  CASE CLOSED", h: 20pt)))
  v(2.5in)
  align(center)[
    #tag("THE ANSWERS", size: 16pt, fill: gray-3, tracking: 0.45em)
    #v(-4pt)
    #text(font: f-display, size: 50pt, fill: white)[SOLUTIONS]
    #v(10pt)
    #block(width: 76%, text(font: f-body, size: 14pt, style: "italic", fill: white)[Reach a verdict first. If someone knocks twice, you may peek.])
  ]
})
#footer-label.update("THE SOLUTIONS")
#[#metadata("s") <solutions-start>]
#{
  set par(justify: true, leading: 0.55em, spacing: 0.7em)
  for c in all-cases {
    let rl = if c.n == 50 { 4 } else { rolls-of(c) }
    block(breakable: false, spacing: 15pt)[
      #grid(columns: (auto, 1fr, auto), column-gutter: 7pt, align: horizon,
        box(fill: ink, inset: (x: 5pt, y: 3pt), text(font: f-display, size: 11pt, fill: white, case-number(c.n))),
        text(font: f-display, size: 13pt, upper(c.title)),
        rolls(rl, total: 4, h: 9pt, gap: 1.5pt))
      #v(-3pt)
      #text(font: f-mono, size: 8.6pt, weight: "bold")[ANSWER: #upper(c.answer)]
      #v(-3pt)
      #text(size: 10.4pt, md(c.solution))
    ]
  }
}

#v(10pt)
#[#metadata("fa") <flash-answers>]
#block(spacing: 12pt, align(center)[#tag("COFFEE BREAKS 1–3", size: 11pt, tracking: 0.3em, fill: gray-1) #v(-8pt) #text(font: f-display, size: 22pt)[FLASH CASE ANSWERS]])
#{
  set par(justify: false, leading: 0.55em)
  for (i, f) in flash.enumerate() {
    if calc.rem(i, 6) == 0 { [#metadata(i) #label("fa-" + str(calc.quo(i, 6) + 1))] }
    block(breakable: false, spacing: 10pt, grid(columns: (30pt, 1fr), column-gutter: 6pt,
      box(fill: ink, inset: (x: 4pt, y: 2.5pt), text(font: f-display, size: 10pt, fill: white, f.id)),
      [#text(font: f-display, size: 11.5pt, upper(f.title)) #h(4pt) #text(size: 10.4pt, md(f.answer))]))
  }
}

// ═════════════════════════════════════════════════════════════
//  BACK MATTER
// ═════════════════════════════════════════════════════════════
#pagebreak()
// restroom guestbook
#footer-label.update("THE RESTROOM GUESTBOOK")
#[#metadata("gb") <guestbook>]
#align(center)[#tag("LIKE THE ONE AT THE RUSTY ANCHOR", size: 11pt, tracking: 0.3em, fill: gray-1) #v(-8pt) #text(font: f-display, size: 28pt)[THE RESTROOM GUESTBOOK]
#v(-8pt) #text(size: 11.5pt, style: "italic")[Leave a message for the next detective. Rate your stay.]]
#v(2pt)
#for i in range(4) {
  block(spacing: 12pt, breakable: false, stroke: (top: 1.2pt + ink), inset: (top: 6pt))[
    #grid(columns: (auto, 1fr, auto, auto), column-gutter: 6pt, align: bottom,
      tag("NAME", size: 10pt), line(length: 100%, stroke: 0.5pt + gray-2), tag("RATING", size: 10pt), rolls(0, total: 4, h: 12pt))
    #v(4pt)
    #block(width: 100%, height: 62pt, fill: ruled-lines(gap: 20pt))
  ]
}

#pagebreak(to: "even")
#footer-label.update("CASE LOG")
#[#metadata("log") <case-log>]
#let log-page(cs) = {
  align(center)[#tag("KEEP SCORE", size: 11pt, tracking: 0.3em, fill: gray-1) #v(-8pt) #text(font: f-display, size: 24pt)[THE CASE LOG]]
  v(-2pt)
  let cb = box(width: 8pt, height: 8pt, stroke: 0.7pt + ink)
  table(columns: (auto, 1fr, auto, auto, auto, auto), stroke: (x, y) => (bottom: 0.4pt + gray-3), inset: (x: 3pt, y: 3.6pt), align: (x, y) => if x >= 2 { center + horizon } else { left + horizon },
    table.header(..("No.", "Case", "Solved", "Peeked", "Knock", "Mins").map(h => tag(h, size: 9pt))),
    ..cs.map(c => (mono(case-number(c.n), size: 7.6pt), text(size: 9.4pt, c.title), cb, cb, cb, box(width: 22pt, stroke: (bottom: 0.5pt + gray-2), height: 8pt))).flatten())
}
#log-page(all-cases.slice(0, 25))
#pagebreak()
#log-page(all-cases.slice(25))
#pagebreak()

// rank
#footer-label.update("DETECTIVE RANK")
#align(center)[#tag("COUNT YOUR SOLVED CASES", size: 11pt, tracking: 0.3em, fill: gray-1) #v(-8pt) #text(font: f-display, size: 28pt)[YOUR DETECTIVE RANK]]
#v(4pt)
#{
  let rank(range, name, desc) = block(spacing: 9pt, breakable: false, grid(columns: (52pt, 1fr), column-gutter: 10pt, align: (center + horizon, left + horizon),
    box(width: 52pt, height: 30pt, fill: ink, align(center + horizon, text(font: f-display, size: 13pt, fill: white, range))),
    [#text(font: f-display, size: 13.5pt, upper(name)) \ #text(size: 10.5pt, style: "italic", desc)]))
  rank("0–9", "Rookie on a Roll", "Everyone starts somewhere. Usually the bathroom.")
  rank("10–19", "Paper Trail Tracker", "You've got a nose for clues. Keep the door locked.")
  rank("20–29", "Sergeant of the Stall", "Suspects get nervous when you sit down.")
  rank("30–39", "Inspector Porcelain", "You see everything. Even the bits nobody wanted you to see.")
  rank("40–49", "Chief of the Throne Room", "Criminals in Porcelain Falls whisper your name.")
  rank("50", "The Royal Flush", "Perfection. A legend of the long sit. Your legs may never recover.")
}
#v(1fr)
#block(width: 100%, stroke: 1.6pt + ink, inset: 3pt, block(width: 100%, stroke: 0.6pt + ink, inset: 12pt, align(center)[
  #tag("CERTIFICATE OF PROMOTION", size: 12pt, tracking: 0.3em)
  #v(4pt)
  #set par(justify: false)
  #text(size: 11pt)[This certifies that Detective #box(width: 1.6in, stroke: (bottom: 0.6pt + ink)) \ has cracked #box(width: 0.45in, stroke: (bottom: 0.6pt + ink)) cases and is hereby promoted to the rank of \ #v(10pt) #box(width: 2.8in, stroke: (bottom: 0.6pt + ink))]
  #v(6pt)
  #text(font: f-stamp, size: 12pt)[— Chief Moe Throneberry]
]))
#pagebreak()

// detective's notes (single page)
#footer-label.update("DETECTIVE'S NOTES")
#align(center)[#tag("FOR EVIDENCE, THEORIES AND SHOPPING LISTS", size: 10pt, tracking: 0.25em, fill: gray-1) #v(-8pt) #text(font: f-display, size: 24pt)[DETECTIVE'S NOTES]]
#v(2pt)
#block(width: 100%, height: 1fr, fill: ruled-lines(gap: 22pt))
#pagebreak()

// write your own case (spread)
#footer-label.update("CASE FILE No. 51  ·  YOUR CASE")
#[#metadata("wo") <write-own>]
#let field(lbl, h: 20pt) = block(spacing: 11pt, grid(columns: (auto, 1fr), column-gutter: 6pt, align: bottom, tag(lbl, size: 11pt, tracking: 0.08em), line(length: 100%, stroke: 0.6pt + ink)))
#align(center)[#rolls(0, total: 4, h: 13pt) #v(-4pt) #tag("CASE No. 51  ·  DIFFICULTY: YOU DECIDE", size: 11pt, tracking: 0.2em, fill: gray-1) #v(-8pt) #text(font: f-display, size: 26pt)[WRITE YOUR OWN CASE] #v(-8pt) #text(size: 11.5pt, style: "italic")[Then leave this book where the next person will find it.]]
#v(4pt)
#field("CASE TITLE")
#field("LOCATION")
#field("TIME OF THE CRIME")
#field("WHAT WAS STOLEN (OR WHO WAS BONKED)")
#v(4pt)
#tag("WHAT HAPPENED", size: 11pt, tracking: 0.08em)
#v(-4pt)
#block(width: 100%, height: 1fr, fill: ruled-lines())
#pagebreak()
#section-head("THE USUAL SUSPECTS")
#for i in range(3) {
  block(spacing: 10pt, breakable: false, grid(columns: (26pt, 1fr), column-gutter: 8pt,
    block(width: 26pt, height: 26pt, fill: ink, align(center + horizon, text(font: f-display, size: 15pt, fill: white, str(i + 1)))),
    [#field("NAME") #v(-4pt) #block(width: 100%, height: 42pt, fill: ruled-lines(gap: 20pt))]))
}
#v(2pt)
#tag("THE CLUE THAT GIVES IT AWAY", size: 11pt, tracking: 0.08em)
#v(-4pt)
#block(width: 100%, height: 42pt, fill: ruled-lines(gap: 20pt))
#v(1fr)
#block(width: 100%, stroke: (paint: ink, thickness: 1pt, dash: "dashed"), inset: 9pt)[
  #tag("THE SOLUTION  ·  FOLD THIS CORNER OVER, NO PEEKING", size: 10pt, fill: gray-1)
  #v(-4pt)
  #block(width: 100%, height: 60pt, fill: ruled-lines(gap: 20pt))
]
#pagebreak()

// detective's notes
#footer-label.update("DETECTIVE'S NOTES")
#for i in range(2) {
  align(center)[#tag("FOR EVIDENCE, THEORIES AND SHOPPING LISTS", size: 10pt, tracking: 0.25em, fill: gray-1) #v(-8pt) #text(font: f-display, size: 24pt)[DETECTIVE'S NOTES]]
  v(2pt)
  block(width: 100%, height: 1fr, fill: ruled-lines(gap: 22pt))
  pagebreak()
}

// review page
#footer-label.update("CASE CLOSED")
#v(1.1in)
#set par(justify: false)
#align(center)[
  #tag("ONE LAST CLUE", size: 13pt, tracking: 0.3em, fill: gray-1)
  #v(-6pt)
  #block({set par(leading: 0.3em); text(font: f-display, size: 34pt)[THANK YOU,\ DETECTIVE]})
  #v(8pt)
  #rolls(3, h: 18pt, gap: 5pt)
  #v(12pt)
  #block(width: 88%, {
    set par(justify: false, spacing: 1em)
    set text(size: 12.5pt, hyphenate: false)
    [If this book helped you pass the time, or kept you in there a little longer than planned, please consider leaving a short review wherever you bought it, or passing it on to a friend who spends too long in there.

    It takes thirty seconds (about one paragraph's worth of sitting), and it's the only clue other detectives have when they're choosing their next case.

    _Thank you for reading. Now go wash your hands._]
  })
]
#v(1fr)
#align(center, tape(100%, txt: "CASE CLOSED", h: 20pt))
#v(0.3in)
#context [#metadata((cases: all-cases.map(c => (c.n, locate(label("case-" + str(c.n))).page(), locate(label("case-end-" + str(c.n))).page())), sol: locate(<solutions-start>).page(), log: locate(<case-log>).page(), total: counter(page).final().first())) <pagemap>]
#pagebreak()

// last page
#footer-on.update(false)
#page(fill: ink, footer: none, {
  set text(fill: white)
  v(1fr)
  align(center)[
    #text(font: f-display, size: 54pt, fill: white)[THE END]
    #v(-6pt)
    #tag("YOU MAY NOW FLUSH", size: 18pt, fill: gray-3, tracking: 0.4em)
    #v(16pt)
    #rolls(4, total: 4, h: 22pt, dark: true, gap: 6pt)
  ]
  v(1fr)
  place(bottom + left, dx: -m-inside - 10pt, dy: -0.4in, rotate(3deg, tape(page-w + 30pt, txt: "CASE CLOSED  ·  CASE CLOSED", h: 20pt)))
})

// final page left blank on purpose: the printer puts its production code here
#page(footer: none, header: none)[]
