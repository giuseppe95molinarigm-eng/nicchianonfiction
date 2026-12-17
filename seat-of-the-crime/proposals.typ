#import "lib.typ": *
#import "page.typ": book-setup
#show: book-setup
#let st = sys.inputs.at("style", default: "A")
#style.update(st)
#let cases = yaml("content/part1.yaml") + yaml("content/part2.yaml")
#footer-on.update(false)
#[]
#footer-on.update(true)
#case-spread(cases.at(0), 1)
#case-spread(cases.at(22), 2)
