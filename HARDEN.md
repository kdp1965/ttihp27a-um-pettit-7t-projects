# Building the projects tile

The 1x1 tile `tt_um_pettit_7t_projects` is the shuttle's micro tile container with its
left column made one slot two micro tiles high, holding Ken's designs on Michael Bell's
sg13cmos5l7t library: the TTLC-lite on the 1x2 micro tile on the left, the MicroCPU's port
and a third 7T design (the Micro ADPCM's port until then) on the right. Its sister,
ttihp27a-um-pettit-micro-audio (split from this repository on 2026-12-30), is the same
container holding the uADPCM player and the Micro ADPCM in both libraries. The characterization tile (ttihp27a-um-pettit-7t-char-quad) is the
shuttle's container unchanged; this one is the next step, a container of our own.

## The geometry (2026-12-29)

The shuttle's container (tt-support-tools `micro_container.py` at a329b99, the `tt`
symlink) is a 1x1 (202.08 x 154.98 um) with four 86.40 x 68.04 micro tile slots: at
(0, 0) and (0, 69.84) upright, at (115.68, 0) and (115.68, 69.84) mirrored so every tile's
pins face the spine between the columns. Each slot is a placeholder macro 87.60 wide: the
tile, then a jumper on every one of its 18 Metal3 pins (the pin extended 0.6 um out of the
tile, a Via3 up to a Metal4 bridge running 1.26 um upward, a Via3 down onto a 0.6 x 0.29
Metal3 landing pad, the placeholder's pin). The container's Metal4 power stripes (2.1 um,
pairs every 30 um at x 12.88/16.98 + 30k) cross the slots and connect to the tiles' Metal3
straps (11.34 + 15.12k) through vias; the container's own cells live in the strip above the
slots (y 137.88 to 151.20) and in the spine.

What this tile changes:

- the left column is one slot: the tile 96.48 x 138.18 (86.40 + 10.08, twenty-one more
  sites; two slots and the 1.80 gap plus one of the container's rows, see c3 and c6
  below), at (0, 0) upright. The spine's left edge moves from
  87.60 to 97.68; the Metal4 stripe pair in the spine (102.88/106.98) stays clear of both
  sides' landing pads (97.08-97.68 and 114.48-115.08).
- the tall tile's 18 micro tile pins sit on its right edge in the upper half (clk at
  69.30, every 3.78 to uo_out[7] at 133.56, 1.68 below the top as the template's), facing
  the upper right tile's; the lower leg's slot is gone.
- its 18 uio pins (in, out, oe x 6) sit on its top edge, in three groups of six
  at a 2.88 um pitch (x 21.12-35.52, 51.36-65.76, 79.68-94.08) between the Metal4 stripe
  pairs over the tile (12.88/16.98, 42.88/46.98, 72.88/76.98). Their jumpers are the
  shuttle's turned upward: the pin extended 0.6 above the tile, Via3, a Metal4 bridge
  (Metal4 is the vertical layer) 1.26 up, Via3, the landing pad 2.15 above the tile's top
  edge. The placeholder is 97.68 x 140.33.
- the select moves to uio_in[7:6] (3 the tall tile, 0 and 1 the right tiles, 2 nothing),
  and uio[5:0] are wired to the tall tile. With the QSPI Pmod, 3 deselects the PSRAMs.
- the tall tile's power grid is the micro tile's on seven-track rows: the Metal3 straps at
  11.34 + 15.12k (PDN_HOFFSET 8.40 on the 2.94 um margin row, nine straps to 132.30), a
  Metal2 stripe pair at each end of the core: the left pair at 3.84/5.76 (PDN_VOFFSET
  0.96 from the core's left edge, as the micro tile's), the right pair at 93.60/95.52,
  its outer stripe 0.36 um inside the die's right edge as the left pair's is inside the
  core's left edge (PDN_VPITCH 89.76; runs up to t4 and p9 had 86.88 = the micro tile's
  76.8 plus the extra width, which left the right pair at 90.12/92.04, 3.24 um short of
  the edge with a strip of seven sites beyond it: Ken, 2026-12-29, "the stripe should
  have moved also"; t5 and p10 are the first runs with it at the edge).
- the tile's margins (2026-12-29, Ken: "maximize the tile's placeable area; there is no
  reason to limit placement at the bottom or on the edges, the clearance is outside the
  tile"): the shuttle's six sites / one row stay on the left and bottom edges, which are the
  1x1 tile's own edges (the neighbouring tile is outside them; the shuttle's 1x1 template
  keeps 2.88 / 3.78 there, the micro tiles 2.88 / 2.94); the top and right margins are gone,
  the container's halo keeps 1.8 um free of cells there and its routing stays 0.4-0.6 out.
  The rows reach the right edge (195 sites, the pins on Metal3 above the last cells) and
  the top edge, where the top rail and the Metal2 stripes overhang the tile by 0.22 um,
  inside the jumper band. Taking the left and bottom margins too would add six sites and
  one row (about 675 um2, 5%); it is Ken's call, not the shuttle's template's.

`harden/tall_container.py` holds it: the slots, the tall interface (read from
`tall/harden/def_template_tall.py`, as the tools read the micro template), the tall
placeholder, the container configuration (the right column's obstructions as the shuttle's,
the tall slot's box with the same clearances, the power connections of three instances),
`check_views` and `assemble` for the three slots, and `check_tile` (the shuttle's
`check_micro_tile` against a given interface) for the tall tile. The micro slots use the
shuttle's code unchanged.

## The 1x2 micro tile's first design: tt_um_pettit_tall_test, runs t1 to t4 (2026-12-29)

A 24-bit counter and a loopback on all 36 pins (`tall/src`), hardened with the Micro ADPCM
port's recipe (`tall/src/config.json`: density 80, AREA 0, the hold uncertainty at 0.05 in
the SDC, no delay cells, buf_2/buf_4 clock tree, no clock NDR, slew margin 35%) at 20 ns.
t1, on the 137.88 um tile: clean in one run, 211 cells, 1636 um2, 13.9% of the 11673 um2
core, every signoff metric 0, hold +0.135 ns, setup +11.2 ns; the straps at 11.34 ...
132.30 (x 2.88-93.60), the Metal2 pairs at 3.84/5.76 and 90.72/92.64; `make check
RUN=runs/t1` (the slot's gate) OK; the gate-level bench 2/2. t2, on the 135.24 um tile
with the right pins from 69.30: the same 211 cells, clean, hold +0.139 ns, setup +11.2;
pdngen puts a ninth strap on the core's top edge (131.70-132.90, centred on 132.30: it
places a strap whose centre is inside the core, where the shuttle's interface function
wants the whole strap inside; `tall_interface()` follows pdngen), and the slot's gate and
the bench pass. t3, the first on the 138.18 um tile without top and right margins: LibreLane
makes the rows from the die and the margin multipliers, not from the template's ROW lines,
so it got 45 rows of 189 sites (the config's 6/6/1/1); configure.py now sets the multipliers
from the template's margins. t4: 46 rows of 195 sites, a core of 12658 um2 (t2: 11673),
clean, 215 cells, 1633 um2, 12.9%, hold +0.138 ns, setup +11.2; nine straps 2.88-96.48, the
Metal2 pairs at 3.84/5.76 and 90.72/92.64 (2.72 to 138.40: the top rail is centred on the
tile's top edge); the slot's gate and the bench pass. Its views are
`macros/tt_um_pettit_tall_test.*`.

## The second design for the 1x2 micro tile: the uADPCM player (2026-12-29)

Moved on 2026-12-30 to its own repository,
[ttihp27a-um-pettit-adpcm-player-7t](https://github.com/kdp1965/ttihp27a-um-pettit-adpcm-player-7t)
(its HARDEN.md holds this section verbatim: the runs ps1, ps2, p1 to p11, the breakout, the
host mode, the ABC area script and its reproducibility, the stripes-at-the-edge verdict, the
IR drop, p10 = the macro). The design was `player/` here, the module
`tt_um_pettit_adpcm_player`; it is `tt_um_pettit_adpcm_player_7t` there and will be re-hardened under that name for
`macros/`. Its run directories (ps1, ps2, p1 to p11, the `s_` synthesis trials) and their
logs moved with it on 2026-12-30, from this checkout's `tall/harden/` to that repository's
`harden/` (gitignored there too); `tall/harden/runs/` keeps t1 to t5. Ken's decision of
2026-12-30: this tile holds the player in the 1x2 slot and
the Micro ADPCM in both micro slots, in the PDK's cells (ttihp27a-um-pettit-adpcm) and in the
7T library (ttihp27a-um-pettit-adpcm-7t); a second tile of the same container holds the
TTLC-lite, the MicroCPU's 7T port and a third 7T experiment.

## Multi-bit flops (2026-12-29): on the branch dfxtp2

Ken asked whether the flow could use 2-bit and 4-bit flops if Michael added them to the 7T
library. The stub-cell trial of OpenROAD's `cluster_flops` on the player, the two-bit dfxtp
built in a clone of Michael's generator (30 sites against 32, every check of his passing),
the census that bounds the saving at about 1% of cell area with the clock tree as the open
question, and the decision to stop there are all on the branch `dfxtp2` of this repository
(HARDEN.md, `docs/dfxtp2_1.png`, `tall/harden/mbff/`), kept off main at Ken's word.

## The container

- **c1**: the shuttle's container configuration with the three slots. Every step through
  routing ran (the mux: 97 cells), but the IR drop report found the grid in two islands:
  the left Metal4 stripes hang on the tall tile's straps only. In the shuttle's container
  the standard cell rows above the slots run the whole width and their Metal1 rails tie
  every stripe together; here the tall slot's box reaches 140.03 um, and OpenROAD's
  cut_rows keeps rows above a macro only if three fit between its halo (1.8) and the core
  top (151.20): 9.4 um is two and a half, so the rows of the top strip start at the spine
  (x 99.84), and nothing on the left connects to the right. (The shuttle's own sky130
  container has this problem too and solves it with a Metal3 strap pair across the top
  strip, `pdn_cfg.tcl`.)
- **c2**: that strap pair for IHP (0.6 wide, 0.4 apart, centres at 142.00 / 143.00): the
  power grid step refused it. PDN-0178, a remaining channel on Metal1 for VPWR over the
  top-right rows: the VGND strap's top (143.30) came within 0.12 of the VPWR rail at
  143.64, closer than Metal3 allows, so pdngen dropped that rail's via stacks to the Metal4
  stripes and could not repair the channel.
- **c3**: the pair moved midway between the rails at 139.86 and 143.64 (centres 141.25 /
  142.25, PDN_HOFFSET 137.47), 0.9 um from each rail's via patch, 0.3 above the tall
  slot's halo. The grid was whole, but the router left 8 shorts: the clock and three other
  nets ran horizontally on Metal4 over the upper right tile (where Metal1-3 are the tile's)
  across the container's Metal4 power stripes, which no detailed routing can fix. Global
  routing had finished with overflow (Metal2 90% used, Metal3 128 overflow): with no rows
  above the tall tile, every uio mux gate sat across the spine, and the 24 uio_out/uio_oe
  nets crossed the strip above the tall tile twice each (tile pin to gate, gate to the
  1x1's pins at x 37-91) on Metal3's thirty tracks, plus 18 uio nets down the 16.8 um
  spine. The strip above the tall tile has to hold cells: the tile is made 2.64 um shorter
  (135.24: 46 seven-track rows, the core unchanged at 44), the slot box ends at 137.39 and
  cut_rows keeps the three rows above it (as above the shuttle's upper slots, whose boxes
  end at 137.88). The strap pair goes again (the rails tie the stripes, as in the shuttle's
  container; `harden/attic/pdn_cfg.tcl` keeps it), the right pins move down to 69.30.
- **c4**: the container on the 135.24 tall slot, the shuttle's configuration unchanged:
  clean. 114 cells (25 of them above the tall tile now), every signoff metric 0, hold
  +7.9 ns, setup +10.1 ns at 20 ns, 5726 um of wire (c3: 10872); global routing at
  Metal2 66% / Metal3 35% with a little overflow the detailed router cleared. The
  placeholder still had eight straps; c5 is the same run with nine. The c4 assembly went
  through the whole chain as a rehearsal: `collect` (the container's guarantees hold),
  `assemble`, LVS "Circuits match uniquely" (Magic extraction against the powered
  netlist with both libraries' SPICE models), the shuttle's precheck passed, the
  gate-level bench 5/5 once its ADPCM checks read `uo_out[5:0]` as a string (the PWM flop
  has no reset: `uo_out[7:6]` are X in reset, as in that tile's own bench).
- **c5** (the promoted run): the nine-strap placeholder, otherwise c4. Clean: 114 cells,
  1243 um2 (34.5% of the strip and spine rows), every signoff metric 0, hold +7.9 ns,
  setup +10.1 ns at 20 ns, 5934 um of wire, global routing Metal2 67% / Metal3 37% / Metal4
  34% with a little overflow the detailed router cleared. The chain on it: `collect` OK (the
  container's shapes out of the tiles, a Via3 from a stripe of the right net on every one of
  the 9 + 4 + 4 straps), `assemble` (tall test t2, ADPCM t1, MicroCPU t4), LVS "Circuits
  match uniquely", the precheck passed, the gate-level bench 5/5 (the tall loopback and
  counter, the ADPCM's reset, idle PWM, eight codes and PWM high time, 400 random MicroCPU
  words, the selection). PROMOTED to `local_build/` 2026-12-29 (superseded by c7 the same
  day).
- **c6** (the 138.18 tile, slot box top 140.33; the flow's cut-rows step replaced,
  `flow.py`): OpenROAD's cut_rows removes a strip of rows between a macro and the core
  edge whose whole rows stack up to less than its minimum row height, which in the
  installed build (lln-26.4.post5) comes to three rows on this library even with no
  endcap cell (a probe on c5's floorplan: a slot box top of 140.03 or 141.17 with a halo of
  1.8, 1.0 or 0.5 left no row above the slot). `Project.CutRowsByOverlap`
  (`odb_cut_rows.py`) cuts by overlap alone and left rows 37 and 38 whole with row 36's
  right part. Then OpenROAD.TapEndcapInsertion cut them again: `tapcell` runs cut_rows
  itself before inserting (and LibreLane's tapcell.tcl runs it even with WELLTAP_CELL and
  ENDCAP_CELL both unset, as they are for this PDK): "39 rows (1961 sites) were cut with 3
  shapes for a total of 39 rows (1557 sites)", no cell above the tall tile, the power grid
  in islands (PSM-0069, 164 violations) as in c1. The step is dropped from the flow.
- **c7** (the promoted run): c6 without the tap step. Rows 37 and 38 whole above the tall
  tile, row 36 from 99.84: 25 cells placed there, 12 + 49 in the spine, 28 + 2 on the
  right. Clean: 114 cells, 1243 um2 (37.5% of the rows left), every signoff metric 0, hold
  +7.9 ns, setup +10.1 ns at 20 ns, 5705 um of wire, global routing Metal2 70% / Metal3 36%
  / Metal4 38% with a little overflow the detailed router cleared, "All shapes on net VPWR
  are connected", the same for VGND. The chain: `collect` OK, `assemble` (tall test t4,
  ADPCM t1, MicroCPU t4), LVS "Circuits match uniquely", the precheck passed, the
  gate-level bench 5/5. PROMOTED to `local_build/` 2026-12-29; `docs/layout.png` is the
  assembled tile.

## The TTLC-lite (2026-12-29/30 night)

Moved on 2026-12-30 to its own repository,
[ttihp27a-um-pettit-ttlc-7t](https://github.com/kdp1965/ttihp27a-um-pettit-ttlc-7t) (its
HARDEN.md holds the section verbatim: the sizing of a TTLC for this tile, the runs l1 to l7
and l4's resume, the buffered-router-log lesson, the gate-level X lesson and `init_flops`,
the FPGA breakout with the PIO chain emulator and the CS-before-SCK finding). The design was
`ttlc/` here, the module `tt_um_pettit_ttlc_lite`; it is `tt_um_pettit_ttlc_7t` there, the 1x2
design of the second 7T projects tile. Its run directories (l1 to l7, s16) and their logs
moved with it on 2026-12-30, from this checkout's `tall/harden/` to that repository's
`harden/` (gitignored there too).

## What was left to Ken at the split (2026-12-30 morning)

Decided 2026-12-30: two tiles of this container go to the shuttle. This repository is the
ADPCM tile: the uADPCM player (ttihp27a-um-pettit-adpcm-player-7t) in the 1x2 slot, the
Micro ADPCM in the PDK's cells (ttihp27a-um-pettit-adpcm) and in the 7T library
(ttihp27a-um-pettit-adpcm-7t) in the micro slots. The second tile holds the TTLC-lite
(ttihp27a-um-pettit-ttlc-7t) in the 1x2 slot, the MicroCPU's 7T port and a third 7T
experiment still to be hardened (a PWM from a Wokwi project, or the micro skull). Still to
do here: the player and the TTLC-lite re-hardened under their new names in their own
repositories and promoted to their `local_build/`, this container's `macros/` and
`harden/build.py` SLOTS reassigned (the PDK-cell Micro ADPCM in the slot the MicroCPU holds
now), the chain run again, and the second tile's repository made from this one. The
repositories on GitHub are Ken's to create. Decided 2026-12-29: the tile's left and bottom
margins stay as they are, consistent with the shuttle's tile margins (the 1x1 tile's own
edges); the extra 10.08 um of width stays (the spine is 16.8 um; its Metal2 ran at 70% in
c7, nothing failed).

## The projects tile: the TTLC-lite in the slot (2026-12-30)

- **The split**: ttihp27a-um-pettit-micro-audio is a clone of this repository (its history
  up to here) with the top module renamed `tt_um_pettit_micro_audio`, the player in the
  tall slot and the Micro ADPCM in both micro slots; its container run c1 is c7's recipe
  under the new name and gave the identical result. This repository keeps the name and
  the tall_test design (`tall/`, its views in `macros/` as the slot's fallback) and takes
  the TTLC-lite.
- **l8** (ttihp27a-um-pettit-ttlc-7t, `make -C harden harden TAG=l8 OVERLAY=density86.json`,
  14 minutes): l7's recipe under `tt_um_pettit_ttlc_7t`, and l7's result to the
  micrometre: 1891 instances, 77.9%, 25902 um of wire, the same 38-iteration router trail
  (1399 2194 2064 ... 4 0), hold +0.108 ns, setup +4.16 ns at 20 ns, the one typical-corner
  cap note l7 had, every signoff count 0. Check OK, gate level 3/3 from seeds 1 and 2,
  promoted to its `local_build/` and copied here (`macros/`, `macros/rtl/` its five
  sources).
- **The bench** (`test/`): the TTLC-lite's checks come from its repository's
  `ttlc_bench.py` (its `test.py` split the way the player's was), with its flash model (the
  CS-before-SCK check) and the 74HC595 / 74HC165 pair in `tb.v`, selected by `chain_en`;
  the ui pins are driven on `ui_drive` now (ui[0] is the chain's while the TTLC-lite is
  under test). Both initializers (`init_flops` of the player's and the TTLC-lite's bench)
  now walk into sub-instances: in the assembled tile the flops are one level down, in the
  tiles' instances, and the flat walk had found none there.
- **The chain on c7 with l8** (`harden/chain-c7-ttlc.log`; no new container run, the
  placeholders do not depend on the tile): `check` OK for the three slots, `assemble`
  (the TTLC-lite l8, the ADPCM t1, the MicroCPU t4), LVS "Circuits match uniquely", the
  precheck passed, the gate-level bench 6/6 from two power-up seeds (the TTLC-lite's three
  checks through the container with the flash and the chain models, the ADPCM, the MicroCPU's
  400 random words, the selection; the test design's two checks skipped). PROMOTED to
  `local_build/` 2026-12-30 (Ken's word: "use the ttihp27a-um-pettit-7t-projects container
  for ttlc-7t, microcpu-7t"); `docs/layout.png` is the assembled tile.
- **The bench's deposit, fixed on the way**: the first gate-level run of this assembly failed
  four tests at once. The TTLC-lite's bench deposits power-up values into every flop at the
  start of each test, and its initializer, made to walk into sub-instances, reached the two
  micro tiles too, held in reset without a clock - where the 7T library's behavioural flop
  (`always @(posedge CLK or negedge RESET_B)`) keeps a deposited value until an edge: the
  MicroCPU started its words from random registers. The deposit into the TTLC-lite itself
  moved its CS and SCK pins at once inside the reset, and the flash model's tSLCH check
  counted "SCK rose as CS fell" (the standalone runs had passed by the luck of the values);
  that failure left the chain model enabled, which replaced ui[0] for the ADPCM's codes and
  the MicroCPU's words. And the selection test read the TTLC-lite's reset state without a
  clock: its 155 flops are plain ones (the reset is synchronous), so a tile held in reset
  without a clock keeps its state, on the chip too. Fixed: the deposit goes into the tile
  under test alone (`FLOP_ROOT` in `ttlc_bench.py`), every test starts from the bench's idle
  state and a failed check cannot leave the models on, the flash model sees SCK only while
  the tile is out of reset, and a tile's reset state is read after four clocks in reset.

## The 1x2 tile, second version: uio[6], Metal4, one row more, the stripes inward (2026-12-30, branch tall-v2)

Ken, with the two tiles promoted: "we are leaving a couple of things on the table". Four
changes to the slot, all in one template and one configure (`tall/harden/`), each
container's run and both designs re-hardened on it. NOT promoted: `main` keeps the
2026-12-30 states (c7 with l8, c1 with p12), this is branch `tall-v2` of all four repositories.

- **The select is uio[7] alone** (`src/tt_um_pettit_7t_projects.v`): the tall tile answers to
  uio[7] high (codes 3 and 2), the micro tiles to uio[6] under uio[7] low (0 the lower, 1 the
  upper), so uio[6] is free for the tall tile: its seventh uio pin (`uio_in/out/oe [6:0]`),
  on the demo board the QSPI Pmod's first PSRAM's chip select - a design there may use the
  flash or that PSRAM, and one that uses the flash alone holds uio[6] high (Ken: "to be
  sure the PSRAM stays de-selected"; the player and the TTLC-lite do, at all times, reset
  and host mode included; the test design treats it as its other six). uio[7] high still
  holds the second PSRAM's select high. The container's uio_oe[6] is the tall tile's while
  it is selected, 0 otherwise; the benches' pad model (`test/tb.v`) gives uio_in[6] to the
  tall tile's `uio_drive[6]` only when uio[7] is high.
- **Seven top pins a group** (`def_template_tall.py`, `UIO = 7`, `TOP_PITCH` 2.40): the
  three groups keep their spans (21.12-35.52, 51.36-65.76, 79.68-94.08), clear of the
  Metal4 stripe lanes; 39 pins in all. 2.40 um is five Metal3 tracks: the jumpers' 0.29 um
  pads and bridges have room.
- **Metal4 is the tile's** (`configure.py`: `RT_MAX_LAYER` Metal4, `ROUTING_OBSTRUCTIONS`
  on Metal4 over three lanes the full height): the container's pdngen draws its Metal4
  stripes (2.1 um wide, pairs centred at 12.88 / 16.98 um and every 30 um after, measured
  in c7's DEF) over the tile regardless of the placeholder's obstruction (it did on c1-c7
  too), and the container routes no Metal4 signal over the tall slot (its routing
  obstruction there now covers Metal4 as well, +0.6 um, `tall_container.py`); so the tile
  may route on Metal4 everywhere but a lane over each stripe pair, the pair plus 0.6 um on
  each side (11.23-18.63, 41.23-48.63, 71.23-78.63: `m4_lanes()`; M4.b's spacing to a 2.1
  um stripe is 0.24). `check-tall` now also rejects any Metal4 of the tile inside a lane.
  The LEF obstructions are the actual shapes (`MAGIC_WRITE_LEF_PINONLY`), so the lanes stay
  empty for pdngen's via arrays. The DEF template is not the place for the blockages: the
  flow reads only the template's die, tracks and pins (its ROWs are ignored too, run t3).
- **One row more** (`DIE_H` 141.12, 47 rows of 195 sites, the core 93.60 x 138.18 = 12934
  um2): the slot box ends at 143.27 with the jumpers, and the container's cut-rows (by
  overlap with the shuttle's 1.8 um halo) now cuts row 37 (y 143.64) over the tile as well
  as row 36, keeping row 38 (147.42) whole: one container row above the tile instead of
  two. Keeping row 37 would have needed a halo under 0.37 um or shorter jumpers - not
  worth it: c8 placed 14 of its 78 logic cells in that one row and routed clean. The nine
  Metal3 straps and the right-edge pins are unchanged.
- **The Metal2 stripe pairs at the quarter points of the core** (Ken: the tile "has so
  much more logic than a 1x1 ... move the metal 2 PDN stripes away from the edges to help
  with IR drop"): pair centres 26.28 and 73.08 um (the stripes at 25.32 / 27.24 and
  72.12 / 74.04; `PDN_VOFFSET` 22.44, `PDN_VPITCH` 46.80, both computed from the core
  width), so no point of a Metal1 rail is farther than a quarter of the core (23.4 um)
  from a pair, against 46.8 um with the pairs at the ends. The tracks under a stripe are
  lost wherever it stands; nothing else changes. `check-tall` reads the power pins from the
  Metal3 straps' labels and does not care where the Metal2 pairs are.
- **t6** (`make -C tall/harden harden TAG=t6`, 3 minutes): the test design (25-bit counter,
  parity on uio[6]) on the new template, clean (1342 instances with the fill, 13.9%, 3125
  um of wire, hold +0.138 ns, setup +10.6 ns), 18 Metal4 segments, none in a lane; the
  stripes and straps where computed; `make check RUN=runs/t6` OK (with the lane check),
  gate level 2/2. Its views are `macros/tt_um_pettit_tall_test.*` now.
- **c8** (`make -C harden prepare` - the first time build/ was wiped since c7 - then
  `container TAG=c8`, 50 s): 361 instances (c7: 396), utilization 0.939, 6662 um of wire
  (5705), hold +7.9 ns, setup +10.4 ns at 20 ns, every signoff count 0, 45 pins. The rows:
  36 cut to 26 sites beside the tile, 37 cut to the right column, 38 whole; 14 logic
  cells in row 38 above the tile; 82 Metal4 signal segments, none over the tall slot; the
  Metal4 stripes at the same x as c7's (the lanes hold). The chain with the test design
  (`harden/chain-c8-step1.log`, `-step2.log`): check OK x3, collect, assemble, LVS
  "Circuits match uniquely", the precheck passed, gate level 5/5 (the test design's two
  checks through the container, the ADPCM, the MicroCPU, the selection - which now also
  checks that code 2 selects the tall tile).
- **l9** (ttihp27a-um-pettit-ttlc-7t, `make -C harden harden TAG=l9 OVERLAY=density86.json`:
  l8's recipe on the new template, 13 minutes): CLEAN in 7 router iterations (614 591 531
  7 2 2 0) where l8 needed 38; 1905 instances, 76.2% of the larger core, 23707 um of wire
  (l8 25902), hold +0.101 ns, setup +3.74 ns at 20 ns, every signoff count 0. The global
  router's usage: Metal2 75.6% (l8 96.2%), Metal3 51.6% (66.8%), Metal4 21.7%; 382 Metal4
  segments in the final DEF, none in a lane. `make check RUN=runs/l9` OK, gate level 3/3.
  The chain on c8 with l9 (`harden/chain-c8-ttlc.log`): check OK x3, assemble, LVS match,
  precheck passed, gate level 6/6. Not promoted (`macros/` holds l9's views on this branch;
  the TTLC-lite's `local_build/` is still l8).
- **p13** (the player, ttihp27a-um-pettit-adpcm-player-7t, `make -C harden harden TAG=p13`:
  p12's recipe on the new template): clean in 5 router iterations (470 397 333 8 0; p12
  7), 1758 instances, 73.0%, 19390 um of wire (p12 20218), hold +0.044 ns, setup +9.08 ns,
  Metal2 70.1% (p12 82.9%), Metal3 43.2% (51.4%), Metal4 8.0%; 185 Metal4 segments, none in
  a lane; check OK. The micro audio tile's chain on its c2: see its HARDEN.md.
- **l10, eight direct flops** (the TTLC-lite, same day; Ken: "expand the 5 output flops to
  8 to round out the decoding there and give us the 3 extra storage flops"): the direct
  flops are D0-7 at 0x60-0x67, D0-4 the pins uo[7:3], D5-7 storage only; its bench stores
  through D7 and D5 and reads them back on the chain. l9's recipe: clean in 5 router
  iterations (533 481 499 1 0), 1931 instances, 76.9%, 21470 um of wire, hold +0.120 ns,
  setup +4.60 ns, 158 flops, Metal2 72.5% / Metal4 14.6% at global routing, no Metal4 in a
  lane; check OK, gate level 3/3 from two seeds. The chain on c8 with l10
  (`harden/chain-c8-ttlc-l10.log`): check OK x3, assemble, LVS match, precheck passed, gate
  level 6/6 (158 flops initialized). `macros/` holds l10's views and `macros/rtl/` its
  sources on this branch; not promoted.
- **l11, 2048 bits in the PSRAM** (the TTLC-lite, the afternoon; Ken: "using that new CS we
  have to the PSRAM ... some number of 'bits' for write/read in the PSRAM", "direct 2048
  bits should be good", the five direct outputs kept): an instruction whose address[7] is
  set names a bit, {word[15:12], address[6:0]}, kept as a byte in the QSPI Pmod's first
  PSRAM through uio[6]; the fetch reads it (0x0B) before the instruction issues or writes
  it (0x02) after a store executes, in plain SPI on SD0 / SD1 / SCK with the flash's CS
  high, and restarts the flash stream afterwards (about 190 / 170 clocks; the select low
  100 clocks at most). l10's recipe: clean in 6 router iterations (972 862 972 67 8 0),
  1877 instances, 1243 cells, 82.7%, 168 flops, 28050 um of wire, hold +0.126 ns, setup
  +3.49 ns, Metal2 84.6% / Metal4 26.9% at global routing; check OK, gate level 3/3 from
  two seeds; on the FPGA breakout with the real APS6404L PASS at 16 and 24 MHz (its
  HARDEN.md has the two breakout lessons: the wrapper's unconnected uio[7] selecting the
  second PSRAM, a logic-analyzer lead on the flash's CS breaking the quad stream). The
  chain on c8 with l11 (`harden/chain-c8-ttlc-l11.log`): check OK x3, assemble, LVS
  "Circuits match uniquely", the precheck passed, gate level 6/6 (168 flops initialized;
  `test/tb.v` has the PSRAM model on uio[6] beside the flash model, SD1 muxed between
  them). `macros/` holds l11's views and `macros/rtl/` its RTL (the core with the skip fix).
  PROMOTED (Ken, 2026-12-30 evening: "Promote l11 to local_build and the c8 assembly"):
  `local_build/` is this assembly, c8 with l11, the Micro Maze t2 and the MicroCPU t4;
  `docs/layout.png` and `docs/tall_layout.png` are rendered from it.

## The third 7T design: the Micro Maze (2026-12-30, branch tall-v2)

Ken's choice for the lower right slot, over a port of the MicroPWM Wokwi design: the
Wokwi export has seven flops with both an asynchronous set and reset (`dffsr_cell`), which
the 7T library has no cell for and Yosys refuses to legalize (`dffs with async set and reset
are not supported`); the maze is synchronous. The port is
ttihp27a-um-pettit-micro-maze-7t (local), the ttgf26e Micro Maze repository cloned with the
MicroCPU port's 7T flow laid over it (`harden/`, `lib/`, `tools/pdk_overlay.py`, the test
Makefile's library models, the gate-level power-up deposit in its bench), the module renamed
`tt_um_pettit_micro_maze_7t` in a source file of the old name, the recipe the ADPCM port's
(AREA 0, density 80, 20 ns, hold uncertainty 0.05, no delay cells, one-cluster clock tree,
no clock NDR, slew margin 35%). RTL bench 2,533,000 clocks against the model, 0 mismatches.

- **t1**: 287 cells, 2506 um2 after buffers (50.3% of the core; 2223 at synthesis), 38
  flops, router 94 83 60 0, hold +0.119 (fast), setup +11.4 (slow) at 20 ns, every signoff
  count 0. `make gate` (the container's `check_micro_tile`) OK, precheck passed, gate-level
  bench from seeds 1 and 2 passed (the full 2.5 M clocks). Installed here as `macros/`
  proj2 in place of the Micro ADPCM's port; the bench's slot test is the maze bench
  shortened to 860,000 clocks (a frame and more in five settings: two VSYNCs); the
  selection test reads pixel (0, 0) in reset, in the colours `ui_in` selects (my first
  expectation used the uio value as `ui_in`: the chip showed the right pixel, 0x8c for
  0x80). The chain on c8 (`harden/chain-c8-maze.log`): the three slots' checks OK, assembled,
  LVS match, precheck passed, gate-level bench 6/6 from seeds 1 and 2 (the maze's 860,000
  clocks 0 mismatches). `docs/layout.png` redrawn from the assembly. Not promoted:
  `local_build/` is still c7 with l8 and the Micro ADPCM's port.

- **The maze's t2** (2026-12-30, Ken: "a longer lfsr for more randomness"): a 16-bit block
  LFSR (the 800-pixel picture scrolls through every 799 frames; the next block grows in from
  the right with the LFSR's next state, no seam; the strip repeats after ten days) and a
  second mixing round in the hash (the gf180 hash was quadratic in the place: cells four
  rows apart agreed 70% of the time). 417 cells, 3750 um2, 75.3% of the core (t1: 287,
  50.3%), router 111 94 68 0, hold +0.133, every signoff count 0; the micro tile check OK,
  precheck passed, gate level from two seeds; the maze repository's HARDEN.md has the
  search. Installed here in place of t1; `test/maze.py` is the new model (the slot test
  passes unchanged: the block step is 336 million clocks away, tested at RTL in the maze's
  own bench). The chain on c8 (`harden/chain-c8-maze-t2.log`): the three checks OK,
  assembled, LVS match, precheck passed, gate level 6/6 from seeds 1 and 2 (the maze's
  860,000 clocks 0 mismatches); `docs/layout.png` redrawn. Not promoted.

## Metal4 for the micro slots: c9 with the MicroCPU's t9 (2026-12-30 evening, branch tall-v2)

Ken's question: does the container route any Metal4 of its own over the micro slots, other
than its power stripes and the center spine? If not, a micro tile in its slot could route
on Metal4 between the stripe lanes, as the 1x2 tile does. Measured on c8's routed DEF (the
container's 82 Metal4 signal segments, 38 nets, 1300 um): the tall slot 0, proj2 0, proj4
two nets (`clk` to the slot and `uo_out_proj2[5]`, 114 um, hugging the first stripe lane
at x 113.76-131.04), the spine 56 segments of 31 nets (1045 um), the top band under the
tile's pins 32 (132 um). The micro placeholder's LEF obstructs Metal1-3 over the whole
slot but Metal4 only on its jumper column, so nothing had kept the container off the
slots; it stayed off them by itself.

- **Trial m4a** (a scratch worktree): c8's recipe plus a Metal4 routing obstruction over
  each micro slot's body (the jumper column open). Clean, every signoff count 0; the two
  nets moved into the spine (Metal4 there 1239 um, 33 nets); router 318 285 292 38 2 2 0,
  seven iterations against c8's ten; 6736 um of wire (c8 6662).
- **The MicroCPU** (ttihp27a-um-pettit-microcpu-7t, its HARDEN.md): the stack pointer,
  MULS and DIVS design would not legalize on the shuttle's micro template (its clock-tree
  step had built nine trees on the output mux's cone), and, that fixed, would not route on
  Metal2/Metal3 (t8: 824 violations at iteration 25, stopped on Ken's word: "kill t8 and
  let's just run with Metal4 open"). Its t9, RT_MAX_LAYER Metal4 with obstructions over
  the three lanes in the tile's frame (x 3.45-10.85, 33.45-40.85, 63.45-70.85 = 202.08 minus
  the container's lanes k = 4, 5, 6; the slot is FN with its body at container x
  115.68-202.08), routed in seven iterations: 3943 um2, 79.2%, hold +0.052, GL 8/8.
- **The container's side**: `tall_container.container_config` obstructs Metal4 over the
  micro slots' bodies (the m4a change), and `check_micro_lanes` tests a micro macro's Metal4
  against the lanes as `check_tall_tile` does the tall one's (the shuttle's
  `check_micro_tile` does not look at Metal4); `build.py check` runs both for a micro slot.
  Its first version passed trivially: it reused `def_template_tall.m4_lanes()`, which stops
  at the 1x2 tile's width, so it saw no lanes over the micro slots; it now continues the
  pairs across the whole container and prints three lanes per micro slot.
- **c9** (`harden/build.c8` is the copy of build/ before this `make prepare`; `container
  TAG=c9`): the same placement and routing as m4a (361 instances, utilization 0.939, 6736 um,
  seven router iterations, every signoff count 0, hold +7.9, setup +10.4 at 50 ns); no
  Metal4 signal wire over any slot. `macros/` proj4 = the MicroCPU's t9 (a07628b), its RTL
  copy and SOURCES.md row. The chain (`harden/chain-c9-microcpu.log`): the three checks OK
  (the lane check included), collect, assemble, LVS match, precheck passed; the gate-level
  bench 6/6 once `test/microcpu.py` was the new model and `word()` took the new views ({R3,
  R2} after MULS and DIVS, SP on the first clock after INSP, PUSH and LDSP; the first run
  failed the MicroCPU test on the old model). `docs/layout.png` redrawn. **Not promoted**:
  `local_build/` is still c8 with the TTLC-lite's l11 and the MicroCPU's t4.

## The TTLC-lite's l12 (the page bits) in the tall slot, on c9's container run (2026-12-30 night)

The TTLC-lite grew two page bits (ttihp27a-um-pettit-ttlc-7t HARDEN.md, l12: `PG` a second
PSRAM page, `XIO` a second select on `uo[7]` that sends the same SPI accesses to an external
I/O device; `D4` gone, four direct flops). The container's own run does not see a tile's
insides, so c9's run was kept and the chain re-run with l12's views in `macros/` (not
promoted in its repository, whose `local_build/` is l11): `make check` OK for the three
slots, collect, assemble, LVS "Circuits match uniquely", precheck PASSED, gate level 6/6
(2 SKIP, the tall test design's) after two bench changes: `test/tb.v` holds a second
instance of the PSRAM model on the tall tile's `uo[7]` (its SO into SD1 when it drives, like
the TTLC-lite's own bench), and `test_selection` expects the TTLC-lite's `uo_out` 0x84 in
reset, not 0x04 (`uo[7]` idles high now; the first run failed on that one assertion).
PROMOTED (Ken, 2026-12-30 night: "it seems like this tile is now finally pretty full.
Promote l12 and the c9 assembly to local_build"): `local_build/` is c9 with l12, the Micro
Maze's t2 and the MicroCPU's t9 (c8 with l11, t2 and t4 before); `docs/layout.png` and
`docs/tall_layout.png` are rendered from it.
