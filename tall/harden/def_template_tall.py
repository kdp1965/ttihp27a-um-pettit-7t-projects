#!/usr/bin/env python3
"""The 1x2 micro tile's DEF template: a micro tile two slots high and 10 um wider, on the
seven-track rows, with the micro tile's 18 pins on its right edge in the upper half and the
six bidirectional pins (in, out, oe) on its top edge.

    python3 def_template_tall.py tt_block_tall_pgvdd_7t.def

Geometry (harden/tall_container.py reads this file for the pins, as the shuttle's tools
read tt_block_micro_pgvdd.def):

  die          96.48 x 135.24 um  (86.40 + 10.08 = 21 more sites; 46 seven-track rows, 2.64 um
               short of two slots and the container's 1.80 gap: with the top-edge jumpers the
               slot box then ends at 137.39, and OpenROAD's cut_rows keeps the three rows of
               the container's top strip above it, whose rails tie the power grid and whose
               cells are the uio mux; at 137.88 the box reached 140.03 and the rows went)
  rows         CoreSite7T 0.48 x 2.94, one row of margin top and bottom, six sites left and
               right: 44 rows of 189 sites (core 90.72 x 129.36)
  right pins   clk, rst_n, ui_in[7:0], uo_out[7:0] on Metal3 at the micro template's
               pitch (3.78) from 69.30, the top one 1.68 below the top edge as the
               template's, facing the upper right slot's
  top pins     uio_in[5:0], uio_out[5:0], uio_oe[5:0] on Metal3 at the top edge, in three
               groups of six between the container's Metal4 power stripes (x 11.8-18.0,
               41.8-48.0, 71.8-78.0): the container routes to them from the strip above
"""
import sys

UNITS = 1000
DIE_W, DIE_H = 96480, 135240
SITE, SITE_W, SITE_H = "CoreSite7T", 480, 2940
MARGIN_X, MARGIN_Y = 6 * SITE_W, SITE_H
# the micro template's pins: PLACED (85900, 2100 + 3780 k), the box (-500 -150) (500 150)
MICRO_PIN_X, MICRO_PIN_Y0, MICRO_PIN_PITCH = 85900, 2100, 3780
RIGHT_PIN_Y0 = 69300  # the top pin at DIE_H - 1680, as the micro template's (66360 of 68040)
RIGHT_PINS = ["clk", "rst_n"] + ["ui_in[%d]" % i for i in range(8)] + ["uo_out[%d]" % i for i in range(8)]
RIGHT_INPUT = lambda n: not n.startswith("uo_out")
# the top pins: x on the 0.48 track grid, six per group, groups clear of the Metal4 stripes
TOP_GROUPS = {"uio_in": 21120, "uio_out": 51360, "uio_oe": 79680}
TOP_PITCH = 2880
TOP_PIN_Y = DIE_H - 500


def pins():
    """(name, direction, x, y, box) of every pin, the micro tile's 18 then the uio 18"""
    out = []
    for k, name in enumerate(RIGHT_PINS):
        out.append((name, "INPUT" if RIGHT_INPUT(name) else "OUTPUT",
                    MICRO_PIN_X + DIE_W - 86400, RIGHT_PIN_Y0 + k * MICRO_PIN_PITCH, (-500, -150, 500, 150)))
    for bus, x0 in TOP_GROUPS.items():
        for i in range(6):
            out.append(("%s[%d]" % (bus, i), "INPUT" if bus == "uio_in" else "OUTPUT",
                        x0 + i * TOP_PITCH, TOP_PIN_Y, (-150, -500, 150, 500)))
    return out


def rows():
    out = []
    sites = (DIE_W - 2 * MARGIN_X) // SITE_W
    y, n = MARGIN_Y, 0
    while y + SITE_H <= DIE_H - MARGIN_Y:
        out.append("ROW ROW_%d %s %d %d %s DO %d BY 1 STEP %d 0 ;" % (n, SITE, MARGIN_X, y, "N" if n % 2 == 0 else "FS", sites, SITE_W))
        y += SITE_H
        n += 1
    return out, sites


def text():
    row_lines, sites = rows()
    lines = ["VERSION 5.8 ;", 'DIVIDERCHAR "/" ;', 'BUSBITCHARS "[]" ;', "DESIGN tt_um_template ;",
             "UNITS DISTANCE MICRONS %d ;" % UNITS, "DIEAREA ( 0 0 ) ( %d %d ) ;" % (DIE_W, DIE_H)]
    lines += row_lines
    for layer in ("Metal1", "Metal2", "Metal3", "Metal4"):
        lines.append("TRACKS X 480 DO %d STEP 480 LAYER %s ;" % (DIE_W // 480 - (1 if DIE_W % 480 == 0 else 0), layer))
        lines.append("TRACKS Y 420 DO %d STEP 420 LAYER %s ;" % (DIE_H // 420 - (1 if DIE_H % 420 == 0 else 0), layer))
    lines.append("TRACKS X 1640 DO %d STEP 2280 LAYER TopMetal1 ;" % ((DIE_W - 1640) // 2280 + 1))
    lines.append("TRACKS Y 1640 DO %d STEP 2280 LAYER TopMetal1 ;" % ((DIE_H - 1640) // 2280 + 1))
    lines += ["COMPONENTS 0 ;", "END COMPONENTS"]
    p = pins()
    lines.append("PINS %d ;" % len(p))
    for name, direction, x, y, (x1, y1, x2, y2) in p:
        lines += ["    - %s + NET %s + DIRECTION %s + USE SIGNAL" % (name, name, direction),
                  "      + PORT",
                  "        + LAYER Metal3 ( %d %d ) ( %d %d )" % (x1, y1, x2, y2),
                  "        + PLACED ( %d %d ) N ;" % (x, y)]
    lines += ["END PINS", "SPECIALNETS 2 ;", "    - VGND + USE GROUND ;", "    - VPWR + USE POWER ;", "END SPECIALNETS"]
    lines.append("NETS %d ;" % len(p))
    lines += ["    - %s ( PIN %s ) + USE SIGNAL ;" % (name, name) for name, *_ in p]
    lines += ["END NETS", "END DESIGN", ""]
    return "\n".join(lines), len(row_lines), sites


def write(out):
    t, n, sites = text()
    open(out, "w").write(t)
    return n, sites


if __name__ == "__main__":
    n, sites = write(sys.argv[1])
    print("%s: %d rows of %d %s sites, %d pins" % (sys.argv[1], n, sites, SITE, len(pins())))
