#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
"""social_preview.py - docs/social_preview.svg (1280 x 640, dark) around docs/layout.png, the
assembled tile (tools/layout_png.py local_build/gds/<top>.gds docs/layout.png 1200), in the
style of the 7T characterization tile's.
rsvg-convert -w 1280 docs/social_preview.svg -o docs/social_preview.png"""
import base64
import os

DOCS = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "docs")
img = base64.b64encode(open(os.path.join(DOCS, "layout.png"), "rb").read()).decode()

# the layout: 202.08 x 154.98 um; the tall slot at x 0-96.48, y 0-141.12, the micro slots' bodies
# at x 115.68-202.08, y 0-68.04 and 69.84-137.88 (tall_container.py)
DIE_W, DIE_H = 202.08, 154.98
W = 440
H = round(W * DIE_H / DIE_W)
X, Y = 776, 108
G7, GBG, GS = "#3ddc84", "#0f2a22", "#3ddc84"          # the 1x2 slot's badge
PB, PBG, PS = "#8fb4ff", "#10203f", "#4f6bd8"          # the micro slots' badge
SLOTS = [  # number, name, slot kind, what, tile centre in die fractions (x from left, y from top)
    # (a social preview, not a datasheet: the designs by name, the select as a number: uio_in[7:6]
    # 00 the maze, 01 the CPU, 1x the TTLC)
    ("0", "MicroMaze", "micro", "the endless 10 PRINT maze, on VGA", 158.88 / DIE_W, 1 - 34.02 / DIE_H),
    ("1", "MicroCPU", "micro", "a bit-serial 4-bit CPU with a stack", 158.88 / DIE_W, 1 - 103.86 / DIE_H),
    ("2", "TTLC", "1x2", "an MC14500B PLC from the Pmod's flash / PSRAM", 48.24 / DIE_W, 1 - 70.56 / DIE_H),
]


def badge(x, y, kind, size=13, h=22):
    fg, bg, st = (G7, GBG, GS) if kind == "1x2" else (PB, PBG, PS)
    w = 40 if kind == "1x2" else 52
    return ('<rect x="%d" y="%d" width="%d" height="%d" rx="6" fill="%s" stroke="%s" stroke-width="1.5"/>'
            '<text x="%d" y="%d" class="m b" font-size="%d" text-anchor="middle" fill="%s">%s</text>'
            % (x, y, w, h, bg, st, x + w / 2, y + h - 6, size, fg, kind)), w


def legend():
    out = []
    y = 366
    for num, name, kind, what, _, _ in SLOTS:
        out.append('<rect x="72" y="%d" width="30" height="30" rx="7" fill="#101a33" stroke="#2a3a66"/>'
                   '<text x="87" y="%d" class="m b" font-size="17" text-anchor="middle" fill="#c9d6ff">%s</text>' % (y, y + 21, num))
        out.append('<text x="114" y="%d" class="s b" font-size="19" fill="#ffffff">%s</text>' % (y + 21, name))
        bx = 114 + 11.4 * len(name) + 14
        b, w = badge(bx, y + 4, kind)
        out.append(b)
        out.append('<text x="%d" y="%d" class="s" font-size="16" fill="#aab6d3">%s</text>' % (bx + w + 12, y + 21, what))
        y += 40
    return "".join(out)


def callouts():
    """the number and the name on the tile (the slot kind is in the legend already)"""
    out = []
    for num, name, kind, _, fx, fy in SLOTS:
        cx, cy = X + fx * W, Y + fy * H
        label = "%s  %s" % (num, name)
        w = 9.6 * len(label) + 24
        x0, y0 = cx - w / 2, cy - 15
        fg = G7 if kind == "1x2" else PB
        out.append('<rect x="%.0f" y="%.0f" width="%d" height="30" rx="8" fill="#05070f" fill-opacity=".82" stroke="%s" stroke-width="1.5"/>' % (x0, y0, w, fg))
        out.append('<text x="%.0f" y="%.0f" class="m b" font-size="15" fill="#ffffff">%s</text>' % (x0 + 12, y0 + 20, label))
    return "".join(out)


# The 7T box: centred between the end of the title's longer line and the layout's frame, and
# between the two title lines (their cap top and the second baseline)
TITLE_END, FRAME_X = 580, X - 22           # "Experimental Micro" at 58 px ends near x 580
BOX_W, BOX_H = 96, 56
BOX_X = (TITLE_END + FRAME_X) / 2 - BOX_W / 2
BOX_Y = (110 + 212) / 2 - BOX_H / 2


svg = """<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="1280" height="640" viewBox="0 0 1280 640">
<defs>
  <pattern id="grid" width="40" height="40" patternUnits="userSpaceOnUse"><path d="M40 0H0V40" fill="none" stroke="#141c33" stroke-width="1"/></pattern>
  <radialGradient id="glowR" cx="74%%" cy="40%%" r="46%%"><stop offset="0" stop-color="#1c2f6e" stop-opacity=".75"/><stop offset="1" stop-color="#070a14" stop-opacity="0"/></radialGradient>
  <radialGradient id="glowB" cx="0%%" cy="100%%" r="45%%"><stop offset="0" stop-color="#14323a" stop-opacity=".7"/><stop offset="1" stop-color="#070a14" stop-opacity="0"/></radialGradient>
  <linearGradient id="title" x1="0" x2="1"><stop offset="0" stop-color="#ffffff"/><stop offset=".55" stop-color="#cfe0ff"/><stop offset="1" stop-color="#9fe8c8"/></linearGradient>
  <style>.s{font-family:'Helvetica Neue',Helvetica,Arial,sans-serif} .m{font-family:Menlo,'SF Mono',Monaco,monospace} .b{font-weight:bold}</style>
</defs>
<rect width="1280" height="640" fill="#070a14"/>
<rect width="1280" height="640" fill="url(#grid)" opacity=".6"/>
<rect width="1280" height="640" fill="url(#glowR)"/>
<rect width="1280" height="640" fill="url(#glowB)"/>

<text x="72" y="78" class="m b" font-size="17" fill="#8fb4ff" letter-spacing="3.5">TINY TAPEOUT · IHP SG13CMOS5L · ONE 1×1 TILE</text>
<text x="70" y="152" class="s b" font-size="58" fill="url(#title)" letter-spacing="-1.5">Experimental Micro</text>
<text x="70" y="212" class="s b" font-size="58" fill="url(#title)" letter-spacing="-1.5">Designs in 7T</text>
<rect x="%(boxx).0f" y="%(boxy).0f" width="%(boxw)d" height="%(boxh)d" rx="14" fill="#0f2a22" stroke="#3ddc84" stroke-width="2.5"/>
<text x="%(boxcx).0f" y="%(boxcy).0f" class="m b" font-size="34" text-anchor="middle" fill="#3ddc84">7T</text>
<text x="72" y="274" class="s" font-size="22" fill="#d5dcec">The shuttle's micro tile container with its left column</text>
<text x="72" y="302" class="s" font-size="22" fill="#d5dcec">made one slot, two tiles high, and every design in</text>
<text x="72" y="330" class="s" font-size="22" fill="#d5dcec"><tspan class="b" fill="#ffffff">Michael Bell's seven-track cells</tspan>.</text>

%(legend)s

<g class="m b" font-size="15">
  <rect x="72" y="528" width="236" height="36" rx="9" fill="#101a33" stroke="#2a3a66"/><text x="86" y="551" xml:space="preserve"><tspan fill="#8fb4ff">uio_in[7:6]</tspan><tspan fill="#aab6d3"> selects one</tspan></text>
  <rect x="318" y="528" width="214" height="36" rx="9" fill="#101a33" stroke="#2a3a66"/><text x="332" y="551" xml:space="preserve"><tspan fill="#3ddc84">96 × 141 µm</tspan><tspan fill="#aab6d3"> the slot</tspan></text>
  <rect x="542" y="528" width="206" height="36" rx="9" fill="#101a33" stroke="#2a3a66"/><text x="556" y="551" xml:space="preserve"><tspan fill="#3ddc84">LVS · precheck</tspan><tspan fill="#aab6d3"> clean</tspan></text>
</g>

<rect x="%(fx)d" y="%(fy)d" width="%(fw)d" height="%(fh)d" rx="18" fill="#141d38" stroke="#2c3d70" stroke-width="2"/>
<rect x="%(bx)d" y="%(by)d" width="%(bw)d" height="%(bh)d" rx="6" fill="#05070f"/>
<image x="%(x)d" y="%(y)d" width="%(w)d" height="%(h)d" preserveAspectRatio="none" xlink:href="data:image/png;base64,%(img)s"/>
%(callouts)s
<text x="%(cx)d" y="%(cy)d" class="m" font-size="15" text-anchor="middle" xml:space="preserve"><tspan class="b" fill="#c9d6ff">the assembled tile</tspan><tspan fill="#7c88a3"> · 202 × 155 µm</tspan></text>

<text x="72" y="611" class="m b" font-size="15" fill="#c3cde0">github.com/kdp1965/ttihp27a-um-pettit-7t-projects</text>
<text x="1208" y="611" class="m" font-size="15" text-anchor="end" xml:space="preserve"><tspan fill="#7c88a3">the cells: </tspan><tspan class="b" fill="#e6ecf8">github.com/MichaelBell/ihp-cmos5l-7t</tspan></text>
</svg>
""" % dict(img=img, x=X, y=Y, w=W, h=H, fx=X - 22, fy=Y - 22, fw=W + 44, fh=H + 44,
           bx=X - 8, by=Y - 8, bw=W + 16, bh=H + 16, cx=X + W // 2, cy=Y + H + 46,
           legend=legend(), callouts=callouts(), boxx=BOX_X, boxy=BOX_Y, boxw=BOX_W, boxh=BOX_H,
           boxcx=BOX_X + BOX_W / 2, boxcy=BOX_Y + BOX_H / 2 + 12)
open(os.path.join(DOCS, "social_preview.svg"), "w").write(svg)
print("docs/social_preview.svg")
