#!/usr/bin/env python3
"""tall_container.py - the shuttle's micro tile container with the left column made one slot.

The generic container (tt-support-tools tt/micro_container.py) holds four 86.40 x 68.04 um
micro tiles in a 1x1 tile: two columns, a 1.80 um gap between the rows, a spine between the
columns carrying each tile's 18 pins (clk, rst_n, ui_in, uo_out) through a mux selected by
two uio pins. This container keeps the right column as it is and gives the left column to one
tile two slots high and 10.08 um wider (the 1x2 micro tile, tall/): 96.48 x 141.12 um,
its 18 standard pins on its right edge in the upper half, facing the upper right tile's, and
21 more on its top edge, uio_in/uio_out/uio_oe [6:0], the 1x1 tile's uio[6:0] pins. The container keeps one of its top strip's three rows above the tile
(the slot box ends at 143.27 with the jumpers; cut by overlap alone, flow.py: OpenROAD's
cut_rows drops a strip shorter than three rows, and at 140.03 it dropped them all, the left
power stripes hung on the tall tile's straps alone and the uio mux had to live across the
spine: HARDEN.md c1-c3). The select is uio[7] alone for the tall tile (high; uio[6] is then
the tile's seventh uio pin, the QSPI Pmod's first PSRAM select, so the tile may use the flash
or that PSRAM) and uio[6] for the right tiles when uio[7] is low (0 the lower, 1 the upper);
on the demo board uio[7] high also deselects the Pmod's second PSRAM.

What is reused from micro_container.py: the technology table (clearances, the jumper
geometry), the micro tile's interface and placeholder for the right column, the container
checks, the layout reader that shares the standard cells, the LVS script. What is this
file's: the slots, the tall tile's interface (from tall/harden/def_template_tall.py, the way
the tools read the micro template) and placeholder, the jumpers on a top edge pin, the
container configuration, prepare / collect / assemble.

    tall_container.py check-tall <dir> <macro>     a hardened tall tile's pins and straps (LEF + GDS in <dir>)
    tall_container.py check-micro <dir> <macro>    the shuttle's check_micro_tile on a micro tile
    (build.py drives the rest: prepare, collect, assemble, lvs, promote)
"""
import glob
import json
import os
import re
import shutil
import sys
from typing import Dict, List, Tuple

import klayout.db as pya

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, os.path.join(ROOT, "tt"))
sys.path.insert(0, os.path.join(ROOT, "tall", "harden"))
import micro_container as mc  # noqa: E402
import def_template_tall as tall_def  # noqa: E402
from config_utils import override_config, read_json_config  # noqa: E402
from librelane_utils import librelane_user_config, write_oas, write_pdk_json  # noqa: E402
from tech import tech_map  # noqa: E402

PDK = "ihp-sg13cmos5l"
TALL_SLOT = "tt_microtile_tall_slot"      # the tall placeholder; mc.PLACEHOLDER is the micro one
TALL_W, TALL_H = tall_def.DIE_W / 1000, tall_def.DIE_H / 1000
# The tall tile's power grid (tall/harden/configure.py): the micro tile's straps on seven-track
# rows, one row (2.94 um) of margin at the bottom, the straps 11.34 um from the bottom and
# every 15.12 after, across the core (six sites in from the left edge, to the right edge)
TALL_ROW = tall_def.SITE_H / 1000
TALL_MARGIN = tuple(v / 1000 for v in (tall_def.MARGIN_LEFT, tall_def.MARGIN_RIGHT, tall_def.MARGIN_BOTTOM, tall_def.MARGIN_TOP))
TALL_HOFFSET = 8.40
Box = Tuple[float, float, float, float]

# The slots: instance name, kind, the tile's origin, orientation. The micro slots are the
# generic container's slots 1 and 3 (the right column, mirrored so their pins face the spine).
SLOTS = [
    ("tall", "tall", (0.0, 0.0), "N"),
    ("proj2", "micro", mc.slots(PDK)[1][0], "FN"),
    ("proj4", "micro", mc.slots(PDK)[3][0], "FN"),
]
SELECT = {"proj2": 0, "proj4": 1, "tall": 3}   # uio_in[7:6]; the tall tile on uio_in[7] alone (3 or 2)


def r3(v: float) -> float:
    return round(v, 3)


# --- the tall tile's interface --------------------------------------------------------------

def tall_interface() -> mc.MicroTileInterface:
    """Outline, signal pins (the DEF template) and power straps of the tall tile."""
    pins: List[mc.Pin] = []
    for name, direction, x, y, (x1, y1, x2, y2) in tall_def.pins():
        pins.append(mc.Pin(name, direction, "Metal3", (r3((x + x1) / 1000), r3((y + y1) / 1000), r3((x + x2) / 1000), r3((y + y2) / 1000))))
    pdn = tech_map[PDK].micro_librelane_config
    w, pitch, spacing = (float(pdn[k]) for k in ("PDN_HWIDTH", "PDN_HPITCH", "PDN_HSPACING"))
    ml, mr, mb, mt = TALL_MARGIN
    left, right, top = ml, r3(TALL_W - mr), r3(TALL_H - mt)
    stripes: Dict[str, List[Box]] = {"VPWR": [], "VGND": []}
    # pdngen places a strap whose centre is inside the core (on the 135.24 tile the ninth sat
    # on the core's top edge); the shuttle's micro_tile_interface wants the whole strap
    # inside, which on the micro tile comes to the same straps
    y = r3(mb + TALL_HOFFSET)
    while y <= top:
        stripes["VPWR"].append((left, r3(y - w / 2), right, r3(y + w / 2)))
        yg = r3(y + w + spacing)
        if yg <= top:
            stripes["VGND"].append((left, r3(yg - w / 2), right, r3(yg + w / 2)))
        y = r3(y + pitch)
    return mc.MicroTileInterface(TALL_W, TALL_H, pins, stripes)


def is_top_pin(p: mc.Pin) -> bool:
    return p.box[3] >= TALL_H - 0.001


def jumper_top(r: Box) -> Tuple[Box, List[Tuple[str, Box]]]:
    """mc.jumper() for a pin on the top edge: the pin extended up out of the tile, a via up
    to a Metal4 bridge running further up, a via down onto a landing pad (the placeholder's
    pin) the router reaches from the strip above. Returns the pad, the shapes."""
    t = mc.MICRO_CONTAINER_TECH[PDK]
    pin = mc.pin_layer(PDK)
    bridge = tech_map[PDK].project_top_metal_layer
    x1, y1, x2, y2 = r
    cx = (x1 + x2) / 2
    py1 = y2 + t.edge_clearance[pin]
    py2 = py1 + t.via_pad[1]
    cy = (py1 + py2) / 2
    by = cy + t.jump
    v = t.via_size / 2
    h = t.bridge_half_width
    box = lambda a, b, c, d: (r3(a), r3(b), r3(c), r3(d))
    landing = box(cx - t.landing[0] / 2, by - t.landing[1] / 2, cx + t.landing[0] / 2, by + t.landing[1] / 2)
    shapes = [
        (pin, box(x1, y1, x2, py2)),
        (pin, box(cx - t.via_pad[0] / 2, py1, cx + t.via_pad[0] / 2, py2)),
        (t.pin_via, box(cx - v, cy - v, cx + v, cy + v)),
        (bridge, box(cx - h, cy - h, cx + h, by + h)),
        (t.pin_via, box(cx - v, by - v, cx + v, by + v)),
        (pin, landing),
    ]
    return landing, shapes


def tall_jumper(p: mc.Pin):
    return jumper_top(p.box) if is_top_pin(p) else mc.jumper(PDK, p.box)


def tall_slot_size() -> Tuple[float, float]:
    """The tall placeholder: the tile, the side jumpers beyond its right edge, the top jumpers
    beyond its top edge."""
    t = mc.MICRO_CONTAINER_TECH[PDK]
    pin = mc.pin_layer(PDK)
    return r3(TALL_W + t.edge_clearance[pin] + t.landing[0]), r3(TALL_H + t.edge_clearance[pin] + t.via_pad[1] / 2 + t.jump + t.landing[1] / 2)


def insert_tall_jumpers(layout: pya.Layout, cell: pya.Cell, trans):
    for p in tall_interface().pins:
        for layer, box in tall_jumper(p)[1]:
            cell.shapes(layout.layer(*mc.gds_layer(PDK, layer))).insert(pya.DBox(*box).transformed(trans))


def write_tall_placeholder(out_dir: str):
    """The tall slot macro (LEF, GDS, Verilog) the container is hardened with, as
    mc.write_placeholder writes the micro one."""
    t = mc.MICRO_CONTAINER_TECH[PDK]
    pin = mc.pin_layer(PDK)
    bridge = tech_map[PDK].project_top_metal_layer
    width, height, pins, stripes = tall_interface()
    slot_w, slot_h = tall_slot_size()
    os.makedirs(out_dir, exist_ok=True)
    rect = lambda r: "RECT " + " ".join(f"{v:.3f}" for v in r) + " ;"
    lef = ["VERSION 5.7 ;", "  NOWIREEXTENSIONATPIN ON ;", '  DIVIDERCHAR "/" ;', '  BUSBITCHARS "[]" ;',
           f"MACRO {TALL_SLOT}", "  CLASS BLOCK ;", f"  FOREIGN {TALL_SLOT} ;", "  ORIGIN 0.000 0.000 ;",
           f"  SIZE {slot_w:.3f} BY {slot_h:.3f} ;"]
    for net, use in (("VGND", "GROUND"), ("VPWR", "POWER")):
        lef += [f"  PIN {net}", "    DIRECTION INOUT ;", f"    USE {use} ;"]
        for s in stripes[net]:
            lef += ["    PORT", f"      LAYER {pin} ;", f"        {rect(s)}", "    END"]
        lef += [f"  END {net}"]
    for p in pins:
        lef += [f"  PIN {p.name}", f"    DIRECTION {p.direction} ;", "    USE SIGNAL ;"]
        if p.direction == "INPUT":
            lef += [f"    ANTENNAGATEAREA {t.input_gate_area:.6f} ;"]
        lef += ["    PORT", f"      LAYER {p.layer} ;", f"        {rect(tall_jumper(p)[0])}", "    END", f"  END {p.name}"]
    lef += ["  OBS"]
    dbu = 0.001
    outline = pya.Region(pya.DBox(0, 0, slot_w, slot_h).to_itype(dbu))
    free = pya.Region()
    for p in pins:
        lx1, ly1, lx2, ly2 = tall_jumper(p)[0]
        c = t.landing_clearance
        if is_top_pin(p):
            free.insert(pya.DBox(lx1 - c, ly1, lx2 + c, slot_h).to_itype(dbu))
        else:
            free.insert(pya.DBox(lx1, ly1 - c, slot_w, ly2 + c).to_itype(dbu))
    for s in [s for net in stripes.values() for s in net]:
        free.insert(pya.DBox(*s).to_itype(dbu))
    for layer in t.edge_clearance:
        if layer == pin:
            obs = outline - free
        else:
            reach = t.edge_clearance[layer] - t.router_spacing.get(layer, 0)
            obs = pya.Region(pya.DBox(0, 0, width + reach, height + reach).to_itype(dbu))
        lef += [f"      LAYER {layer} ;"]
        for trap in obs.decompose_trapezoids_to_region().each():
            b = trap.bbox().to_dtype(dbu)
            lef += [f"        {rect((b.left, b.bottom, b.right, b.top))}"]
    for jumper_layer in (t.pin_via, bridge):
        lef += [f"      LAYER {jumper_layer} ;"]
        for p in pins:
            for layer, box in tall_jumper(p)[1]:
                if layer == jumper_layer:
                    lef += [f"        {rect(box)}"]
    lef += ["  END", f"END {TALL_SLOT}", "END LIBRARY", ""]
    with open(os.path.join(out_dir, f"{TALL_SLOT}.lef"), "w") as f:
        f.write("\n".join(lef))

    layout = pya.Layout()
    layout.dbu = dbu
    cell = layout.create_cell(TALL_SLOT)
    cell.shapes(layout.layer(*tech_map[PDK].prboundary_layer)).insert(pya.DBox(0, 0, slot_w, slot_h))
    shapes = [(p.name, p.box) for p in pins] + [(net, s) for net in stripes for s in stripes[net]]
    for name, r in shapes:
        box = pya.DBox(*r)
        cell.shapes(layout.layer(*mc.gds_layer(PDK, pin))).insert(box)
        cell.shapes(layout.layer(*mc.gds_layer(PDK, pin, "pin"))).insert(box)
        cell.shapes(layout.layer(*mc.gds_layer(PDK, pin, "label"))).insert(pya.DText(name, box.center().x, box.center().y))
    insert_tall_jumpers(layout, cell, pya.DTrans())
    layout.write(os.path.join(out_dir, f"{TALL_SLOT}.gds"))

    with open(os.path.join(out_dir, f"{TALL_SLOT}.v"), "w") as f:
        f.write(f"""// Placeholder for the 1x2 micro tile: black box with its ports
(* blackbox *)
module {TALL_SLOT} (
    inout  wire       VPWR,
    inout  wire       VGND,
    input  wire       clk,
    input  wire       rst_n,
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [6:0] uio_in,
    output wire [6:0] uio_out,
    output wire [6:0] uio_oe
);
endmodule
""")


# --- the container --------------------------------------------------------------------------

def slot_trans(slot) -> pya.DCplxTrans:
    name, kind, (x, y), orientation = slot
    if orientation == "N":
        return pya.DCplxTrans(pya.DVector(x, y))
    width = TALL_W if kind == "tall" else mc.tile_size(PDK, mc.MICRO_TILE_SIZE)[0]
    return pya.DCplxTrans(1, 180, True, pya.DVector(x + width, y))


def slot_box(slot) -> pya.DBox:
    """The placeholder's box in the container."""
    w, h = tall_slot_size() if slot[1] == "tall" else mc.slot_size(PDK)
    return pya.DBox(0, 0, w, h).transformed(slot_trans(slot))


def container_config() -> dict:
    """What follows from the slots: the placeholders' placement, the routing obstructions
    that keep edge_clearance from the tiles, the power connections (mc.container_config)."""
    t = mc.MICRO_CONTAINER_TECH[PDK]
    pin = mc.pin_layer(PDK)
    die_w = mc.tile_size(PDK, "1x1")[0]
    width, height = mc.tile_size(PDK, mc.MICRO_TILE_SIZE)
    slot_w = mc.slot_size(PDK)[0]
    micro_instances, tall_instances = {}, {}
    for slot in SLOTS:
        box = slot_box(slot)
        (tall_instances if slot[1] == "tall" else micro_instances)[slot[0]] = {
            "location": [r3(box.left), r3(box.bottom)], "orientation": slot[3]}
    obstruction = lambda layer, *b: " ".join([layer] + [str(r3(v)) for v in b])
    # The right column from the die edge to the micro tiles' pin edge (on the pin layer to the
    # jumpers), the strips beyond the jumpers over the gap and above; the tall tile's box with
    # the same clearances (its placeholder's obstructions reach as far: this says it twice)
    top = 2 * height + t.slot_gap
    obstructions = []
    for layer, spacing in t.router_spacing.items():
        reach = t.edge_clearance[layer] - spacing
        x = width + (t.edge_clearance[layer] if layer == pin else reach)
        obstructions.append(obstruction(layer, die_w - x, 0, die_w, top + reach))
        xt = TALL_W + (t.edge_clearance[layer] if layer == pin else reach)
        yt = TALL_H + (t.edge_clearance[layer] if layer == pin else reach)
        obstructions.append(obstruction(layer, 0, 0, xt, yt))
    # the tall tile routes on Metal4 (between the container's stripes): the container's
    # Metal4 keeps M4.f's wide-metal spacing (0.6) from it, as from the placeholder's
    # obstruction; its stripes are pdngen's, not the router's, and cross anyway
    obstructions.append(obstruction("Metal4", 0, 0, TALL_W + 0.6, TALL_H + 0.6))
    # The micro slots too (their placeholder obstructs Metal1-3 and the jumper column only):
    # the micro tiles route on Metal4 between the lanes of the container's stripe pairs, like
    # the tall one (microcpu-7t t9, 2026-12-30), so the container's own Metal4 keeps to the
    # spine and the top band. c8 had two nets crossing proj4 there; without them the router
    # closed in 7 iterations against 10 (trial m4a).
    for slot in SLOTS:
        if slot[1] != "tall":
            box = slot_box(slot)
            obstructions.append(obstruction("Metal4", box.left + (slot_w - width) - 0.6, box.bottom - 0.6, box.right, box.top + 0.6))
    x = width + t.edge_clearance[pin]
    reach = t.edge_clearance[pin] - t.router_spacing[pin]
    for y1, y2 in ((height, height + t.slot_gap), (top, top + reach)):
        obstructions.append(obstruction(pin, die_w - slot_w, y1, die_w - x, y2))
    return {
        "MACROS": {
            TALL_SLOT: {"instances": tall_instances, "gds": [f"dir::../macros/{TALL_SLOT}.gds"],
                        "lef": [f"dir::../macros/{TALL_SLOT}.lef"], "pnl": [f"dir::../macros/{TALL_SLOT}.v"]},
            mc.PLACEHOLDER: {"instances": micro_instances, "gds": [f"dir::../macros/{mc.PLACEHOLDER}.gds"],
                             "lef": [f"dir::../macros/{mc.PLACEHOLDER}.lef"], "pnl": [f"dir::../macros/{mc.PLACEHOLDER}.v"]},
        },
        "ROUTING_OBSTRUCTIONS": obstructions,
        "PDN_HORIZONTAL_LAYER": pin,
        "PDN_MACRO_CONNECTIONS": [f"{name} VPWR VGND VPWR VGND" for name, *_ in SLOTS],
    }


BUILD = os.path.join(HERE, "build", PDK)


def info():
    import yaml
    with open(os.path.join(ROOT, "info.yaml")) as f:
        return yaml.safe_load(f)["project"]


def container_name() -> str:
    return info()["top_module"]


def work_dir() -> str:
    return os.path.join(BUILD, container_name())


def views_dir() -> str:
    return os.path.join(BUILD, "views")


def prepare() -> str:
    """The container's LibreLane configuration under build/: src/ copied, the two
    placeholders written, config_merged.json = src/config.json + the tools' 1x1 settings +
    container_config(). Wipes build/."""
    top = container_name()
    shutil.rmtree(BUILD, ignore_errors=True)
    work = work_dir()
    shutil.copytree(os.path.join(ROOT, "src"), os.path.join(work, "src"))
    mc.write_placeholder(PDK, os.path.join(work, "macros"))
    write_tall_placeholder(os.path.join(work, "macros"))
    overrides = librelane_user_config(PDK, info()["tiles"], top, [f"dir::{s}" for s in info()["source_files"]],
                                      os.path.join(ROOT, "tt", "tech", PDK))
    overrides.update(container_config())
    config = override_config(read_json_config(os.path.join(work, "src", "config.json")), overrides)
    path = os.path.join(work, "src", "config_merged.json")
    with open(path, "w") as f:
        json.dump(config, f, indent=2)
        f.write("\n")
    return path


def last_run() -> str:
    runs = sorted(glob.glob(os.path.join(work_dir(), "src", "runs", "*", "final")))
    if not runs:
        raise mc.MicroTileError(f"{container_name()}: no finished LibreLane run under {work_dir()}")
    return os.path.dirname(runs[-1])


def collect() -> str:
    """Checks the last run (every signoff metric 0, the container's guarantees around the
    slots) and writes build/<pdk>/views/."""
    top = container_name()
    tech = tech_map[PDK]
    out = views_dir()
    shutil.rmtree(out, ignore_errors=True)
    os.makedirs(out)
    run = last_run()
    final = os.path.join(run, "final")
    with open(os.path.join(final, "metrics.json")) as f:
        metrics = json.load(f)
    failed = [f"{k} {metrics.get(k)}" for k in mc.SIGNOFF_METRICS if metrics.get(k) != 0]
    if failed:
        raise mc.MicroTileError(f"{top} ({run}): {', '.join(failed)}")
    with open(os.path.join(run, "resolved.json")) as f:
        resolved = json.load(f)
    write_oas(os.path.join(final, "gds", f"{top}.gds"), os.path.join(out, f"{top}.oas"), PDK)
    with open(os.path.join(final, "lef", f"{top}.lef")) as f:
        lef = mc.lef_inside_macro(f.read())
    with open(os.path.join(out, f"{top}.lef"), "w") as f:
        f.write(lef)
    nl = tech.netlist_type
    shutil.copy(os.path.join(final, nl, f"{top}.{nl}.v"), os.path.join(out, f"{top}.v"))
    write_pdk_json(tech, resolved, os.path.join(out, "pdk.json"))
    errors = check_views(out)
    if errors:
        raise mc.MicroTileError("the hardened container breaks its guarantees:\n" + "\n".join(errors))
    return out


def slot_instances(layout: pya.Layout, top_cell: pya.Cell) -> Dict[str, pya.Instance]:
    """The placeholder instance of each slot, by the slot's name."""
    cells = {TALL_SLOT: layout.cell(TALL_SLOT), mc.PLACEHOLDER: layout.cell(mc.PLACEHOLDER)}
    found = {}
    for inst in top_cell.each_inst():
        for kind, cell in (("tall", cells[TALL_SLOT]), ("micro", cells[mc.PLACEHOLDER])):
            if cell is not None and inst.cell_index == cell.cell_index():
                w, h = (TALL_W, TALL_H) if kind == "tall" else mc.tile_size(PDK, mc.MICRO_TILE_SIZE)
                tile = pya.DBox(0, 0, w, h).transformed(inst.dcplx_trans)
                origin = (r3(tile.left), r3(tile.bottom))
                names = [s[0] for s in SLOTS if s[1] == kind and (r3(s[2][0]), r3(s[2][1])) == origin]
                if not names:
                    raise mc.MicroTileError(f"no {kind} slot has its tile at {origin}")
                found[names[0]] = inst
    missing = [s[0] for s in SLOTS if s[0] not in found]
    if missing:
        raise mc.MicroTileError(f"slots without a placeholder in the layout: {', '.join(missing)}")
    return found


def check_views(views: str) -> List[str]:
    """mc.check_views for these slots: nothing of the container in a tile but power vias, in
    the tile's straps under container stripes of the same net and on every strap;
    edge_clearance around the tiles; nothing of the LEF outside the 1x1."""
    top = container_name()
    t = mc.MICRO_CONTAINER_TECH[PDK]
    pin = mc.pin_layer(PDK)
    bridge = tech_map[PDK].project_top_metal_layer
    layout = pya.Layout()
    layout.read(os.path.join(views, f"{top}.oas"))
    top_cell = layout.cell(top)
    if top_cell is None:
        return [f"{top}.oas has no cell {top}"]
    skip = [c for c in (layout.cell(TALL_SLOT), layout.cell(mc.PLACEHOLDER)) if c is not None]
    with open(os.path.join(views, f"{top}.lef")) as f:
        lef_text = f.read()
    lef = mc.lef_pins(lef_text)
    errors: List[str] = []
    die = pya.DBox(0, 0, *mc.tile_size(PDK, "1x1"))
    outside = [r for r in re.findall(r"RECT ([\d.-]+ [\d.-]+ [\d.-]+ [\d.-]+) ;", lef_text)
               if not pya.DBox(*map(float, r.split())).inside(die)]
    if outside:
        errors.append(f"{top}.lef: {len(outside)} shapes outside the tile, e.g. {outside[0]}")
    dbu = layout.dbu
    container_power = {net: pya.Region() for net in mc.POWER_NETS}
    for net in mc.POWER_NETS:
        for layer, box in lef.get(net, []):
            if layer == bridge:
                container_power[net].insert(pya.DBox(*box).to_itype(dbu))
    own = {layer: mc.own_region(layout, top_cell, mc.gds_layer(PDK, layer), skip) for layer in [*t.edge_clearance, t.pin_via]}
    via = own[t.pin_via]
    (mw, mh), micro_if = mc.template_interface(PDK)
    tall_if = tall_interface()
    tall_shapes = [(p.name, p.layer, p.box) for p in tall_if.pins] + [(net, pin, s) for net in tall_if.stripes for s in tall_if.stripes[net]]
    for name, inst in slot_instances(layout, top_cell).items():
        kind = [s[1] for s in SLOTS if s[0] == name][0]
        trans = inst.dcplx_trans
        w, h = (TALL_W, TALL_H) if kind == "tall" else (mw, mh)
        tile_box = pya.DBox(0, 0, w, h).transformed(trans)
        where = f"slot {name} at ({tile_box.left:.2f}, {tile_box.bottom:.2f})"
        outline = pya.Region(tile_box.to_itype(dbu))
        stripes = {net: pya.Region() for net in mc.POWER_NETS}
        for sname, _, r in (tall_shapes if kind == "tall" else micro_if):
            if sname in stripes:
                stripes[sname].insert(pya.DBox(*r).transformed(trans).to_itype(dbu))
        power = stripes["VPWR"] + stripes["VGND"]
        for lname, region in own.items():
            stray = region & outline
            if lname in (pin, t.pin_via):
                stray -= power
            if not stray.is_empty():
                errors.append(f"{where}: container {lname} inside the tile, around {stray.bbox().to_dtype(dbu)}")
            if lname in t.edge_clearance:
                d = round(t.edge_clearance[lname] / dbu)
                near = region & (outline.sized(d) - outline)
                if not near.is_empty():
                    errors.append(f"{where}: container {lname} within {t.edge_clearance[lname]} um of the tile, around {near.bbox().to_dtype(dbu)}")
        for net in mc.POWER_NETS:
            other = "VGND" if net == "VPWR" else "VPWR"
            on_net = via & stripes[net]
            if not (on_net - container_power[net]).is_empty() or not (on_net & container_power[other]).is_empty():
                errors.append(f"{where}: {t.pin_via} in a {net} strap not under {net} {bridge} only")
            for stripe in stripes[net].each():
                if (via & pya.Region(stripe)).is_empty():
                    errors.append(f"{where}: no {t.pin_via} on the {net} strap {stripe.bbox().to_dtype(dbu)}")
    return errors


def assemble(top: str, out_dir: str, macros: Dict[str, Tuple[str, str]], views: str):
    """The container of `views` with the placeholders swapped for the tiles: macros maps a
    slot name to (directory, macro). Writes <top>.oas, .lef, .v (the container's netlist with
    the slots renamed) and pdk.json to out_dir."""
    container = container_name()
    layout = pya.Layout()
    layout.read(os.path.join(views, f"{container}.oas"))
    top_cell = layout.cell(container)
    instances = slot_instances(layout, top_cell)
    placeholders = [c for c in (layout.cell(TALL_SLOT), layout.cell(mc.PLACEHOLDER)) if c is not None]
    for name, kind, *_ in SLOTS:
        micro_dir, macro = macros[name]
        cell = mc.read_layout_into(PDK, layout, mc.micro_tile_layout_path(micro_dir, macro), macro)
        inst = instances[name]
        # the jumpers belong to the container: kept when the placeholder goes
        if kind == "tall":
            insert_tall_jumpers(layout, top_cell, inst.dcplx_trans)
        else:
            mc.insert_jumpers(PDK, layout, top_cell, inst.dcplx_trans)
        inst.cell_index = cell.cell_index()
        print(f"  slot {name}: {macro}")
    for c in placeholders:
        layout.delete_cell(c.cell_index())
    top_cell.name = top
    os.makedirs(out_dir, exist_ok=True)
    layout.write(os.path.join(out_dir, f"{top}.oas"))
    with open(os.path.join(views, f"{container}.lef")) as f:
        lef = f.read()
    with open(os.path.join(out_dir, f"{top}.lef"), "w") as f:
        f.write(re.sub(rf"\b{container}\b", top, lef))
    with open(os.path.join(views, f"{container}.v")) as f:
        netlist = rename_slots(f.read(), top, {name: macros[name][1] for name in macros})
    with open(os.path.join(out_dir, f"{top}.v"), "w") as f:
        f.write(netlist)
    shutil.copy(os.path.join(views, "pdk.json"), out_dir)


def rename_slots(netlist: str, top: str, macros: Dict[str, str]) -> str:
    """The container's netlist as the tile's: its name, and the tiles in the slots."""
    netlist = re.sub(rf"\bmodule {container_name()}\b", f"module {top}", netlist)
    for name, kind, *_ in SLOTS:
        placeholder = TALL_SLOT if kind == "tall" else mc.PLACEHOLDER
        netlist, n = re.subn(rf"\b{placeholder}(\s+){name}\b", rf"{macros[name]}\1{name}", netlist)
        if n != 1:
            raise mc.MicroTileError(f"{placeholder} {name}: {n} instances in the netlist, not 1")
    for placeholder in (TALL_SLOT, mc.PLACEHOLDER):
        if re.search(rf"\b{placeholder}\b", netlist):
            raise mc.MicroTileError(f"{placeholder} left in the netlist")
    return netlist


# --- the tiles ------------------------------------------------------------------------------

def check_tile(tile_dir: str, macro: str, interface: mc.MicroTileInterface) -> List[str]:
    """mc.check_micro_tile against `interface`: pins and straps where the template has them,
    power ports on metal labeled with their net (on the strap or tied to it by the Metal2
    stripes)."""
    t = mc.MICRO_CONTAINER_TECH[PDK]
    tech = tech_map[PDK]
    pin = mc.pin_layer(PDK)
    with open(os.path.join(tile_dir, f"{macro}.lef")) as f:
        lef_text = f.read()
    errors = []
    expected = [(p.name, p.layer, p.box) for p in interface.pins]
    expected += [(net, pin, s) for net in interface.stripes for s in interface.stripes[net]]
    size, shapes = mc.lef_interface(lef_text, (pin, tech.project_top_metal_layer))
    if size != (interface.width, interface.height):
        errors.append(f"SIZE {size} in the LEF, {(interface.width, interface.height)} expected")
    if shapes != sorted(expected):
        got, want = set(shapes), set(expected)
        extra, missing = sorted(got - want), sorted(want - got)
        errors.append("pins or power straps off the template: " + "; ".join(
            [f"unexpected {len(extra)}, e.g. {extra[0]}" if extra else "", f"missing {len(missing)}, e.g. {missing[0]}" if missing else ""]).strip("; "))
    layout = pya.Layout()
    layout.read(mc.micro_tile_layout_path(tile_dir, macro))
    top = layout.cell(macro)
    if top is None:
        return errors + [f"no cell {macro} in its layout"]

    def region(layer: str) -> pya.Region:
        index = layout.find_layer(*mc.gds_layer(PDK, layer))
        return pya.Region() if index is None else pya.Region(top.begin_shapes_rec(index)).merged()

    metal = region(pin)
    vertical = region(str(tech.micro_librelane_config["PDN_VERTICAL_LAYER"]))
    vias = region(t.stripe_via)

    def tied(start: pya.Region) -> pya.Region:
        net = start
        while True:
            down = vertical.overlapping(vias.overlapping(net))
            grown = (net + metal.overlapping(vias.overlapping(down))).merged()
            if grown.count() == net.count():
                return net
            net = grown

    labels = {net: pya.Region() for net in mc.POWER_NETS}
    for purpose in ("pin", "label"):
        index = layout.find_layer(*mc.gds_layer(PDK, pin, purpose))
        if index is None:
            continue
        for shape in top.shapes(index).each(pya.Shapes.STexts):
            if shape.text_string in labels:
                p = pya.Point() + shape.text_pos
                labels[shape.text_string].insert(pya.Box(p, p).enlarged(1, 1))
    for net in mc.POWER_NETS:
        for layer, s in mc.lef_pins(lef_text).get(net, []):
            if layer != pin:
                continue
            port = pya.Region(pya.DBox(*s).to_itype(layout.dbu))
            if not (port - metal).is_empty():
                errors.append(f"{net} port {s} on {pin} in the LEF is not all {pin} in the layout")
                continue
            under = tied(metal.interacting(port))
            nets = [n for n in mc.POWER_NETS if not under.interacting(labels[n]).is_empty()]
            if nets != [net]:
                errors.append(f"{net} port {s} on {pin} in the LEF is on {pin} labeled {', '.join(nets) or 'with no power net'} in the layout")
    return errors


def check_tall_tile(tile_dir: str, macro: str) -> List[str]:
    """check_tile, and the tile's Metal4 out of the lanes of the container's stripes"""
    errors = check_tile(tile_dir, macro, tall_interface())
    layout = pya.Layout()
    layout.read(mc.micro_tile_layout_path(tile_dir, macro))
    top = layout.cell(macro)
    index = layout.find_layer(*mc.gds_layer(PDK, tech_map[PDK].project_top_metal_layer))
    if top is not None and index is not None:
        m4 = pya.Region(top.begin_shapes_rec(index)).merged()
        for x1, x2 in tall_def.m4_lanes():
            lane = pya.Region(pya.DBox(x1 / 1000, 0, x2 / 1000, TALL_H).to_itype(layout.dbu))
            hit = m4 & lane
            if not hit.is_empty():
                errors.append(f"Metal4 in the container's stripe lane {x1 / 1000:.2f}-{x2 / 1000:.2f}: {hit.count()} shapes, e.g. {hit.bbox().to_dtype(layout.dbu)}")
    return errors


def micro_lanes(slot) -> List[pya.DBox]:
    """The container's Metal4 stripe lanes that cross a micro slot's body, in the tile's own
    frame (the slot is placed FN: x_tile = right edge - x_container)."""
    width, height = mc.tile_size(PDK, mc.MICRO_TILE_SIZE)
    die_w = mc.tile_size(PDK, "1x1")[0]
    trans = slot_trans(slot)
    body = pya.DBox(0, 0, width, height).transformed(trans)
    out, k = [], 0
    # the same stripe pairs as tall_def.m4_lanes(), continued across the whole container
    # (m4_lanes stops at the 1x2 tile's width)
    while tall_def.M4_STRIPE_CENTRES[0] + k * tall_def.M4_STRIPE_PITCH < die_w * 1000:
        x1 = tall_def.M4_STRIPE_CENTRES[0] + k * tall_def.M4_STRIPE_PITCH - tall_def.M4_STRIPE_W // 2 - tall_def.M4_LANE_MARGIN
        x2 = tall_def.M4_STRIPE_CENTRES[1] + k * tall_def.M4_STRIPE_PITCH + tall_def.M4_STRIPE_W // 2 + tall_def.M4_LANE_MARGIN
        lane = pya.DBox(x1 / 1000, body.bottom, x2 / 1000, body.top) & body
        if not lane.empty():
            out.append(lane.transformed(trans.inverted()))
        k += 1
    return out


def check_micro_lanes(tile_dir: str, macro: str, slot=None) -> List[str]:
    """A micro tile's Metal4 out of the lanes of the container's stripes (as check_tall_tile
    does for the tall one; the shuttle's check_micro_tile does not look at Metal4)."""
    slot = slot or next(s for s in SLOTS if s[1] != "tall")
    errors = []
    layout = pya.Layout()
    layout.read(mc.micro_tile_layout_path(tile_dir, macro))
    top = layout.cell(macro)
    index = layout.find_layer(*mc.gds_layer(PDK, tech_map[PDK].project_top_metal_layer))
    if top is not None and index is not None:
        m4 = pya.Region(top.begin_shapes_rec(index)).merged()
        for lane in micro_lanes(slot):
            hit = m4 & pya.Region(lane.to_itype(layout.dbu))
            if not hit.is_empty():
                errors.append(f"Metal4 in the container's stripe lane {lane.left:.2f}-{lane.right:.2f}: {hit.count()} shapes, e.g. {hit.bbox().to_dtype(layout.dbu)}")
    return errors


if __name__ == "__main__":
    if len(sys.argv) == 4 and sys.argv[1] in ("check-tall", "check-micro"):
        errors = check_tall_tile(sys.argv[2], sys.argv[3]) if sys.argv[1] == "check-tall" else mc.check_micro_tile(PDK, sys.argv[2], sys.argv[3]) + check_micro_lanes(sys.argv[2], sys.argv[3])
        print(f"{sys.argv[1]} {sys.argv[3]}:", "OK" if not errors else "\n  ".join(["", *errors]))
        sys.exit(1 if errors else 0)
    raise SystemExit(__doc__)
