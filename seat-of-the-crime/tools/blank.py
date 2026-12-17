import pymupdf
d=pymupdf.open('build/book.pdf')
for i,p in enumerate(d):
    t=p.get_text().strip(); imgs=p.get_images()
    # footer-only pages count as near-blank
    if len(t)<40 and not imgs: print('near-blank page',i+1,repr(t[:40]))
print('pages',len(d))
