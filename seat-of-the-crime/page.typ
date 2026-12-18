#import "lib.typ": *
#let book-setup(body) = {
  set page(width: page-w, height: page-h, binding: left,
    margin: (inside: m-inside, outside: m-outside, top: m-top, bottom: m-bottom),
    footer-descent: 0.18in,
    footer: context {
      if not footer-on.get() { return }
      let p = here().page()
      let c = current-case.get()
      let lbl = if c != none { "CASE " + case-number(c.n) + "  ·  " + upper(c.title) } else { footer-label.get() }
      set text(font: f-mono, size: 7pt, fill: gray-1)
      if calc.even(p) { grid(columns: (auto, 1fr), column-gutter: 10pt, text(font: f-label, size: 11pt, fill: ink, str(p)), align(horizon, lbl)) }
      else { grid(columns: (1fr, auto), column-gutter: 10pt, align(right + horizon, text(font: f-label, size: 10pt, tracking: 0.1em)[SEAT OF THE CRIME]), text(font: f-label, size: 11pt, fill: ink, str(p))) }
    })
  set text(font: f-body, size: 11pt, fill: ink, lang: "en", region: "us", hyphenate: true)
  set par(justify: true)
  // typewriter apostrophes in plain strings -> typographic ones (measurements like 5'10" are left alone)
  show regex("[A-Za-z]'"): it => it.text.slice(0, 1) + "’"
  body
}
