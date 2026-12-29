#!/usr/bin/env python3
"""The container's harden: LibreLane's Classic flow with one step replaced.

    python3 flow.py --pdk-root <pdk> --pdk ihp-sg13cmos5l --scl sg13cmos5l_stdcell --run-tag c6 [--to Step.Id] config_merged.json

(inside the LibreLane nix shell; the Makefile's `container` target). OpenROAD.CutRows is
replaced by Project.CutRowsByOverlap (odb_cut_rows.py), which cuts the rows around the
slots by overlap alone: OpenROAD's cut_rows also drops a strip of rows between a macro and
the core edge shorter than three rows, and the tall slot leaves exactly two of the top
strip's rows above it, which the container needs (HARDEN.md c1-c3 and c6).
OpenROAD.TapEndcapInsertion is dropped: its tapcell cuts the rows again by OpenROAD's rule
before inserting, and this PDK has no tap or endcap cell for it to insert. Everything else
is the shuttle's flow on the shuttle's configuration (src/config.json).
"""
import os
import sys
from typing import List

from librelane.flows.classic import Classic
from librelane.steps import OpenROAD, Step
from librelane.steps.odb import OdbpyStep

HERE = os.path.dirname(os.path.abspath(__file__))


@Step.factory.register()
class CutRowsByOverlap(OdbpyStep):
    """OpenROAD.CutRows without its minimum strip height: odb_cut_rows.py"""
    id = "Project.CutRowsByOverlap"
    name = "Cut Rows (by overlap only)"
    config_vars = [v for v in OpenROAD.CutRows.config_vars if v.name in ("FP_MACRO_HORIZONTAL_HALO", "FP_MACRO_VERTICAL_HALO", "FP_PRUNE_THRESHOLD")]

    def get_script_path(self):
        return os.path.join(HERE, "odb_cut_rows.py")

    def get_command(self) -> List[str]:
        args = ["--halo-x", str(self.config["FP_MACRO_HORIZONTAL_HALO"]), "--halo-y", str(self.config["FP_MACRO_VERTICAL_HALO"])]
        if self.config["FP_PRUNE_THRESHOLD"] is not None:
            args += ["--min-width", str(self.config["FP_PRUNE_THRESHOLD"])]
        return super().get_command() + args


class ContainerFlow(Classic):
    # OpenROAD's tapcell cuts the rows again, by its own rule, before it inserts anything
    # (and LibreLane's tapcell.tcl runs it even with no tap or endcap cell: run c6 lost the
    # two rows there). This PDK has neither cell, so the step goes.
    Substitutions = {"OpenROAD.CutRows": CutRowsByOverlap, "OpenROAD.TapEndcapInsertion": None}


def main():
    args = sys.argv[1:]
    opts = {}
    rest = []
    i = 0
    while i < len(args):
        if args[i].startswith("--"):
            opts[args[i][2:]] = args[i + 1]
            i += 2
        else:
            rest.append(args[i])
            i += 1
    # the path, not the loaded dict: a file is read leniently (the shuttle's "0 0 202.08 154.98"
    # DIE_AREA string is converted), a dict is not
    cfg_path = os.path.abspath(rest[0])
    flow = ContainerFlow(cfg_path, design_dir=os.path.dirname(cfg_path), pdk_root=opts["pdk-root"], pdk=opts["pdk"], scl=opts["scl"])
    flow.start(tag=opts.get("run-tag"), **({"to": opts["to"]} if "to" in opts else {}))


if __name__ == "__main__":
    main()
