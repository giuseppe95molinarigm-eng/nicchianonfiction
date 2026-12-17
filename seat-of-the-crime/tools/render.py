import sys, pymupdf
# render spreads: pages (2,3),(4,5) side by side into PNG
pdf, out, zoom = sys.argv[1], sys.argv[2], float(sys.argv[3]) if len(sys.argv)>3 else 2
pairs=[tuple(int(x) for x in p.split('-')) for p in sys.argv[4].split(',')] if len(sys.argv)>4 else [(2,3)]
d=pymupdf.open(pdf)
for k,(a,b) in enumerate(pairs):
    pa=d[a-1]; w,h=pa.rect.width,pa.rect.height
    nd=pymupdf.open(); pg=nd.new_page(width=2*w+0, height=h)
    pg.show_pdf_page(pymupdf.Rect(0,0,w,h), d, a-1)
    pg.show_pdf_page(pymupdf.Rect(w,0,2*w,h), d, b-1)
    # gutter shadow line
    pg.draw_line((w,0),(w,h),color=(0.75,0.75,0.75),width=0.6)
    pix=pg.get_pixmap(matrix=pymupdf.Matrix(zoom,zoom)); fn=out.replace('.png',f'_{k+1}.png'); pix.save(fn); print(fn)
