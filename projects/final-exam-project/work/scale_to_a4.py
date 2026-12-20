import sys
from pypdf import PdfReader, PdfWriter, Transformation
from pypdf.generic import ArrayObject, DictionaryObject, FloatObject, NameObject

src_path, dst_path = sys.argv[1], sys.argv[2]
A4_W, A4_H = 595.276, 841.890  # standard A4 in points

reader = PdfReader(src_path)
writer = PdfWriter()

# Build named destination -> page index lookup from source PDF
dest_map = {}
for name, dest in reader.named_destinations.items():
    try:
        dest_map[str(name)] = reader.get_destination_page_number(dest)
    except Exception:
        pass

# Pass 1: create all scaled pages so indirect references exist
transforms = []
for page in reader.pages:
    w_old = float(page.mediabox.width)
    h_old = float(page.mediabox.height)
    s = min(A4_W / w_old, A4_H / h_old)
    tx = (A4_W - w_old * s) / 2.0
    ty = (A4_H - h_old * s) / 2.0
    transforms.append((s, tx, ty))

    new_page = writer.add_blank_page(width=A4_W, height=A4_H)
    new_page.merge_transformed_page(page, Transformation().scale(s, s).translate(tx, ty))

# Pass 2: rebuild clickable /Link annotations with explicit /GoTo page destinations
resolved_links = 0
for idx, page in enumerate(reader.pages):
    if "/Annots" not in page:
        continue
    s, tx, ty = transforms[idx]
    new_annots = ArrayObject()
    for annot_ref in page["/Annots"]:
        annot = annot_ref.get_object()
        if annot.get("/Subtype") != "/Link":
            continue
        x0, y0, x1, y1 = [float(v) for v in annot["/Rect"]]
        new_rect = ArrayObject([
            FloatObject(x0 * s + tx),
            FloatObject(y0 * s + ty),
            FloatObject(x1 * s + tx),
            FloatObject(y1 * s + ty),
        ])

        target_idx = None
        if "/A" in annot:
            action = annot["/A"].get_object()
            if action.get("/S") == "/GoTo" and "/D" in action:
                dest_obj = action["/D"]
                if isinstance(dest_obj, str):
                    target_idx = dest_map.get(dest_obj)
                else:
                    dest_str = str(dest_obj)
                    if dest_str in dest_map:
                        target_idx = dest_map[dest_str]
        elif "/Dest" in annot:
            dest_str = str(annot["/Dest"])
            target_idx = dest_map.get(dest_str)

        if target_idx is None:
            raise RuntimeError(f"Could not resolve link destination on page {idx+1}: {annot}")

        link_annot = DictionaryObject({
            NameObject("/Type"): NameObject("/Annot"),
            NameObject("/Subtype"): NameObject("/Link"),
            NameObject("/Border"): ArrayObject([FloatObject(0), FloatObject(0), FloatObject(0)]),
            NameObject("/Rect"): new_rect,
            NameObject("/A"): DictionaryObject({
                NameObject("/S"): NameObject("/GoTo"),
                NameObject("/D"): ArrayObject([
                    writer.pages[target_idx].indirect_reference,
                    NameObject("/Fit"),
                ]),
            }),
        })
        new_annots.append(link_annot)
        resolved_links += 1

    if new_annots:
        writer.pages[idx][NameObject("/Annots")] = new_annots

# Copy outlines / bookmarks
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
print(f"Scaled {len(writer.pages)} pages, resolved {resolved_links} clickable links -> {dst_path}")
