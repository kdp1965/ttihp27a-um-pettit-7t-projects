# The 7T projects tile: a custom micro tile container with a 1x2 slot

[![gds](../../actions/workflows/gds.yaml/badge.svg)](../../actions/workflows/gds.yaml)
[![test](../../actions/workflows/test.yaml/badge.svg)](../../actions/workflows/test.yaml)
[![docs](../../actions/workflows/docs.yaml/badge.svg)](../../actions/workflows/docs.yaml)

This repository holds a 1x1 Tiny Tapeout tile for the ttihp27a shuttle (IHP sg13cmos5l) that
carries three separately hardened designs. The tile is built like the shuttle's micro tile
container, which holds four micro tiles in two columns and connects one of them at a time to
the tile's pins. Here the left column is one slot two micro tiles high, with the seven
bidirectional pins the shuttle's container leaves unused brought to it, and the right column
holds two micro tiles as the shuttle's does. Every design is hardened in Michael Bell's
seven-track cell library ([ihp-cmos5l-7t](https://github.com/MichaelBell/ihp-cmos5l-7t),
`sg13cmos5l7t`). The designs are working projects on the library rather than comparisons; the
comparison against the PDK's cells is the
[7T characterization tile](https://github.com/kdp1965/ttihp27a-um-pettit-7t-char-quad).

Two tiles of this container go to the shuttle:

- This repository is the **projects tile**. It holds the TTLC-lite in the 1x2 slot and the
  MicroCPU and the Micro Maze in the micro slots.
- The sister tile, [ttihp27a-um-pettit-micro-audio](https://github.com/kdp1965/ttihp27a-um-pettit-micro-audio),
  was split from this repository on 2026-12-30 with its history. It holds the uADPCM player
  in the 1x2 slot and the Micro ADPCM decoder in both micro slots, once in the PDK's cells
  and once in the 7T library.

`docs/info.md` is the datasheet. It describes the select, the ownership of every pin and how
to test each design. `HARDEN.md` is the log of how the tile was built, run by run.

![The assembled tile](docs/layout.png)

## The three tiles

| Select code | Slot | Design | Repository | Run | Cells | Utilization |
| :---------- | :------------------ | :------------------------------------- | :------------------------------------------------------------------------------------------ | :--------------- | :-------- | :---------- |
| 1x | tall (left, 1x2) | TTLC-lite, `tt_um_pettit_ttlc_7t` | [ttihp27a-um-pettit-ttlc-7t](https://github.com/kdp1965/ttihp27a-um-pettit-ttlc-7t) | l12, 2026-12-30 | 10789 um2 | 83.4% |
| 01 | proj4 (upper right) | MicroCPU, `tt_um_pettit_microcpu_7t` | [ttihp27a-um-pettit-microcpu-7t](https://github.com/kdp1965/ttihp27a-um-pettit-microcpu-7t) | t9, 2026-12-30 | 3943 um2 | 79.2% |
| 00 | proj2 (lower right) | Micro Maze, `tt_um_pettit_micro_maze_7t` | ttihp27a-um-pettit-micro-maze-7t | t2, 2026-12-30 | 3750 um2 | 75.3% |

The select code is the value of the two upper bidirectional pins, the upper pin first; the
datasheet explains it. Utilization is of the slot's core after the flow. `macros/SOURCES.md`
records each run with the checks it passed. The uADPCM player, the other 1x2 design
([ttihp27a-um-pettit-adpcm-player-7t](https://github.com/kdp1965/ttihp27a-um-pettit-adpcm-player-7t)),
was first built in this repository on 2026-12-29 and now lives in its own repository and in
the micro audio tile.

## Tile selection and pin ownership

The two upper bidirectional pins are the container's select inputs, and the chip never drives
them. The selected slot receives the clock, the reset and the eight inputs and drives the eight
outputs. The other two slots see their clock, reset and inputs held low, so they sit in reset.
The seven lower bidirectional pins belong to the 1x2 slot and are inputs whenever a micro slot
is selected. With the Tiny Tapeout QSPI Pmod on the bidirectional port, the 1x2 slot owns the
flash and the first PSRAM, and its select code holds the second PSRAM's chip select high. The
datasheet has the select table, the pin table and the notes on switching between slots.

## The 1x2 micro tile

`tall/` is a micro tile project like any other, on a tile of its own size:

| Property | Value | Notes |
| :------- | :------------------------------------------------------------------------------------------------- | :--------------------------------------------------------------------------------------------------- |
| Die | 96.48 x 141.12 um | 86.40 + 10.08 um wide; as high as two micro slots, the 1.80 um gap between them and two of the container's three rows above them |
| Core | 47 seven-track rows of 195 sites, 93.60 x 138.18 um, 12934 um2 | 2.6 micro tile cores |
| Margins | Six sites on the left, one row at the bottom, none on the top and right | The left and bottom edges are the 1x1 tile's own; on the top and right the container's halo keeps 1.8 um free |
| Pins | 18 micro tile pins on the right edge in the upper half; 21 bidirectional pins on the top edge in three groups of seven | All on Metal3. The top groups sit between the container's Metal4 power stripe pairs |
| Routing | Metal1 to Metal4, except a lane over each of the three Metal4 stripe pairs | The LEF obstructs the actual shapes, so the lanes stay free for the container's via arrays |
| Power | Metal3 straps 11.34 um from the bottom and every 15.12 um after, nine in all; a Metal2 stripe pair at each quarter point of the core, 26.28 and 73.08 um from the left edge | No rail is farther than a quarter of the core from a pair |

The files and targets that define it:

- `tall/harden/def_template_tall.py` writes the DEF template: the die, the rows and the pins.
- `tall/harden/configure.py` writes the LibreLane configuration, which is the micro tile's
  power grid with the stripe pitch for the wider core.
- `make -C tall/harden harden TAG=<tag> [DESIGN=<dir>]` hardens a design on the tile with the
  7T library through the PDK overlay. The default design is `tall/src`, the slot's test
  design: a loopback and a counter on all 39 pins, and the first design the slot carried.
- `make -C tall/harden check RUN=<run>` is the slot's gate. It checks that the pins and the
  power straps are exactly where the container expects them and that no Metal4 of the design
  lies in a stripe lane.

A design that lives in its own repository, such as the TTLC-lite or the uADPCM player, carries
a copy of the template and the configure script in its `harden/` with the same Makefile
targets. There, `make -C harden check RUN=<run>` calls this repository's
`harden/tall_container.py`, and `make -C harden promote RUN=<run>` writes the views that the
container's `macros/` takes.

## How the tile is built

The shuttle puts micro tiles into its container by hardening the container once with
placeholder slots and then swapping the placeholders for the micro tiles' layouts
(tt-support-tools `tt/micro_container.py`). `harden/tall_container.py` does the same with that
code for these slots. It writes the tall slot's placeholder with a jumper on every pin, reuses
the micro slot's placeholder, lays the three out and keeps the shuttle's checks. Each step is a
target of `harden/Makefile`:

1. `make -C harden check` tests the three tiles' views in `macros/` (GDS, LEF and netlists)
   against their slots: the pins and the power straps on the slot's template, the power
   labels and the Metal4 lanes.
2. `make -C harden prepare`, then `make -C harden container TAG=<tag>`, then
   `make -C harden collect` harden the container with LibreLane 3.1.0rc1 on the PDK's cells
   and check it: every signoff metric at 0, nothing of the container inside a slot, and the
   power vias on every strap. The container run does not depend on which design is in a
   slot, so a new design needs only the steps below.
3. `make -C harden assemble` places the three tiles in the slots with the jumpers kept and
   writes one netlist of everything to `harden/out/`.
4. `make -C harden lvs`, `make -C harden precheck` and `make -C harden gl` run netgen LVS of
   the assembled layout with both libraries' SPICE models, the shuttle's precheck, and the
   gate-level bench in `test/` on the assembled netlist with both libraries' Verilog models.
5. `make -C harden promote` copies the result to `local_build/`, which the gds workflow
   publishes through `custom_gds`.

**NOTE:** `make -C harden prepare` wipes `harden/build/`, the container's runs and views. Back
it up first when the current container run is the one `local_build/` was assembled on.

`src/tt_um_pettit_7t_projects.v` is the container with the slot modules as black boxes. It is
the reference for what the tile does, it is what the container run synthesizes, and the
hardened tiles take the black boxes' place in the assembly.

## Repository layout

- `src/` holds the container's RTL and its LibreLane configuration, the shuttle's. `info.yaml`
  and `docs/info.md` are the datasheet.
- `tall/` is the 1x2 micro tile: `src/` the slot's test design with its configuration and
  SDC, `harden/` the template, the configure script and the Makefile that hardens any design
  directory on the tile (`runs/` is gitignored), and `test/` the test design's bench at RTL
  and gate level.
- `macros/` holds the tiles' views and their provenance in `SOURCES.md`. `macros/rtl/` is a
  copy of the tiles' RTL for reference only.
- `harden/` holds `flow.py` (LibreLane's flow with the cut-rows step replaced by
  `odb_cut_rows.py`, which cuts by overlap alone, and the tap step dropped),
  `tall_container.py` (the container), `build.py` (prepare, check, collect, assemble, lvs and
  promote; `TALL=` names the design in the 1x2 slot), the Makefile, `build/` (gitignored: the
  container's runs and views) and `out/` (the assembled tile).
- `local_build/` is the published tile: `gds/`, `lef/`, `nl/` (the netlist the gds workflow
  submits and the gate-level test compiles) and `pnl/` (the powered netlist, for LVS).
- `test/` is the gate-level bench of the assembled tile. It imports the TTLC-lite's bench and
  flash model from its repository beside this one (`TTLC_REPO`).
- `lib/` and `tools/pdk_overlay.py` overlay the 7T library on the PDK (`make -C harden pdk`).
- `tools/layout_png.py` and `tools/social_preview.py` draw `docs/layout.png` and the social
  preview from the published GDS.
- `tt` is a symlink to a tt-support-tools checkout with the micro tile container (a329b99).
