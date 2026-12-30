#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
"""mbff_stub.py LIB.lib LEF.lef OUTDIR [--f2 0.875] [--f4 0.80] - liberty and LEF STUBS of 2-bit and
4-bit versions of the 7T library's dfxtp_1 and dfrtp_1, to try OpenROAD's cluster_flops (multi-bit
flip-flop banking) before any cell exists.

The stubs are what mbff.cpp (OpenROAD 26.4) looks for: a sequential cell with N data pins D0..,
N outputs Q0.. in `bundle` groups, one clock, the clear pin if the single-bit cell has one, and an
`ff_bank (IQ, IQN, N)` whose next_state/clear match the single-bit cell's.  Every pin's timing is
the single-bit cell's (the real cell would differ a little); the area is N times the single-bit
cell's times a factor (--f2 for 2 bits, --f4 for 4: the shared clock inverters), rounded up to whole
sites.  The LEF has the footprint, the rails and one Metal1 rectangle per pin; nothing routes on it.

cluster_flops prices a tray against the single-bit cell by POWER (leakage + internal energy x
activity, mbff.cpp SetRatios) and does nothing when the single-bit cell's power is zero, and the
7T liberty has no leakage_power groups.  So the output is a COPY of the whole liberty with a
nominal leakage (--leak 1.0 nW) given to the two single-bit flops and N x the factor to the stubs;
read it in place of the library's own file.
"""
import os
import re
import sys

SITE = 0.48
HEIGHT = 2.94


def cell_block(text, name):
    """the text of one liberty cell, braces balanced"""
    m = re.search(r"\n(\s*)cell \(%s\) \{" % re.escape(name), text)
    assert m, name
    i = m.start() + 1
    depth = 0
    for j in range(m.end() - 1, len(text)):
        if text[j] == "{":
            depth += 1
        elif text[j] == "}":
            depth -= 1
            if depth == 0:
                return text[i:j + 1]
    raise ValueError(name)


def groups(block):
    """the cell's top-level groups: [(header, body)], header like 'pin (D)', 'ff (IQ, IQN)'"""
    out = []
    i = block.index("{") + 1
    depth = 0
    start = None
    for j in range(i, len(block)):
        c = block[j]
        if c == "{":
            if depth == 0:
                start = block.rfind("\n", 0, j) + 1
            depth += 1
        elif c == "}":
            depth -= 1
            if depth == 0:
                header = block[start:j].split("{")[0].strip()
                out.append((header, block[start:j + 1]))
    return out


def attr(block, key):
    m = re.search(r"\n\s*%s\s*:\s*([^;]+);" % key, block)
    return m.group(1).strip() if m else None


def indent(text, n):
    return "\n".join((" " * n + l) if l.strip() else l for l in text.splitlines())


def strip_attr(body, key):
    return re.sub(r"\n\s*%s\s*:[^;]+;" % key, "", body)


def multibit(cell_text, n, factor):
    name = re.search(r"cell \((\S+)\)", cell_text).group(1)
    base = name.rsplit("_", 1)[0]                     # sg13cmos5l7t_dfxtp
    new = "%s%d_1" % (base, n)
    area1 = float(attr(cell_text, "area"))
    sites = -(-int(round(n * area1 * factor / (SITE * HEIGHT))) // 1)
    width = sites * SITE
    gs = groups(cell_text)
    ff = next(b for h, b in gs if h.startswith("ff ("))
    pins = {re.search(r"pin \((\w+)\)", h).group(1): b for h, b in gs if h.startswith("pin (")}
    pg = [b for h, b in gs if h.startswith("pg_pin")]
    others = [b for h, b in gs if not (h.startswith("pin (") or h.startswith("ff (") or h.startswith("pg_pin"))]
    d = pins["D"]
    q = pins["Q"]
    out = ["  cell (%s) {" % new, "    area : %.4f;" % (width * HEIGHT),
           "    /* STUB for cluster_flops trials: %d x %s, timing copied from it, %d sites assumed */" % (n, name, sites)]
    out += [indent(b, 0) for b in pg]
    out += [indent(b, 0) for b in others]
    # the data bundle
    body = d[d.index("{") + 1:d.rindex("}")]
    body = strip_attr(body, "direction")
    out.append("    bundle (D) {\n      members (%s);\n      direction : input;" % ", ".join("D%d" % i for i in range(n)))
    for i in range(n):
        out.append("      pin (D%d) {%s      }" % (i, indent(body, 2)))
    out.append("    }")
    # the clock and the clear
    for p in pins:
        if p not in ("D", "Q"):
            out.append(indent(pins[p], 0))
    # the output bundle
    body = q[q.index("{") + 1:q.rindex("}")]
    body = strip_attr(strip_attr(body, "direction"), "function")
    out.append("    bundle (Q) {\n      members (%s);\n      direction : output;\n      function : \"IQ\";" % ", ".join("Q%d" % i for i in range(n)))
    for i in range(n):
        out.append("      pin (Q%d) {%s      }" % (i, indent(body, 2)))
    out.append("    }")
    # the bank
    ffbody = ff[ff.index("{") + 1:ff.rindex("}")]
    out.append("    ff_bank (IQ, IQN, %d) {%s    }" % (n, ffbody))
    out.append("  }")
    lef = ["MACRO %s" % new, "  CLASS CORE ;", "  ORIGIN 0 0 ;", "  FOREIGN %s 0 0 ;" % new,
           "  SIZE %.3f BY %.2f ;" % (width, HEIGHT), "  SYMMETRY X Y ;", "  SITE CoreSite7T ;"]
    signals = ["D%d" % i for i in range(n)] + ["CLK"] + [p for p in pins if p not in ("D", "Q", "CLK")] + ["Q%d" % i for i in range(n)]
    step = (width - 1.0) / len(signals)
    for k, p in enumerate(signals):
        x = 0.5 + k * step
        out_dir = "OUTPUT" if p.startswith("Q") else "INPUT"
        lef += ["  PIN %s" % p, "    DIRECTION %s ;" % out_dir, "    USE SIGNAL ;", "    PORT",
                "      LAYER Metal1 ;", "        RECT %.3f 0.440 %.3f 2.500 ;" % (x, x + 0.26), "    END", "  END %s" % p]
    for p, use, y0, y1 in (("VDD", "POWER", 2.720, 3.160), ("VSS", "GROUND", -0.220, 0.220)):
        lef += ["  PIN %s" % p, "    DIRECTION INOUT ;", "    USE %s ;" % use, "    PORT", "      LAYER Metal1 ;",
                "        RECT 0.000 %.3f %.3f %.3f ;" % (y0, width, y1), "    END", "  END %s" % p]
    lef += ["END %s" % new, ""]
    return new, "\n".join(out), "\n".join(lef), width * HEIGHT, area1


def main():
    args = sys.argv[1:]
    def opt(name, default):
        if name in args:
            i = args.index(name); v = float(args[i + 1]); del args[i:i + 2]; return v
        return default
    f2, f4, leak = opt("--f2", 0.875), opt("--f4", 0.80), opt("--leak", 1.0)
    lib_path, lef_path, outdir = args
    lib = open(lib_path).read()
    libname = re.search(r"library \((\S+)\)", lib).group(1)
    cells, lefs = [], []
    for base in ("sg13cmos5l7t_dfxtp_1", "sg13cmos5l7t_dfrtp_1"):
        c = cell_block(lib, base)
        c_leak = c.replace("\n    area :", "\n    leakage_power () {\n      value : %.4f;\n    }\n    area :" % leak, 1)
        lib = lib.replace(c, c_leak)
        for n, f in ((2, f2), (4, f4)):
            new, ctext, ltext, area, area1 = multibit(c, n, f)
            ctext = ctext.replace("\n    area :", "\n    leakage_power () {\n      value : %.4f;\n    }\n    area :" % (leak * n * f), 1)
            cells.append(ctext); lefs.append(ltext)
            print("%-26s %7.2f um2 (%d x %.2f x %.3f, whole sites), leakage %.3f" % (new, area, n, area1, f, leak * n * f))
    os.makedirs(outdir, exist_ok=True)
    out_lib = lib[:lib.rindex("}")] + "\n" + "\n\n".join(cells) + "\n}\n"
    open(os.path.join(outdir, "%s_mbff.lib" % libname), "w").write(out_lib)
    lef_head = "VERSION 5.8 ;\nBUSBITCHARS \"[]\" ;\nDIVIDERCHAR \"/\" ;\n\n"
    open(os.path.join(outdir, "sg13cmos5l7t_mbff_stub.lef"), "w").write(lef_head + "\n".join(lefs) + "\nEND LIBRARY\n")
    print("wrote", outdir)


if __name__ == "__main__":
    main()
