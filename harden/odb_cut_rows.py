# Cut the standard-cell rows around the macros by overlap alone (Project.CutRowsByOverlap,
# flow.py): a row is cut where a placed macro's box, grown by the halo, overlaps it, and the
# pieces left are kept when they hold at least two sites (plus --min-width, LibreLane's
# FP_PRUNE_THRESHOLD, as OpenROAD's cut_rows -row_min_width).
#
# OpenROAD's own cut_rows (odb::cutRows) also removes a strip of rows lying between a
# macro and the core edge when the whole rows inside it stack up to less than its minimum
# row height - twice the tallest core cell with no endcap cell, 11.34 um on sg13cmos5l in
# the installed build, so three rows. The tall slot of this container leaves two rows of
# the top strip above it (the tile took the third), and those two rows are wanted: they
# hold the uio mux and their rails tie the Metal4 power stripes on the tile's side to the
# rest of the grid (HARDEN.md, c1-c3). Two single-height rows are a fine place for
# single-height cells, so this step cuts by overlap and keeps them.
import math

import click
import odb
from reader import click_odb


@click.command()
@click.option("--halo-x", type=float, required=True, help="FP_MACRO_HORIZONTAL_HALO (um)")
@click.option("--halo-y", type=float, required=True, help="FP_MACRO_VERTICAL_HALO (um)")
@click.option("--min-width", type=float, default=0.0, help="FP_PRUNE_THRESHOLD (um): pieces narrower than this plus two sites are dropped")
@click_odb
def cut(reader, halo_x, halo_y, min_width):
    block = reader.block
    dbu = block.getDbUnitsPerMicron()
    hx, hy = int(round(halo_x * dbu)), int(round(halo_y * dbu))
    boxes = []
    for inst in block.getInsts():
        if inst.getMaster().isBlock() and inst.isPlaced():
            bb = inst.getBBox()
            boxes.append((bb.xMin() - hx, bb.yMin() - hy, bb.xMax() + hx, bb.yMax() + hy, inst.getName()))
    for blk in block.getBlockages():
        if blk.isSoft():
            continue
        bb = blk.getBBox()
        boxes.append((bb.xMin() - hx, bb.yMin() - hy, bb.xMax() + hx, bb.yMax() + hy, "blockage"))
    if not boxes:
        print("no placed macro or hard placement blockage: rows untouched")
        return
    cut_rows, pieces_made, dropped = 0, 0, 0
    for row in list(block.getRows()):
        bb = row.getBBox()
        hits = sorted((x0, x1) for x0, y0, x1, y1, _ in boxes if x0 < bb.xMax() and x1 > bb.xMin() and y0 < bb.yMax() and y1 > bb.yMin())
        if not hits:
            continue
        merged = []
        for x0, x1 in hits:
            if merged and x0 <= merged[-1][1]:
                merged[-1] = (merged[-1][0], max(merged[-1][1], x1))
            else:
                merged.append((x0, x1))
        site = row.getSite()
        sw = site.getWidth()
        ox, oy = row.getOrigin()
        n = row.getSiteCount()
        name, orient, direction, spacing = row.getName(), row.getOrient(), row.getDirection(), row.getSpacing()
        min_sites = int(math.ceil(min_width * dbu / sw)) + 2
        pieces = []
        cursor = ox
        for x0, x1 in merged:
            first = max(0, int(math.ceil((cursor - ox) / sw)))
            last = min(n, int(math.floor((x0 - ox) / sw)))      # sites ending at or before the box
            if last - first >= min_sites:
                pieces.append((first, last - first))
            else:
                dropped += 1 if last > first else 0
            cursor = max(cursor, x1)
        first = max(0, int(math.ceil((cursor - ox) / sw)))
        if n - first >= min_sites:
            pieces.append((first, n - first))
        elif n > first:
            dropped += 1
        odb.dbRow_destroy(row)
        for k, (first, count) in enumerate(pieces):
            odb.dbRow_create(block, "%s_%d" % (name, k), site, ox + first * sw, oy, orient, direction, count, spacing)
        cut_rows += 1
        pieces_made += len(pieces)
    rows = list(block.getRows())
    sites = sum(r.getSiteCount() for r in rows)
    print("cut by overlap (halo %.2f x %.2f um) around %d boxes: %d rows cut into %d pieces, %d slivers dropped; %d rows, %d sites now"
          % (halo_x, halo_y, len(boxes), cut_rows, pieces_made, dropped, len(rows), sites))


if __name__ == "__main__":
    cut()
