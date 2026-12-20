import sys
from pypdf import PdfReader, PdfWriter, Transformation
from pypdf.generic import ArrayObject, FloatObject, NameObject

src_path, dst_path = sys.argv[1], sys.argv[2]
A4_W, A4_H = 595.276, 841.890  # standard A4 in points

reader = PdfReader(src_path)
writer = PdfWriter()

for page in reader.pages:
    w_old = float(page.mediabox.width)
    h_old = float(page.mediabox.height)
    # Uniform scale to preserve aspect ratio cleanly on A4
    s = min(A4_W / w_old, A4_H / h_old)
    tx = (A4_W - w_old * s) / 2.0
    ty = (A4_H - h_old * s) / 2.0

    new_page = writer.add_blank_page(width=A4_W, height=A4_H)
    new_page.merge_transformed_page(page, Transformation().scale(s, s).translate(tx, ty))

    # Scale clickable link annotations so TOC links stay accurate
    if "/Annots" in page:
        new_annots = ArrayObject()
        for annot_ref in page["/Annots"]:
            annot = annot_ref.get_object()
            rect = [float(v) for v in annot["/Rect"]]
            x0, y0, x1, y1 = rect
            annot_copy = annot.clone(writer)
            annot_copy[NameObject("/Rect")] = ArrayObject([
                FloatObject(x0 * s + tx),
                FloatObject(y0 * s + ty),
                FloatObject(x1 * s + tx),
                FloatObject(y1 * s + ty),
            ])
            new_annots.append(annot_copy)
        new_page[NameObject("/Annots")] = new_annots

# Copy outlines / bookmarks if present
if reader.outline:
    def copy_outline(items, parent=None):
        last = None
        for item in items:
            if isinstance(item, list):
                copy_outline(item, last)
            else:
                title = getattr(item, "title", str(item))
                try:
                    page_idx = reader.get_destination_page_number(item)
                except Exception:
                    page_idx = 0
                last = writer.add_outline_item(title, page_idx, parent=parent)
    copy_outline(reader.outline)

with open(dst_path, "wb") as f:
    writer.write(f)
print(f"Scaled {len(writer.pages)} pages -> {dst_path} (A4 {A4_W:.1f}x{A4_H:.1f}pt)")
