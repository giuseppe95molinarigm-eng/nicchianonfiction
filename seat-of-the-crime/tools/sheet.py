import sys, pymupdf
from PIL import Image
pdf=pymupdf.open(sys.argv[1]); out=sys.argv[2]; pages=[int(x) for x in sys.argv[3].split(',')]; z=float(sys.argv[4]) if len(sys.argv)>4 else 0.9
ims=[]
for p in pages:
    pix=pdf[p-1].get_pixmap(matrix=pymupdf.Matrix(z,z)); ims.append(Image.frombytes('RGB',(pix.width,pix.height),pix.samples))
w,h=ims[0].size; cols=min(len(ims),4); rows=(len(ims)+cols-1)//cols
sheet=Image.new('RGB',(cols*w+(cols-1)*8, rows*h+(rows-1)*8),(160,160,160))
for i,im in enumerate(ims): sheet.paste(im,((i%cols)*(w+8),(i//cols)*(h+8)))
sheet.save(out); print(out, sheet.size, 'pdf pages', len(pdf))
