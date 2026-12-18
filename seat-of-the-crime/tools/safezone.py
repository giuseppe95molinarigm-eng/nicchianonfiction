"""Printer safe-zone check: every printed element must stay >= LIMIT mm inside the trim
(the trim is the page minus 3.2 mm bleed on top, bottom and the outside edge).
Elements that run off the page on purpose (full-bleed art, black pages) are skipped for the
edges they cross; a tape that crosses the side edges is still checked against top and bottom."""
import sys, pathlib, pymupdf
LIMIT = float(sys.argv[1]) if len(sys.argv) > 1 else 13.5
pdf = pathlib.Path(__file__).resolve().parent.parent / "Seat_of_the_Crime_interior_6x9.pdf"
d = pymupdf.open(str(pdf))
MM = 25.4 / 72
B = 3.175  # bleed, mm
bad = []
closest = (99, None, None)
for i, p in enumerate(d):
    pg = i + 1
    W, H = p.rect.width * MM, p.rect.height * MM
    rects = [dr["rect"] for dr in p.get_drawings()] + [pymupdf.Rect(b["bbox"]) for b in p.get_text("dict")["blocks"]]
    for r in rects:
        x0, y0, x1, y1 = r.x0 * MM, r.y0 * MM, r.x1 * MM, r.y1 * MM
        if x1 - x0 <= 0 and y1 - y0 <= 0:
            continue
        # full-page backgrounds / full-bleed art: covers the whole page
        if x0 <= 0.5 and y0 <= 0.5 and x1 >= W - 0.5 and y1 >= H - 0.5:
            continue
        even = pg % 2 == 0  # even = left page: bleed on the left (outside), spine on the right
        dist = {}
        if y0 > 0.5: dist["top"] = y0 - B
        if y1 < H - 0.5: dist["bottom"] = H - B - y1
        if even:
            if x0 > 0.5: dist["outside"] = x0 - B
            if x1 < W - 0.5: dist["inside"] = W - x1
        else:
            if x0 > 0.5: dist["inside"] = x0
            if x1 < W - 0.5: dist["outside"] = W - B - x1
        for side, v in dist.items():
            if v < closest[0]:
                closest = (v, pg, side)
            if v < LIMIT:
                bad.append((pg, side, round(v, 1)))
print("closest element to the trim: %.1f mm (page %s, %s)" % closest)
print("violations under %.1f mm:" % LIMIT, sorted(set(bad))[:60], "..." if len(set(bad)) > 60 else "")
