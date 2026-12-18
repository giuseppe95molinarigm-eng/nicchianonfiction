# Seat of the Crime — interior (KDP, 6 × 9 in, bleed, B&W, 150 pages)

- `content/part1.yaml`, `part2.yaml`, `part3.yaml`: the 50 cases (text, evidence, hints, solutions)
- `content/flash.yaml`: the 18 flash cases in the three Coffee Breaks
- `book.typ`: book structure (front matter, dividers, solutions, back matter)
- `lib.typ`, `page.typ`: design system and page setup
- `art/`: interior illustrations (300 dpi, grayscale)
- `fonts/`: Anton, Bebas Neue, Crimson Text, Courier Prime, Special Elite (all OFL/Apache)
- `tools/`: puzzle solvers used to verify the logic puzzles, plus the build and check scripts

Build (requires `pip install typst`):

    python3 tools/build.py "Ida Clue" "978-..."   # author (default Ida Clue) and optional ISBN
    python3 tools/check.py     # every case must be a clean two-page spread
    python3 tools/safezone.py  # everything printed stays >= 13.5 mm inside the trim (printer rule: 13 mm)
