# The 7T projects tile: a custom micro tile container with a 1x2 slot

[![gds](../../actions/workflows/gds.yaml/badge.svg)](../../actions/workflows/gds.yaml)
[![test](../../actions/workflows/test.yaml/badge.svg)](../../actions/workflows/test.yaml)
[![docs](../../actions/workflows/docs.yaml/badge.svg)](../../actions/workflows/docs.yaml)

A 1x1 Tiny Tapeout tile for the ttihp27a shuttle (IHP sg13cmos5l) built like the shuttle's
micro tile container, with one change: the left column, two micro tile slots in the
shuttle's container, is one slot here, two slots high and 10 um wider, with the six uio
pins the container leaves unused brought to it. The right column holds two micro tiles as
the shuttle's container does. All three tiles are hardened in Michael Bell's seven-track cell
library ([ihp-cmos5l-7t](https://github.com/MichaelBell/ihp-cmos5l-7t), `sg13cmos5l7t`):
working designs on the library, not comparisons (the comparison tile is
[ttihp27a-um-pettit-7t-char-quad](https://github.com/kdp1965/ttihp27a-um-pettit-7t-char-quad)).
Two tiles of this container go to the shuttle. This repository is the **ADPCM tile**: the
uADPCM player in the 1x2 slot and the Micro ADPCM decoder in both micro slots, once in the
PDK's cells and once in the 7T library. The second tile holds the TTLC-lite in the 1x2 slot,
the MicroCPU's 7T port and a third 7T experiment.

| select (`uio_in[7:6]`) | slot | tile | repository |
|---|---|---|---|
| 3 | tall (left, 96.48 x 138.18 um) | `tt_um_pettit_adpcm_player_7t`: a uADPCM audio player from the QSPI Pmod's flash on the audio Pmod, hardened and proven in the container as `player/` of this repository before it got its own (`macros/` still holds that run, p10, under the old name; the slot is `tt_um_pettit_tall_test`, `tall/`, a loopback and a counter on all 36 pins that proved the integration, until the player is re-hardened under its new name) | [ttihp27a-um-pettit-adpcm-player-7t](https://github.com/kdp1965/ttihp27a-um-pettit-adpcm-player-7t); `tall/` here |
| 0 | proj2 (lower right) | `tt_um_pettit_adpcm_7t`: the Micro ADPCM decoder with a 1 MHz PWM output, 7T cells | ttihp27a-um-pettit-adpcm-7t |
| 1 | proj4 (upper right) | `tt_um_pettit_adpcm`: the same decoder in the PDK's cells (planned; `macros/` holds `tt_um_pettit_microcpu_7t`, the 4-bit MicroCPU, there now) | ttihp27a-um-pettit-adpcm |
| 2 | (none) | `uo_out` reads 0 | |

The other 1x2 design, the TTLC-lite ([ttihp27a-um-pettit-ttlc-7t](https://github.com/kdp1965/ttihp27a-um-pettit-ttlc-7t)),
was built here too (`ttlc/`, 2026-12-29/30) and goes to the second tile.

Only the selected tile gets `clk`, `rst_n` and `ui_in` and drives `uo_out`. `uio[5:0]`
(in, out and enable) belong to the tall tile and are inputs while another tile is selected.
With the QSPI Pmod on uio, the select value 3 also holds the two PSRAMs' chip selects
high, so the flash on `uio[5:0]` is the tall tile's.

## The 1x2 micro tile

`tall/` is a micro tile project like any other, on a tile of its own size: 96.48 x 138.18
um (86.40 + 10.08 wide; as tall as two slots and the container's gap less one of the
container's three rows above it, which it took - the container cuts its rows by overlap
alone, HARDEN.md), with the shuttle's margins only on the edges that are the 1x1 tile's own
(six sites on the left, one row at the bottom) and none on the top and right, where the
container's halo keeps 1.8 um free: 46 seven-track rows of 195 sites (a core of 12658 um2,
2.5 micro tiles), routing up to Metal3, a pair of Metal2 power stripes at each end of the
core (the micro tile's, the right pair moved to the wider tile's edge) and its Metal3 power straps 11.34 um from the bottom and every 15.12 after (nine
of them). Its pins are on Metal3: the micro tile's 18 (`clk`, `rst_n`, `ui_in`, `uo_out`)
on the right edge in the upper half, facing the upper right slot's, and `uio_in[5:0]`,
`uio_out[5:0]`, `uio_oe[5:0]` on the top edge in three groups of six between the
container's Metal4 power stripes. `tall/harden/def_template_tall.py` writes the DEF template (the die, the rows, the
pins), `tall/harden/configure.py` the LibreLane configuration (the micro tile's power grid
with the stripe pitch for the wider core), and `make -C tall/harden harden TAG=` hardens
the design in `tall/src` with the 7T library through the PDK overlay. `make check RUN=`
there is the slot's gate: the pins and the straps exactly where the container expects them.
The slot's real designs have repositories of their own (ttihp27a-um-pettit-adpcm-player-7t,
ttihp27a-um-pettit-ttlc-7t), each with a copy of the template and configure in its `harden/`
and the same Makefile targets; `make -C harden check RUN=` there calls this repository's
`harden/tall_container.py`, and `make -C harden promote RUN=` writes the views this
repository's `macros/` takes.

## How the tile is built

The shuttle puts micro tiles into its container by hardening the container once with
placeholder slots and then swapping the placeholders for the micro tiles' layouts
(tt-support-tools `tt/micro_container.py`). `harden/tall_container.py` does the same with
that code for these slots: it writes the tall slot's placeholder (the interface above,
with a jumper on every pin: the side pins' as the shuttle's, the top pins' turned upward),
reuses the micro slot's, lays the three out, and keeps the shuttle's checks. The steps:

1. `macros/`: the three tiles' hardened views (GDS, LEF, netlists); `macros/SOURCES.md`
   says where each came from. `make -C harden check` runs each against its slot.
2. `make -C harden prepare`, `container TAG=`, `collect`: the container hardened with
   LibreLane 3.1.0rc1 on the PDK's cells and checked (every signoff metric 0, nothing of
   the container inside a tile, the power vias on every strap).
3. `make -C harden assemble`: the container with the three tiles in the slots and the
   jumpers kept; one netlist of everything.
4. `make -C harden lvs`, `precheck`, `gl`: netgen LVS of the assembled layout with both
   libraries' SPICE models, the shuttle's precheck, and the gate-level bench (`test/`) on
   the assembled netlist with both libraries' Verilog models.
5. `make -C harden promote`: `local_build/`, which the gds workflow publishes through
   `custom_gds`.

`HARDEN.md` is the log. `src/tt_um_pettit_7t_projects.v` is the container with the slot
modules as black boxes, the reference for what the tile does; it is what the container run
synthesizes (the mux), and the tiles take the black boxes' place in the assembly.

## Layout

- `src/` the container's RTL and its LibreLane configuration (the shuttle's); `info.yaml`,
  `docs/info.md` the datasheet
- `tall/` the 1x2 micro tile: `src/` (the test design, its configuration and SDC),
  `harden/` (the template, configure, the Makefile that hardens any design directory on
  the tile: `DESIGN=`; `runs/` gitignored), `test/` (the test design's bench, RTL and
  gate level)
- `macros/` the three tiles' views and their provenance (`SOURCES.md`); `macros/rtl/` the
  two micro tiles' RTL for reference
- `harden/` `flow.py` (LibreLane's flow with the cut-rows step replaced by `odb_cut_rows.py`,
  which cuts by overlap alone, and the tap step dropped), `tall_container.py` (the container), `build.py` (prepare, check, collect,
  assemble, lvs, promote; `TALL=` names the design in the 1x2 slot), the Makefile, `build/`
  (gitignored: the container's runs and views), `out/` (the assembled tile)
- `local_build/` the published tile: `gds/`, `lef/`, `nl/` (the netlist the gds workflow
  submits and the gate-level test compiles), `pnl/` (the powered one, for LVS)
- `test/` the gate-level bench of the assembled tile (it imports the player's
  `player_bench.py` from the player's repository beside this one)
- `lib/`, `tools/pdk_overlay.py`: the 7T library overlaid on the PDK (`make -C harden pdk`)
- `tt` a symlink to a tt-support-tools checkout with the micro tile container (a329b99)
