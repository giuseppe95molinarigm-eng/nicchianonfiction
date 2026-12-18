"""Build the KDP interior PDF.  Usage:  python3 tools/build.py ["Author Name"] ["ISBN"]
A publisher logo saved as art/publisher-logo.png (or .svg) is placed on the copyright page automatically."""
import sys, typst, pathlib
root = pathlib.Path(__file__).resolve().parent.parent
inputs = {}
if len(sys.argv) > 1: inputs["author"] = sys.argv[1]
if len(sys.argv) > 2: inputs["isbn"] = sys.argv[2]
for ext in ("svg", "png", "jpg"):
    if (root / "art" / f"publisher-logo.{ext}").exists():
        inputs["logo"] = f"art/publisher-logo.{ext}"
        break
out = root / "Seat_of_the_Crime_interior_6x9.pdf"
typst.compile(str(root / "book.typ"), output=str(out), font_paths=[str(root / "fonts")], root=str(root), sys_inputs=inputs)
print("wrote", out)
