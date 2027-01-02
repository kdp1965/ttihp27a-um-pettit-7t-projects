# How the tile is built

This tile is a customized version of Tiny Tapeout's micro tile container. The [README](README.md)
describes the three designs in it, and [`HARDEN.md`](HARDEN.md) is the log of every layout run.

The container differs from the shuttle's in five ways:

- It allows Metal4 routing in the slots, with keepouts for the power stripes.
- It combines the left two micro tiles into a single 1x2 micro tile.
- It uses `uio[7:6]` to select the design instead of `uio[1:0]`.
- It connects `uio[6:0]` to the 1x2 micro tile.
- It selects the 1x2 micro tile with `uio[7]` alone.

The 1x2 slot is therefore larger than two micro tiles and can use the flash and one PSRAM of the Tiny
Tapeout QSPI Pmod. Selecting it drives `uio[7]` high, which also keeps the Pmod's second PSRAM off.

## The slots

| | 1x2 slot | Micro slot | Notes |
| :--------------- | :---------------------------------- | :------------------------------ | :------------------------------------------ |
| Tile size | 96.48 x 141.12 um | 86.40 x 68.04 um | The 1x2 slot spans two micro slots, the gap between them, two of the container's rows above them and 10.08 um of the spine |
| Core | 47 seven-track rows of 195 sites, 12934 um2 | 21 rows of 168 sites, 4979 um2 | 2.6 micro cores |
| Pins | 39 on Metal3: 18 on the right edge facing the spine, 21 on the top edge | 18 on Metal3, on the edge facing the spine | The 21 top pins are the bidirectional in, out and enable signals in three groups of seven |
| Routing | Metal1 to Metal4, except a lane over each pair of the container's Metal4 power stripes | The same | The container routes no Metal4 signal of its own over a slot |
| Power | Metal3 straps every 15.12 um, a Metal2 stripe pair at each quarter point of the core | Metal3 straps every 15.12 um, two Metal2 stripe pairs | The container's Metal4 stripes cross the slots and feed the straps through vias |

![TTLC on the 1x2 tile](docs/tall_layout.png)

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

A design that lives in its own repository, such as the TTLC or the uADPCM player, carries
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
   and checks it: every signoff metric at 0, nothing of the container inside a slot, and the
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
| `info.yaml`, `docs/` | The datasheet, the layout pictures and the social preview. The tool `tools/build_datasheet.py` writes `docs/info.md` from `docs/tile.md` and the three projects' own datasheets |
| `tall/` | The 1x2 micro tile: `src/` the slot's test design with its configuration and SDC, `harden/` the template, the configure script and the Makefile that hardens any design directory on the tile (`runs/` is gitignored), `test/` the test design's bench at RTL and gate level |
| `macros/` | The tiles' views and their provenance in `SOURCES.md`; `macros/rtl/` is a copy of the tiles' RTL for reference only |
| `harden/` | `flow.py` (LibreLane's flow with the cut-rows step replaced by `odb_cut_rows.py`, which cuts by overlap alone, and the tap step dropped), `tall_container.py` (the container), `build.py` (prepare, check, collect, assemble, lvs and promote; `TALL=` names the design in the 1x2 slot), the Makefile, `build/` (gitignored: the container's runs and views) and `out/` (the assembled tile) |
| `local_build/` | The published tile: `gds/`, `lef/`, `nl/` (the netlist the gds workflow submits and the gate-level test compiles) and `pnl/` (the powered netlist, for LVS) |
| `test/` | The gate-level bench of the assembled tile; it imports the TTLC's bench and flash model from its repository beside this one (`TTLC_REPO`) |
| `lib/`, `tools/pdk_overlay.py` | The 7T library overlaid on the PDK (`make -C harden pdk`) |
| `tools/layout_png.py`, `tools/social_preview.py` | `docs/layout.png` and the social preview, drawn from the published GDS |
| `tt` | A symlink to a tt-support-tools checkout with the micro tile container (a329b99) |
