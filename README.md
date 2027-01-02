# A custom micro tile container with 7T Projects

[![gds](../../actions/workflows/gds.yaml/badge.svg)](../../actions/workflows/gds.yaml)
[![test](../../actions/workflows/test.yaml/badge.svg)](../../actions/workflows/test.yaml)
[![docs](../../actions/workflows/docs.yaml/badge.svg)](../../actions/workflows/docs.yaml)

This project is a test platform using Michael Bell's seven-track cell library 
([ihp-cmos5l-7t](https://github.com/MichaelBell/ihp-cmos5l-7t)).  It is a customization
of the Tiny Tapeout micro tile container with the following changes:

 - Allows metal 4 routing in the tiles with keepouts for the PDN stripes.
 - Combines the left two micro tiles into a single 1x2 micro tile.
 - Uses uio[7:6] to select the design instead of uio[1:0].
 - Delivers uio[6:0] controls to the 1x2 micro tile.
 - Enables the 1x2 micro tile using only uio[7] HIGH.

This enables a slightly larger micro tile with access to the Tiny Tapeout QSPI PMOD, with
the ability to access the flash and one of its PSRAMs using SPI or QSPI signalling. This is
possible because by design, setting uio[7] HIGH to select the 1x2 tile also forces the PSRAM B
Chip Enable HIGH, or inactive.

# The 7T Projects in the container

Within the container are three micro projects as a test of the new 7T library.

 - MicroMaze - A VGA demo ported from previous shuttle.
 - MicroCPU - A 4-bit bit-serial CPU also ported from previous shuttles.
 - TTLC - A Tiny Tapeout Logic Controller from my LISA designs in the 1x2 tile.

As this library has never been taped out, these will serve as functional tests of that library.
They are working projects on the library rather than comparisons against the IHP PDK or
characterization of the 7T library.  I have a comparison tile also for determining 7T
library cell characteristics against the PDK's cells here:
[7T characterization tile](https://github.com/kdp1965/ttihp27a-um-pettit-7t-char-quad).

Two tiles of this container go to the shuttle. The sister tile, 
[ttihp27a-um-pettit-micro-audio](https://github.com/kdp1965/ttihp27a-um-pettit-micro-audio),
holds ports of my MicroADPCM decoder in both PDK and 7T cells, along with a full uADPCM player
in the 1x2 slot using the 7T library.

![The assembled tile](docs/layout.png)

## The three tiles

| Select code | Slot | Design | Repository | Cells | Utilization |
| :---------- | :------------------ | :------------------------------------- | :------------------------------------------------------------------------------------------ | :-------- | :---------- |
| 1x | 1x2 | TTLC-lite | [ttihp27a-um-pettit-ttlc-7t](https://github.com/kdp1965/ttihp27a-um-pettit-ttlc-7t) | 10789 um2 | 83.4% |
| 01 | upper | MicroCPU | [ttihp27a-um-pettit-microcpu-7t](https://github.com/kdp1965/ttihp27a-um-pettit-microcpu-7t) |  3943 um2 | 79.2% |
| 00 | lower | Micro Maze | [ttihp27a-um-pettit-micro-maze-7t](https://github.com/kdp1965/ttihp27a-um-pettit-micro-maze-7t) |  3750 um2 | 75.3% |

The select code is the value of uio[7:6].  Utilization is of the slot's core after hardening.
The file `macros/SOURCES.md` records each run with the checks it passed.

## Tile selection and pin ownership

Unlike a standard Tiny Tapeout micro tile container, the two upper bidirectional pins uio[7:6]
are the container's select inputs. The selected slot receives the clock, the reset and the eight
inputs and drives the eight outputs. The other two slots see their clock, reset and inputs held low,
so they sit in reset.  The seven lower bidirectional pins belong to the 1x2 slot and are inputs
whenever a 1x1 micro slot is selected. With the Tiny Tapeout QSPI Pmod on the bidirectional port,
the 1x2 slot owns the flash and the first PSRAM, and its select code holds the second PSRAM's chip
select high. The datasheet has the select table, the pin table and the notes on switching between slots.

## The 1x2 micro tile

Since the shuttle's container code only knows 'micro' tile sizes, this repo adds the `tall/` directory.
It is a micro tile project like any other, on a tile of its own size:

| Property | Value | Notes |
| :------- | :------------------------------------------------------------------------------------------------- | :--------------------------------------------------------------------------------------------------- |
| DEF | 96.48 x 141.12 um | Slightly taller than 2 micro slots and 10.08 um wider |
| Core | 47 seven-track rows of 195 sites, 12934 um2 | 2.6 micro tile cores |
| Margins | Six sites on the left, one row at the bottom, none on the top and right | The left and bottom margins are the 1x1 tile's margin |
| Pins | 18 micro tile pins on the right edge in the upper half; 21 bidirectional pins on the top edge | All on Metal3 |
| Routing | Metal1 to Metal4, except a lane over each of the three Metal4 stripe pairs | The LEF obstructs the actual shapes, so the lanes stay free for the container's via arrays |
| Power | Metal3 straps 11.34 um from the bottom and every 15.12 um after, nine in all; a Metal2 stripe pair at each quarter point of the core | No rail is farther than a quarter of the core from a pair |

The files and targets that define it:

- The script `tall/harden/def_template_tall.py` writes the DEF template: the die, the rows and
  the pins.
- The script `tall/harden/configure.py` writes the LibreLane configuration, which is the micro
  tile's power grid with the stripe pitch for the wider core.
- Running `make -C tall/harden harden TAG=<tag> [DESIGN=<dir>]` hardens a design on the tile
  with the 7T library through the PDK overlay. The default design is `tall/src`, the slot's test
  design: a loopback and a counter on all 39 pins, and the first design the slot carried.
- The target `make -C tall/harden check RUN=<run>` is the slot's gate. It checks that the pins and the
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
(tt-support-tools `tt/micro_container.py`). The script `harden/tall_container.py` does the same
with that code for these slots. It writes the tall slot's placeholder with a jumper on every pin, reuses
the micro slot's placeholder, lays the three out and keeps the shuttle's checks. Each step is a
target of `harden/Makefile`:

1. Running `make -C harden check` tests the three tiles' views in `macros/` (GDS, LEF and netlists)
   against their slots: the pins and the power straps on the slot's template, the power
   labels and the Metal4 lanes.
2. Running `make -C harden prepare`, then `make -C harden container TAG=<tag>`, then
   `make -C harden collect` hardens the container with LibreLane 3.1.0rc1 on the PDK's cells
   and check it: every signoff metric at 0, nothing of the container inside a slot, and the
   power vias on every strap. The container run does not depend on which design is in a
   slot, so a new design needs only the steps below.
3. Running `make -C harden assemble` places the three tiles in the slots with the jumpers kept and
   writes one netlist of everything to `harden/out/`.
4. The targets `make -C harden lvs`, `make -C harden precheck` and `make -C harden gl` run netgen
   LVS of
   the assembled layout with both libraries' SPICE models, the shuttle's precheck, and the
   gate-level bench in `test/` on the assembled netlist with both libraries' Verilog models.
5. Running `make -C harden promote` copies the result to `local_build/`, which the gds workflow
   publishes through `custom_gds`.

**NOTE:** `make -C harden prepare` wipes `harden/build/`, the container's runs and views. Back
it up first when the current container run is the one `local_build/` was assembled on.

The source file `src/tt_um_pettit_7t_projects.v` is the container with the slot modules as black
boxes. It is the reference for what the tile does, it is what the container run synthesizes, and the
hardened tiles take the black boxes' place in the assembly.

## Repository layout

| Path | Contents |
| :------------------------ | :---------------------------------------------------------------------------------------- |
| `src/` | The container's RTL and its LibreLane configuration, the shuttle's |
| `info.yaml`, `docs/` | The datasheet (`docs/info.md`), the layout pictures and the social preview |
| `tall/` | The 1x2 micro tile: `src/` the slot's test design with its configuration and SDC, `harden/` the template, the configure script and the Makefile that hardens any design directory on the tile (`runs/` is gitignored), `test/` the test design's bench at RTL and gate level |
| `macros/` | The tiles' views and their provenance in `SOURCES.md`; `macros/rtl/` is a copy of the tiles' RTL for reference only |
| `harden/` | `flow.py` (LibreLane's flow with the cut-rows step replaced by `odb_cut_rows.py`, which cuts by overlap alone, and the tap step dropped), `tall_container.py` (the container), `build.py` (prepare, check, collect, assemble, lvs and promote; `TALL=` names the design in the 1x2 slot), the Makefile, `build/` (gitignored: the container's runs and views) and `out/` (the assembled tile) |
| `local_build/` | The published tile: `gds/`, `lef/`, `nl/` (the netlist the gds workflow submits and the gate-level test compiles) and `pnl/` (the powered netlist, for LVS) |
| `test/` | The gate-level bench of the assembled tile; it imports the TTLC-lite's bench and flash model from its repository beside this one (`TTLC_REPO`) |
| `lib/`, `tools/pdk_overlay.py` | The 7T library overlaid on the PDK (`make -C harden pdk`) |
| `tools/layout_png.py`, `tools/social_preview.py` | `docs/layout.png` and the social preview, drawn from the published GDS |
| `tt` | A symlink to a tt-support-tools checkout with the micro tile container (a329b99) |
