#!/usr/bin/env python3
"""Contact sheets of a viewshot run: OUT_DIR (report.tsv + NAME.png) -> DEST/sheet-PREFIX.png, a caption per picture.

    sheets.py OUT_DIR DEST_DIR
"""
import os
import sys
import textwrap

from PIL import Image, ImageDraw, ImageFont

src, dest = sys.argv[1], sys.argv[2]
FONT = ImageFont.load_default(size=19)
WIDTH, LAND, COLS, GAP, CAPTION = 360, 732, 5, 12, 178
groups = {}
for line in open(os.path.join(src, "report.tsv"), encoding="utf-8"):
    if line.startswith("#"):
        continue
    name, status, note, faults = (line.rstrip("\n").split("\t") + ["", ""])[:4]
    if os.path.exists(os.path.join(src, name + ".png")):
        groups.setdefault(name.split("-")[0], []).append((name, status, note, faults))
os.makedirs(dest, exist_ok=True)
for prefix, cases in groups.items():
    cells = []
    for name, status, note, faults in cases:
        im = Image.open(os.path.join(src, name + ".png")).convert("RGB")
        w = LAND if im.width > im.height else WIDTH
        im = im.resize((w, round(im.height * w / im.width)), Image.LANCZOS)
        head = note.split(", shortened:")[0].split(", known small")[0]
        head = head.replace("scrolls ", "SCROLLS by ").replace("spare ", "fits, spare ")
        lines = [name] + textwrap.wrap(head, w // 10) + (textwrap.wrap("FAULT: " + faults, w // 10)[:3] if faults else [])
        cell = Image.new("RGB", (w, CAPTION + im.height), "white")
        d = ImageDraw.Draw(cell)
        for i, t in enumerate(lines[:8]):
            d.text((4, 4 + i * 21), t, font=FONT, fill=(190, 0, 0) if t.startswith("FAULT") else (0, 0, 0))
        cell.paste(im, (0, CAPTION))
        cells.append(cell)
    rows, row, x = [], [], 0
    limit = COLS * (WIDTH + GAP)
    for c in cells:
        if row and x + c.width > limit:
            rows.append(row)
            row, x = [], 0
        row.append(c)
        x += c.width + GAP
    rows.append(row)
    sheet = Image.new("RGB", (max(sum(c.width + GAP for c in r) for r in rows) + GAP,
                              sum(max(c.height for c in r) + GAP for r in rows) + GAP), (150, 150, 150))
    y = GAP
    for r in rows:
        x = GAP
        for c in r:
            sheet.paste(c, (x, y))
            x += c.width + GAP
        y += max(c.height for c in r) + GAP
    out = os.path.join(dest, "sheet-%s.png" % prefix)
    sheet.save(out)
    print(out, len(cells))
