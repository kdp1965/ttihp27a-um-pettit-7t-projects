#!/usr/bin/env python3
"""build.py prepare|check|collect|assemble|lvs|promote - the 1x1 tile that holds the 1x2 micro
tile and two micro tiles, built with this repository's container (tall_container.py, on the
shuttle's micro_container.py):

  prepare    the LibreLane configuration of the container (the two placeholders, their
             obstructions and power connections) under build/; wipes build/ (the Makefile
             runs LibreLane on it: make container)
  check      the three tiles of macros/ against their slots' interfaces (pins, power straps,
             power labels), the way the shuttle checks a micro tile
  collect    checks the run (every signoff metric 0, the container's guarantees around the
             slots) and writes build/<pdk>/views/
  assemble   the container with the placeholders swapped for the tiles of macros/ (SLOTS),
             the jumpers kept: out/<top>.{oas,gds,lef}, out/<top>.nl.v (the container's
             netlist and the tiles', one file, for the gate-level bench and the submission),
             out/<top>.pnl.v (the powered ones, for LVS and the precheck), out/BUILD.json
  lvs        netgen LVS of the assembled layout (Magic extraction) against out/<top>.pnl.v,
             with the PDK's cell SPICE models and the 7T library's (in the nix shell)
  promote    out/ into ../local_build/ (what the gds workflow publishes)

Runs with the tools' venv (klayout, yaml) and the environment of the Makefile's PY.
"""
import json
import os
import shutil
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import tall_container as tc  # noqa: E402
mc = tc.mc

PDK = tc.PDK
TOP = tc.container_name()
# The tiles by slot: macros/<macro>.{gds,lef,nl.v,pnl.v}; the tall slot's is TALL_MACRO in
# the environment (the Makefile's TALL=), a candidate design for the 1x2 micro tile
SLOTS = {
    "tall": os.environ.get("TALL_MACRO", "tt_um_pettit_ttlc_7t"),   # uio_in[7] high, the 1x2 micro tile: the TTLC-lite
    "proj2": "tt_um_pettit_micro_maze_7t", # 0, lower right: the Micro Maze's 7T port (VGA)
    "proj4": "tt_um_pettit_microcpu_7t",   # 1, upper right: the MicroCPU's 7T port
}
MACROS = os.path.join(ROOT, "macros")
OUT = os.path.join(HERE, "out")
LVS = os.path.join(HERE, "lvs")
OVERLAY = os.path.join(ROOT, "pdk")
SPICE_7T = os.path.join(OVERLAY, PDK, "libs.ref", "sg13cmos5l7t", "spice", "sg13cmos5l7t.spice")


def read(path: str) -> str:
    with open(path) as f:
        return f.read()


def prepare():
    print(tc.prepare())


def check():
    bad = 0
    for slot in tc.SLOTS:
        name, kind = slot[0], slot[1]
        macro = SLOTS[name]
        errors = tc.check_tall_tile(MACROS, macro) if kind == "tall" else mc.check_micro_tile(PDK, MACROS, macro) + tc.check_micro_lanes(MACROS, macro, slot)
        print(f"{name} {macro}:", "OK" if not errors else "\n  ".join(["", *errors]))
        bad += bool(errors)
    sys.exit(1 if bad else 0)


def collect():
    print(tc.collect())


def assemble():
    import klayout.db as pya

    views = tc.views_dir()
    for macro in SLOTS.values():
        for ext in ("gds", "lef", "nl.v", "pnl.v"):
            if not os.path.exists(os.path.join(MACROS, f"{macro}.{ext}")):
                raise SystemExit(f"macros/{macro}.{ext} is missing")
    shutil.rmtree(OUT, ignore_errors=True)
    tc.assemble(TOP, OUT, {name: (MACROS, m) for name, m in SLOTS.items()}, views)
    layout = pya.Layout()
    layout.read(os.path.join(OUT, f"{TOP}.oas"))
    layout.write(os.path.join(OUT, f"{TOP}.gds"))
    run = tc.last_run()
    order = [SLOTS[name] for name, *_ in tc.SLOTS]
    nl = [read(os.path.join(OUT, f"{TOP}.v"))] + [read(os.path.join(MACROS, f"{m}.nl.v")) for m in order]
    pnl = [tc.rename_slots(read(os.path.join(run, "final", "pnl", f"{tc.container_name()}.pnl.v")), TOP, SLOTS)]
    pnl += [read(os.path.join(MACROS, f"{m}.pnl.v")) for m in order]
    with open(os.path.join(OUT, f"{TOP}.nl.v"), "w") as f:
        f.write("\n".join(nl))
    with open(os.path.join(OUT, f"{TOP}.pnl.v"), "w") as f:
        f.write("\n".join(pnl))
    with open(os.path.join(run, "final", "metrics.json")) as f:
        metrics = json.load(f)
    record = {
        "top": TOP,
        "container_run": os.path.relpath(run, HERE),
        "container_metrics": {k: metrics.get(k) for k in mc.SIGNOFF_METRICS},
        "slots": {name: {"macro": SLOTS[name], "select": tc.SELECT[name]} for name, *_ in tc.SLOTS},
    }
    with open(os.path.join(OUT, "BUILD.json"), "w") as f:
        json.dump(record, f, indent=2)
        f.write("\n")
    print(f"{OUT}: {TOP}.gds/.lef/.nl.v/.pnl.v from {record['container_run']}, slots " + ", ".join(order))


def lvs():
    run = tc.last_run()
    with open(os.path.join(run, "resolved.json")) as f:
        resolved = json.load(f)
    spice = list(resolved["CELL_SPICE_MODELS"]) + [SPICE_7T]
    for s in spice:
        if not os.path.exists(s):
            raise SystemExit(f"no SPICE models at {s}")
    shutil.rmtree(LVS, ignore_errors=True)
    os.makedirs(LVS)
    gds = os.path.join(OUT, f"{TOP}.gds")
    script = os.path.join(LVS, "extract.tcl")
    with open(script, "w") as f:
        f.write(mc.MAGIC_SCRIPT.format(gds=gds, readspice="\n".join(f"readspice {s}" for s in spice), top=TOP, out_dir=LVS))
    with open(os.path.join(LVS, "magic.log"), "w") as log:
        subprocess.run([os.environ.get("MAGIC", "magic"), "-dnull", "-noconsole", "-rcfile", resolved["MAGICRC"], script],
                       stdout=log, stderr=subprocess.STDOUT, stdin=subprocess.DEVNULL, cwd=LVS, check=True)
    if "SPICE netlist written" not in read(os.path.join(LVS, "magic.log")):
        raise SystemExit(f"Magic did not finish, see {LVS}/magic.log")
    netlist = os.path.join(OUT, f"{TOP}.pnl.v")
    lvs_script = os.path.join(LVS, "lvs.tcl")
    with open(lvs_script, "w") as f:
        f.write(f"set circuit1 [readnet spice {LVS}/{TOP}.spice]\n")
        f.write("set circuit2 [readnet verilog /dev/null]\n")
        for s in spice:
            f.write(f"readnet spice {s} $circuit2\n")
        f.write(f"readnet verilog {netlist} $circuit2\n")
        f.write(f'lvs "$circuit1 {TOP}" "$circuit2 {TOP}" {resolved["NETGEN_SETUP"]} {LVS}/lvs.rpt -blackbox -json\n')
    with open(os.path.join(LVS, "netgen.log"), "w") as log:
        subprocess.run([os.environ.get("NETGEN", "netgen"), "-batch", "source", lvs_script],
                       stdout=log, stderr=subprocess.STDOUT, stdin=subprocess.DEVNULL, cwd=LVS, check=True)
    report = read(os.path.join(LVS, "lvs.rpt"))
    ok = "Final result: Circuits match uniquely." in report
    print("\n".join([l for l in report.splitlines() if l.strip()][-12:]))
    print(f"LVS {TOP}: {'MATCH' if ok else 'MISMATCH'} ({LVS}/lvs.rpt)")
    sys.exit(0 if ok else 1)


def promote():
    dest = os.path.join(ROOT, "local_build")
    for sub, name in (("gds", f"{TOP}.gds"), ("lef", f"{TOP}.lef"), ("nl", f"{TOP}.nl.v"), ("pnl", f"{TOP}.pnl.v")):
        os.makedirs(os.path.join(dest, sub), exist_ok=True)
        shutil.copy(os.path.join(OUT, name), os.path.join(dest, sub, name))
    shutil.copy(os.path.join(OUT, "BUILD.json"), os.path.join(dest, "BUILD.json"))
    print(f"{dest}: gds/ lef/ nl/ pnl/ BUILD.json from {OUT}")


if __name__ == "__main__":
    actions = {"prepare": prepare, "check": check, "collect": collect, "assemble": assemble, "lvs": lvs, "promote": promote}
    if len(sys.argv) != 2 or sys.argv[1] not in actions:
        raise SystemExit(__doc__)
    try:
        actions[sys.argv[1]]()
    except mc.MicroTileError as e:
        raise SystemExit(f"error: {e}")
