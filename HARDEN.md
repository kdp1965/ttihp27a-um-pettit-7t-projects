# Building the projects tile

The 1x1 tile `tt_um_pettit_7t_projects` is the shuttle's micro tile container with its
left column made one slot two micro tiles high, holding Ken's designs on Michael Bell's
sg13cmos5l7t library: the 1x2 micro tile on the left, the Micro ADPCM and the MicroCPU
ports on the right. The characterization tile (ttihp27a-um-pettit-7t-char-quad) is the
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

## The second design for the 1x2 micro tile: the uADPCM player, run p1 (2026-12-29)

`player/` (its README): uADPCM tracks from the QSPI Pmod's flash, read with Fast Read Quad
Output at the sample rate so that every SCK brings one code straight to the Micro ADPCM's
decoder (`uadpcm_dec.v`, the codec as a module with a restart, a volume and a mute); a
header, a table of 16 entries and the tracks ended by a reserved byte (0x88, which the
tool's encoder never writes); play/pause, next, previous, repeat, four volumes; the PWM on
`uo[7]`. The first of the candidate designs (Ken: "I will likely build 2 or 3 different
ones and then decide"); `make -C tall/harden harden DESIGN=../../player` hardens it,
`make -C harden check assemble lvs precheck gl TALL=tt_um_pettit_adpcm_player` puts it in
the container (the Makefiles and `build.py` took the design and the tall macro as
parameters for this, the assembled tile's bench skips the tests of the design that is not
in the slot: `TALL_MACRO`, else `local_build/BUILD.json`).

- **ps1** (synthesis only, the first streamer): 12238 um2, 97% of the 12658 um2 core: 190
  flops with reset at 29.6 um2 each (the 7T `dfrtp_1`; `dfxtp_1` is 22.6) and 950 gates,
  most of them the load muxes of a 32-bit command/address shift register loaded a nibble
  at a time, a 25-bit code counter and a 16-bit comparator for SCK's half period.
- **ps2** (synthesis only, the streamer restructured): 8054 um2, 64%, 151 flops (73 with
  reset, 78 without: the address, the half period, the code and the codec's shift
  registers, all loaded before use), 597 gates. One 16-bit down-counter for every delay
  (the start-up wrap from 0, the clk/4 command bits, the SCK halves loaded straight from
  the entry's "half period less one", the 2-clock gap steps); one 6-bit counter for the
  command's bit, the read's nibble and the gap's step; the address register shifts the
  command out by one bit and the next transaction's address in by one nibble (the entry's
  from the flash, the entry's own address as constants during the CS gap, zeros during the
  start-up); the track's end is the byte 0x88 in the data instead of a length counter.
- **p1** (the harden of ps2's RTL, the tile's recipe as t4): clean. 988 cells, 75.0% of
  the core after buffers and the clock tree (45 buf_1, 14 buf_2, 64 buf_4, 4 buf_8), every
  signoff metric 0, hold +0.043 ns fast / +0.094 typical / +0.111 slow, setup +12.19 ns at
  20 ns (slow), 22266 um of wire, global routing Metal2 85.8% / Metal3 56.8% with no
  overflow; the detailed router 912 → 0 in 27 iterations. `check-tall` OK (the pins and the
  nine straps where the container expects them), the gate-level bench 6/6 with the
  library's models (65536 start-up clocks a test). `docs/player_layout.png` is the tile.
  The views are in `macros/`; the chain with it in the slot on the c7 container: `check`
  OK for all three tiles, `assemble`, LVS "Circuits match uniquely", the precheck passed,
  the assembled tile's gate-level bench 8/8 (the five player tests, the ADPCM, the
  MicroCPU, the selection; the two tall test-design tests skipped). NOT promoted:
  `local_build/` stays the c7 assembly with the test design until Ken chooses the slot's
  design.
- **The breakout** (the same day, commit 22171b0): the design on the demo board's iCE40
  at 32 MHz with the QSPI and audio Pmods plays SpaceLove from the Pmod's flash
  (`player/README.md`, "On the FPGA breakout": `player/fpga`, `tools/board_flash.py`,
  `tools/board_play.py`); the Saleae on `uo[7]` against the song decoded from the image:
  correlation 0.99986, RMS error 138 LSB16 (`docs/player_fpga_pwm.png`). Programming the
  flash through the board needs the design's QSPI pins off the bus while it is in reset, so
  `uio_oe` is gated by `rst_n` now (p1 was hardened before that change).
- **p2** (that RTL, p1's recipe): 982 cells, 74.8%, hold +0.043 fast / +0.095 typical /
  +0.112 slow, setup +10.57 ns at 20 ns, 21627 um of wire, global routing Metal2 81.1% /
  Metal3 54.1%, the router 658 → 0 in 8 iterations; DRC, LVS, antenna 0; `check-tall` OK,
  the gate-level bench 6/6. But 10 max-slew pins at the slow corner: one net, an
  `o21ai_0` driving nine loads at 0.819 ns against the library's 0.800 limit, 19 ps over.
  The 35% slew margin that covered the 7T slow corner on every earlier draw did not cover
  this one.
- **p3** (p2 + `RSZ_CORNERS` = all three): identical to p2 in every number. The resizer
  steps already take `STA_CORNERS` when `RSZ_CORNERS` is unset (LibreLane 3.1rc1,
  `ResizerStep`): the repair after placement did run at the slow corner and judged the
  net fine from its placement estimate; the detailed route made it 0.819 ns. (The recipe's
  comment that the resizer repairs at the typical corner alone was wrong; corrected.)
- **p4** (p2 + `RUN_POST_GRT_DESIGN_REPAIR` with a 20% slew margin, the repair again on the
  global routes): a different route (21527 um, the router 608 → 0 in 10) and the same net,
  the same `o21ai_0` with its nine loads, now 0.830 ns at the slow corner; everything
  else as p2. So neither the corner nor the stage: the resizer's wire model rates this net
  well under the limit where the extracted parasitics put it 4% over. The design has 10 ns
  of setup margin on the path and the shuttle's checks do not look at slews; the fix, if
  one is wanted, is the cell: an `o21ai_1` in its place (the library's weakest drives, 422
  of the 982 cells, come from synthesis; the resizer only upsizes what it sees as failing).
- **p5** (the RTL with the PWM pins low in reset, p1's recipe, no overlay): clean in every
  metric, slews included (a different netlist, a different draw). 980 cells, 74.7%, hold
  +0.041 fast / +0.093 typical / +0.110 slow, setup +10.89 ns at 20 ns, 22254 um of wire,
  global routing Metal2 86.5% / Metal3 60.7% (one overflowed g-cell), the router 928 → 0
  in 14 iterations. `check-tall` OK, the gate-level bench 6/6; its views are the ones in
  `macros/` now, and the chain with it on the c7 container: `check` OK for the three tiles,
  `assemble`, LVS "Circuits match uniquely", the precheck passed, the assembled tile's
  gate-level bench 8/8 (2 skipped). `docs/player_layout.png` is p5. Still NOT promoted.
- **The host mode** (the same day, Ken's idea): `ui[7]` high makes the player the Micro
  ADPCM, the codes from `ui[3:0]` with a strobe on `ui[4]` and the volume on `ui[6:5]`
  (`player/README.md`, "The host mode"). A first version left the streamer frozen with the
  bus held; Ken then asked that the uio pins be inputs in the host mode so that the host
  can program the flash while the design plays what it is fed, and the player starts over
  from the header when the mode drops (a transaction cut short is not resumable, and the
  image may be new). Synthesized: 8054 → 8230 um2 for the first version.
- **p6** (the first version of the host mode, p1's recipe): killed after 30 minutes in the
  detailed router with no iteration reported. Global routing had Metal2 at 89.1% with 51
  overflowed g-cells (p5: 86.5%, one); the router sat at 98% CPU with its log untouched
  since it started. Its netlist was superseded by the tri-state version, so nothing was
  lost but the lesson: the player is at the edge of this tile's Metal2 budget, and a few
  more cells can tip a draw.
- **p7** (the tri-state host mode, p1's recipe): synthesized 8415 um2 (p5: 8054; the
  uio gating, the start-over logic, a second mode flop), global routing Metal2 96.0% with
  93 overflowed g-cells, the router silent again: killed after a few minutes on the
  strength of those numbers.
- **s_abc** (synthesis only, the tri-state host mode): Ken's ABC area script from his
  research, `tall/harden/abc_ken.abc` (`strash; &get -n; &deepsyn -T 60; &put; dch; amap
  -m -Q 0 -F 20 -A 20 -C 5000; mfsmap -a -e -R 10`) through LibreLane 3.1's
  `SYNTH_ABC_STRATEGY_SCRIPT` in place of the generated AREA 0 script: 7944 um2, 5.6%
  less than AREA 0 on the same RTL and below p5's netlist. The deep synthesis runs for its
  60 s budget. Overlay `tall/harden/abc_trial.json`.
- **p8** (p7's RTL, p1's recipe + the ABC script overlay): clean in every metric. 976
  cells, 9291 um2 = 73.4% (below p5's 74.7% with the host mode in), hold +0.047 fast /
  +0.102 typical / +0.121 slow, setup +5.39 ns at 20 ns (p5 +10.89: the area script's
  netlist is slower, with room to spare), 22533 um of wire, global routing Metal2 86.1%
  with 18 overflowed g-cells, the router 868 → 0 in 36 iterations. `check-tall` OK. The
  gate-level bench 6/7: `test_host` timed out waiting for the header after the host mode,
  a START artifact (the bench shortens the start-up delay to 255 clocks at RTL only; at
  gate level the exit from the host mode counted the frozen remainder of the pace counter
  and then the full 65536-clock delay, twice the budget). The RTL now clears the pace
  counter at the exit so the start-over is exactly a reset's; p9 is that.
- **p9** (the pace counter cleared at the host-mode exit, p8's recipe = p1's + the ABC
  script overlay): clean in every metric. 961 cells, 9428 um2 = 74.5%, hold +0.051 fast /
  +0.106 typical / +0.129 slow, setup +8.92 ns at 20 ns, 20343 um of wire (p5: 22254),
  global routing Metal2 82.5% with no overflowed g-cell (p5: 86.5%, one), the router
  594 → 0 in 9 iterations (p5: 14). Synthesized 8066 um2 (a different netlist from p8's
  7944: the clear on 16 flops). The ABC script's smaller netlist bought back the host
  mode's area and then some: p9 is lighter on the tile than p5 without it. `check-tall`
  OK, the gate-level bench 7/7; its views are the ones in `macros/` now, and the script is
  the player's recipe (`player/src/abc_area.abc`, `SYNTH_ABC_STRATEGY_SCRIPT`; p9 ran it
  as the identical overlay). Caveat at the time: `&deepsyn -T 60` is bounded by wall-clock
  time, so a re-run on another machine might map a slightly different netlist; the recipe was then changed to a step bound that reproduces p9's netlist exactly,
  see "The ABC script's reproducibility" below. The chain with it on the c7 container: `check` OK for the three tiles, `assemble`,
  LVS "Circuits match uniquely", the precheck passed, the assembled tile's gate-level bench
  9/11 (2 skipped; `test_player_host` among the passes). `docs/player_layout.png` is p9.
  Still NOT promoted.

- **The ABC script's reproducibility** (the same evening; Ken's other session had warned
  that a wall-clock bound gives different netlists on different machines and suggested an
  iteration count). Synthesis of p9's RTL, each run alone on the machine: `-T 60` twice
  (p9 and `s_t60b`) = the SAME netlist byte for byte, 8066 um2; `-T 180` (`s_t180`) = a
  different netlist, 8089 um2 and 17 more cells (more time, a slightly worse mapping: the
  deep synthesis minimizes AIG nodes, not mapped area). `&deepsyn -v` shows the loop: one
  random script per step, the best AIG kept, improvements at steps 0..461 (the last at
  30 s, 851 nodes), then nothing more before the 60 s timeout; 180 s found a later one.
  `-I <num>` is NOT the step counter: one `-I` iteration is the whole inner loop, which
  without a timeout runs until `-J <steps without improvement>` (default a billion), so
  `-I 500 -T 0` ran for over ten minutes and was killed. The deterministic bound is `-J`:
  `-J 500 -T 0` stops 500 steps after the last improvement: `s_j500` = the same 26
  improving steps, the last at step 461, stopped at 65 s, and a netlist IDENTICAL to p9's
  byte for byte (8066 um2). The random sequence is seeded (`-S 0`), so with a step bound
  the result no longer depends on the machine; a slower one only takes longer. The recipe
  (`player/src/abc_area.abc`) is `-J 500 -T 0` now; p9's views are that netlist.

- **p10** (p9's RTL and recipe, the right Metal2 stripe pair moved from 90.12/92.04 to the
  die's right edge, 93.60/95.52: `PDN_VPITCH` 89.76 in `configure.py`, see "The geometry";
  the same netlist as p9, 8066 um2): clean in the five error counts, 9442 um2 = 74.6%
  (p9 9428; 963 cells against 961, the clock tree the same 49 buf_4), hold +0.043
  fast / +0.095 typical / +0.112 slow (p9 +0.051 / +0.106 / +0.129), setup +9.09 ns at
  20 ns (p9 +8.92), 20218 um of wire (p9 20343, 0.6% less), global routing Metal2 82.9%
  with no overflowed g-cell (p9 82.5%), the router 610 → 0 in 7 iterations (p9 9). Two
  max-slew violations at the slow corner (0.867 ns on the 0.8 ns limit: one net from a
  `nor3_0` at y 44 to a flop at y 129, the placement's, not the stripes'; p9 had none, the
  typical and fast corners have none). What the move changed in the placement: p9 had 32
  cells on the seven-site strip beyond the right pair, fed across the stripes; p10 has
  none beyond the pair and 14 cells at x >= 90. `check-tall` OK (the container reads the
  Metal3 straps and the pins, not the Metal2 stripes), the gate-level bench 7/7. The tall
  test design re-hardened the same way as **t5**: identical to t4 but for 4% less wire
  (2804 um), clean, `check-tall` OK, bench 2/2. p10 is the macro since the same night,
  see below.
- **p11** (p10's recipe at density 81, overlay `tall/harden/density81.json`: a second
  draw with the stripes at the edge): clean in every metric, no slew violation at any
  corner, so p10's two were its draw. 959 cells, 9407 um2 = 74.3%, hold +0.049 fast /
  +0.104 typical / +0.123 slow, setup +8.46 ns at 20 ns, 20836 um of wire (2.4% more than
  p9), global routing Metal2 84.5% with three overflowed g-cells, the router 660 → 0 in 11
  iterations. `check-tall` OK, the gate-level bench 7/7. Verdict on the move: the
  stripes at the edge cost nothing (two draws, p10 and p11, bracket p9 on every number:
  wire -0.6% / +2.4%, router 7 / 11 iterations against 9, setup +9.09 / +8.46 against
  +8.92) and the placement is tidier, with no strip of cells stranded beyond the right
  pair; p10 is the better draw of the two and the one to put in `macros/` in p9's place.
- **IR drop with the stripes at the edge** (Ken's question; the flow's static analysis,
  OpenROAD.IRDropReport at the typical corner, `net-VPWR.csv` / `net-VGND.csv` in step 56
  give every instance's rail voltage). The rails are fed only at their two ends, by the
  Metal2 stripe pairs (the Metal3 straps run parallel to the rails and reach them through
  the stripes), so a rail between feeds is 89.76 um now against 86.88 (3% more). The
  player burns 650 uW at 50 MHz, two thirds of it the clock tree (435 uW: 49 buf_4 and
  the flops' clock pins). Worst / average drop: p9 250 / 98 uV on VPWR and 295 on VGND,
  p10 329 / 102 and 294, p11 481 / 112 and 342; the tall test design 63 (t4) and 51 uV
  (t5). The worst node is always in the middle of a rail that holds four or five clock
  buffers (p9 y 82, p10 y 41, p11 y 35: a profile of 100-190 uV at the ends next to the
  stripes rising to the peak between x 35 and 60), so the spread is where the clock
  buffers land, the draw: p10 and p11 have the same stripes and differ by 150 uV, p9 and
  p10 by 80. For scale, the micro tiles' template pairs gave 54-70 uV at 90-130 uW: the
  same drop per microwatt. Half a millivolt against the 1.08 V slow corner; a hot rail
  carries about 100 uA against the 440 uA electromigration limit of 0.44 um of Metal1.
  Nothing to do about the stripes; if the drop ever mattered the lever would be the
  clock tree (fewer, better placed buffers), not the grid.
- **p10 = the macro** (Ken, the same night: "Let's take p10, I like it tidy"). Its views
  replaced p9's in `macros/` (`SOURCES.md` updated; `docs/player_layout.png` is p10 now)
  and the chain on the c7 container ran with it (`harden/chain-p10.log`): `check` OK for
  the three tiles, `assemble`, LVS "Circuits match uniquely", the precheck passed, the
  assembled tile's gate-level bench 9/11 (2 skipped), as p9's. `local_build/` is still c7
  with the test design in the slot: which design takes the slot is still Ken's call.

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

## Sizing a TTLC for the 1x2 tile (2026-12-29 night, Ken's idea)

Ken: keep the Micro ADPCM in its slot and put "a version of TTLC from my LISA project" (the
MC14500B-based PLC of ttsky26d-um-lisa-ttlc) on the tall tile, with "a simplified QSPI
interface for opcode fetch and a small internal storage". Measured by Yosys with the 7T
library (plain `synth` + `abc -liberty`, which puts the player at 8531 um2 against the
recipe's 8066: these numbers run about 6% heavy), module by module from the LISA repo's
`src/` and from sizing models in the scratchpad (`ttlc_io_small2.v`: a compact bit-addressed
I/O space; `shift_reg_io_1lane.v`: the chain scanner cut to one 74HC595/165 pair):

| block | 7T cells | flops |
|---|---|---|
| `mc14500b` (the ICU core) | 782 um2 | 14 |
| `ttlc_fetch` as is, the WS2812 DMA tied off (two 48-bit groups, 4-entry stack) | 11081 | 198 |
| `ttlc_io` as is (128 storage bits, the LISA byte view, the PLC bits) | 16346 | 176 |
| `ttlc_io` with 32 storage bits, no LISA view, no PLC bits, the 256-entry map kept | 5672 | 80 |
| a compact map: 16 outputs, 16 inputs, 32 storage bits, 8 direct inputs, RR, 0, 1 | 3312 | 48 |
| the same with 48 outputs and 48 inputs | 5875 | 80 |
| `shift_reg_io` as is (three lanes, 48 + 48) | 3453 | 64 |
| `shift_reg_io` one lane (16 + 16) | 1840 | 32 |
| `lisa_plc` (six timers, four counters) / `lisa_hsc` | 31032 / 5213 | |
| the player's streamer side for comparison (the player less `uadpcm_dec`) | 5800 | 100 |

Ken (the same night): "ICU, streaming fetch plus about 16 in/out and possibly 32 storage
is what I was thinking. Write the sizing RTL for the streaming fetch and synth it." So
`ttlc/sizing/` holds it (NOT tested, written to be synthesized; `synth.sh` runs the Yosys
sizing in the nix shell): `ttlc_sfetch.v`, a streaming fetch - Fast Read Quad Output 0x6B as
the player's, 16-bit words one instruction each ({spare, address[7:0], opcode[3:0]}, a jmp's
target in the word after it), the PC the word address, SCK running only while a word is
being assembled (the clock stops with CS low while the core holds), CS raised and the
command re-issued at a jump, a return or nopf, ttlc_fetch's ISSUE / EXEC contract with the
core, a skipped jmp's target word consumed by the fetch; `ttlc_io_lite.v` (the compact map:
outputs 0x00-0x0F, inputs 0x10-0x1F, 32 storage bits 0x20-0x3F, the 8 direct inputs, RR, 0,
1); `ttlc_scan1.v` (shift_reg_io cut to one lane); `tt_um_pettit_ttlc_lite.v` (the top: the
flash on uio[5:0] as the player's, the chain on uo[2:0] / ui[0], ui[7] run, five storage
bits on uo[7:3]). The first fetch came out at 5227 um2 with 94 flops: a separate restart-PC
register and an inst register copying the word were waste (the word stands still while the
core holds it) - trimmed to:

| sizing RTL | 7T cells | flops |
|---|---|---|
| `ttlc_sfetch`, 2-deep stack, 14-bit PC | 4287 um2 | 70 |
| ... 1-deep stack | 3741 | 56 |
| ... 12-bit PC (4K instructions), 2-deep | 4044 | 64 |
| ... 1-deep, 12-bit | 3432 | 52 |
| ... 4-deep, 14-bit (the LISA TTLC's depth) | 5703 | 98 |
| `tt_um_pettit_ttlc_lite` whole (2-deep, 14-bit; ICU, fetch, 16 + 16 + 32, one chain) | 9950 | 164 |

So the TTLC-lite is 9950 um2 by this synthesis, about 9400 with the tall tile's recipe
(the ABC script's 6%): 74% of the 12658 um2 core, p10's utilization to the point, the
regime that routed in 7 iterations; a 1-deep stack makes it 70%. Three chains (48 + 48)
would add 3600 (the scanner's two lanes and the wider map): 104%, out; so are the
two-group fetch (11081 alone) and the timers and counters. The RTL was sizing-grade when
these numbers were taken; the bench, the assembler and the FPGA test below came after.

### The TTLC-lite hardened: l1, l2 (2026-12-29/30 night)

`ttlc/` is a design directory (info.yaml, src/config.json = the player's recipe, the
sizing RTL as the design: `tt_um_pettit_ttlc_lite.v`, `ttlc_sfetch.v`, `ttlc_io_lite.v`,
`ttlc_scan1.v`, the LISA repo's `mc14500b.v` unmodified). Two attempts failed before
the flow ran: the one-lane scanner kept its 3-bit data ports (Yosys: undriven wires), and
the top had `ena` and `uio[7:6]`, which the tall tile's template does not know ("not found
in template layout"): the tall tile's port list is `ui_in, uo_out, uio_in[5:0],
uio_out[5:0], uio_oe[5:0], clk, rst_n`.

| run | RTL | synthesis | after CTS | GRT Metal2 | router |
|---|---|---|---|---|---|
| l1 | 2-deep stack, uo[7:3] = sto[4:0] | 8871 um2 | 10084 um2 = 79.7% | 96.0%, 75 overflow | nothing in 28 min: killed |
| l2 | 1-deep stack, five output flops with readback at 0x60-0x64, the fetch's word and stack without reset | 8505 | 9706 = 76.7% | 96.4%, 108 overflow | nothing in 50+ min |

The same picture as the player's p6/p7: Metal2 (the tile's only vertical layer) at 96%
after global routing and the detailed router producing no iteration at all (an empty log,
one core at 99%). The player routed at 82-85% Metal2 with 74-75% of the core placed; the
TTLC-lite asks 96% at 77%: it wires more per cell. The likely reasons are the bit-addressed
I/O map (seven address bits fanning out to some 50 write enables and a 90-leg read mux),
the two 16-bit buses between the map and the scanner, and the tall tile's shape (pins on
the top and the right, rows 195 sites wide). Ken's instruction for the night: if l2 has
not converged by 02:00, kill it, drop the five output flops (back to uo[7:3] = sto[4:0]),
harden that.

**l2 converged** (01:21): the empty log was OpenROAD's block-buffered output, not a
stalled router; the trail came out whole when the step ended: 1352 2411 2329 1431 1255
1158 994 943 910 709 585 544 436 407 369 307 283 803 350 229 193 141 105 105 95 221 191
130 88 86 86 83 72 176 131 99 65 65 58 56 56 56 56 19 19 15 15 8 8 8 8 8 8 2 1 1 0, 57
iterations in an hour (p10's took 7). Clean: route/magic/LVS/antenna 0, hold +0.114,
setup +4.13 at 20 ns, 18 slew pins at the slow corner (worst 0.89 ns on a 0.8 limit),
check-tall OK; 9706 um2 = 76.7%, wire 26293 um (p10: 20218 at 74.6%: the TTLC wires 30%
more per cell). l1 was most likely converging too when it was killed at 28 minutes.

| run | RTL | synth | placed | GRT Metal2 / overflow | router | wire | slews | result |
|---|---|---|---|---|---|---|---|---|
| l1 | 2-deep, aliases | 8871 | 79.7% | 96.0% / 75 | killed at 28 min (buffered log) | | | |
| l2 | 1-deep, five flops 0x60 | 8505 | 76.7% | 96.4% / 108 | 57 iterations | 26293 | 18 slow | CLEAN, check OK |
| l3 | 1-deep, aliases, CS fix | 8263 | 75.3% | 87.4% / 8 | 15 iterations | 22713 | 0 | CLEAN, check OK |
| s16 | l3 with STORAGE=16, to GRT | 7557 | 71.6% | 80.4% / 0 | | | | a sizing draw |
| l4 | l2 + the CS fix (= the design) | 8639 | 77.7% | 76.1% total / 64 | 64 iterations, 6 left | 25328 | 0 | FAILED: 6 route DRC, 10 LVS |
| l4 resumed | the same placement, `DRT_OPT_ITERS` 120 | 8639 | 77.7% | same | 4 -> 0 at the end (~108 in all) | 25434 | 0 | CLEAN, check OK, GL 3/3 |
| l5 | l4 at density 81 | 8639 | 82.6% (GPL) | 76.1% / 64 | killed: the placement identical to l4's | | | the density lever is dead here |
| l6 | l4 with Metal2's GRT adjustment 0.4 -> 0.3 | 8639 | 77.8% | 69.8% total / 0 (Metal2 84.9% of a 19% larger capacity) | 54 iterations | 25948 | 0 | CLEAN, check OK, GL 3/3 |
| l7 | l4 at density 86 (above the placer's own figure) | 8639 | 77.9% | 96.2% / 54 | 38 iterations | 25902 | 0 | CLEAN, check OK, GL 3/3 |

l3 (started 01:12, before 02:00, since it did not touch l2) is the fallback Ken asked
for plus the CS fix below: it routed in 15 iterations with no slew violation, hold
+0.114, setup +4.35. The five output flops cost 9 percentage points of Metal2 at global
routing and 40 router iterations; the 16-storage draw shows the map's size is the other
lever (80% Metal2, the player's regime). The design stays the five-flop one (Ken's
choice, l2's route proves it closes); `DIRECT_FLOPS=0` and `STORAGE=16` remain as
parameters for sizing (SYNTH_PARAMETERS in an overlay, `make DIRECT=0` in the bench).

**l4 did not close** (03:01): the same logic as l2 plus the CS gate, a different
placement (ABC's &deepsyn gave 8639 um2 against l2's 8505; the placer 82.6% against
81.6%), the router 1262 1874 2149 1164 923 779 703 682 477 469 392 284 251 251 251 171
160 407 204 159 126 111 100 100 79 165 88 88 43 43 43 43 24 (x10) 23 23 23 17 13 (x6)
9 (x6) 6 6 6 and out of iterations at 64 (the late ones 12 minutes each): 6 routing
DRC errors, 10 LVS errors, the flow quit; hold +0.120, setup +4.19, no slew violation
otherwise. l2's draw closed at 57 with the same kind of tail (8 8 8 8 8 8 2 1 1 0): the
five-flop design sits at the routability limit of this tile, where the placement draw
decides. l5 = l4 with `PL_TARGET_DENSITY_PCT` 81 (p11's overlay), the skill's
"another draw", launched 03:05. The six left are three pairs of Metal2 shorts in the
upper right of the core (x 69.6 and 73.5 at y 86, x 79.2 at y 74.7; an output_pins bit,
a clock-tree leaf and two logic nets), the quarter where the tile's 18 pins enter.
In parallel, l4's routing was resumed on its own pre-routing state with
`DRT_OPT_ITERS` 120 (`tall/harden/drt120.json`; `librelane --run-tag l4 --from
OpenROAD.DetailedRouting`, log `harden-l4-resume.log`): the router restarts from
iteration 0 with the same placement, so its first 64 iterations repeat l4's and the
question is whether 56 more close the last six.

l5 was no draw at all: with the placer's own figure (GPL "Utilization" 82.6%) above the
target, 80 and 81 give the same placement to the last digit (synthesis, placement and
global routing identical to l4's), the lesson of the full tile's forty runs repeated;
killed at its router. The levers that do change something on the same netlist: Metal2's
global-routing reserve (`GRT_LAYER_ADJUSTMENTS` has Metal2 at 0.4, the rest 0.3: l6 puts
it at 0.3, `grt_m2_30.json`: the global router may use 17% more Metal2 and lay the guides
differently) and a density target above the placer's figure (l7, 86, `density86.json`:
the placer then has a real target and clusters more).

**l7 is the design's clean run** (03:31): the five output flops with readback, the 1-deep
stack, the CS clock, on a placement the density-86 target changed for real (Metal2 96% and
54 overflow at global routing, worse than l4's on paper); the router 1296 2194 2064 1211
964 778 659 534 497 432 320 228 166 119 86 85 35 35 30 30 23 23 7 7 5 (x8) 4 4 4 4 4 0 in
38 iterations; route/magic/LVS/antenna 0, no slew violation at any corner, hold +0.108,
setup +4.16 at 20 ns, 9856 um2 = 77.9%, wire 25902 um; check-tall OK; the gate-level
bench 3/3 from two power-up states (`make gl RUN=runs/l7 DESIGN=../../ttlc`, seeds 1 and
2). The FPGA bitstream on the demo board is this RTL (`ttlc/fpga/build`, sha256 a105b167,
24 MHz) and passes the board test with the D0/D1 program in the Pmod's flash. Three draws
of one netlist, then: l4 six shorts at 64, l5 = l4, l7 clean in 38 - the dice roll the
skill describes, at this tile's limit. l6 (Metal2 reserve 0.3) and l4's 120-iteration
resume were still routing at 03:35; their rows follow. NOT promoted: the tall slot's
macro is still the player's p10 and local_build c7; the choice between the two designs
is Ken's.

**l4's resume closed too** (03:54): with 120 iterations allowed, the router sat at 6 then
4 for twenty-odd more iterations and cleared the last four in one (route/magic/LVS/antenna
0, no slew violation, hold +0.120, setup +4.19, wire 25434 um; check-tall OK; gate-level
3/3). So the five-flop design closes on two placements of three given enough iterations:
the recipe should carry `DRT_OPT_ITERS` 120 for this design (the late iterations cost
12 minutes each, the run two hours). l7 (38 iterations, 64 allowed) stays the reference
run. `runs/l4/final` now holds the resumed, clean views.

**l6 closed as well** (04:10): Metal2's reserve at 0.3 gave the global router 0 overflow
on l4's placement and the detailed router a 54-iteration trail (1612 ... 5 4 4 4 4 4 2
(x16) 1 1 0): clean, no slew violation, hold +0.108, setup +4.24, check-tall OK,
gate-level 3/3. So the five-flop TTLC-lite is clean on three runs (l7 in 38 iterations,
l6 in 54, l4 resumed in ~108) plus l2 without the CS gate; the open question of the night
is answered: it is the tile's routability limit and the router's iteration budget, not a
design that cannot route. l7 is the reference; the recipe for this design should carry
`DRT_OPT_ITERS` 120 and may carry Metal2 at 0.3.

**Gate level, l3** (`make gl RUN=runs/l3 DESIGN=../../ttlc DIRECT=0`): 3/3 from three
power-up states (GL_INIT_SEED 1, 2 and 0 = all zeros). It failed first, every test, with
the flash seeing X on SD0: `ttlc/test/census.py` (the first-X census: every net of the
flattened netlist still X after reset, by name) showed `i_fetch.cnt[3]` X two cycles after
the reset although the RTL resets it. The netlist computes that bit's next state as
`(cnt3 | A) & !(cnt3 & B)` (an o21ai and a nand2) where the reset forces A = 0 and B = 1:
ABC folded the synchronous reset into the counter's toggle term instead of putting it in
series with the bit, so under reset D = cnt3 & !cnt3 - zero for either real value of
cnt3, `X & !X` = X forever for the X a simulated flop powers up with, and the X spread
through the counter into the command bits. The bench now deposits a pseudo-random value into every
flop of the netlist at time 0 (`init_flops` in test.py, through the 7T models' `reg Q`),
lets the inputs and the values settle a nanosecond before the first clock edge (an edge
in the same timestep as the first input values samples X too), and the flash model
ignores the power-up instant in its CS-setup check. The player's GL run passed without
any of this by the luck of its logic's shape. The pattern is NOT the 7T library's: it is
four-state gate evaluation of a reconvergent `a & !a`, and the PDK library's UDP-based
models give the same X; the 7T models (`always @(posedge CLK) Q <= D;`) are correct and
minimal. The luck is in the mapping: had ABC used the library's mux2 (`S ? A1 : A0`),
Verilog's conditional operator merges equal legs and the bit would have cleared. The
remedy belongs in every gate-level bench (random power-up values, what Verilator's
`--x-initial unique` does), not in the library; an asynchronous reset would route rst_n
to the flop's own pin and clear X by construction (dfrtp_1 is 7.1 um2 more than dfxtp_1,
about the reset gate it removes). The player's bench has the same `init_flops` since
2026-12-30 (`player_bench.py`, before the clock starts): p10's netlist 7/7 from seeds 1,
2 and 0 (`GL_INIT_SEED=N make gl RUN=runs/p10 DESIGN=../../player`), RTL 7/7.

### The TTLC-lite on the FPGA breakout (2026-12-30, 01:10)

Built while l2 routed: `ttlc/tools/ttlc_asm.py` (one instruction a word,
`{0, address[7:0], opcode[3:0]}`, JMP + a target word, symbols OUTn/INn/Sn/Pn/Dn/RR/ZERO/ONE,
`-o` the flash image), `ttlc/test/` (cocotb: the player's flash model, two 74HC595 and
two 74HC165 modelled in `tb.v`, `io_test.asm` exercising every instruction class, the
1-deep stack, a skipped and a taken jump; 3/3 at RTL), `ttlc/fpga/` (the player's build:
24 MHz passes, 32 does not: the core latches the instruction at the falling edge, so the
word-to-RR path has half a cycle), `ttlc/tools/board_ttlc.py` (two PIO state machines on
the demo board emulate the 165s and the 595s on uo[2:0]/ui[0]; the patterns and the truth
table of io_test.asm; `--clock`, `--passes`), and `board_flash.py --project` to program
the Pmod's flash with any design held in reset.

The first board run scanned but returned zeros: the fetch sent 0x6B and the address
correctly (a PIO QSPI analyzer on the uio pins showed it) and the flash never answered.
CS fell at the same clock edge as the first SCK rose; the W25Q128 wants CS low 5 ns
before it (tSLCH) and missed the command. Fixed in `ttlc_sfetch.v` (S_CMD toggles SCK
only once CS is low: one clock more a transaction), and the flash model now counts SCK
edges that coincide with CS falling (`nsetup`, asserted 0 by the bench): the l1/l2 RTL
has the fault; l3 and l4 do not. With the fix: 11 patterns, the run pin, PASS at 16 and
at 24 MHz; 2000 scans in 58 ms at 24 MHz = 29 us a pass of the 36-word program (three
flash transactions and one 16-bit scan a pass). The l3 variant (`DIRECT_FLOPS=0`, its own
program `io_test_alias.asm`) passed the same test on the board at 24 MHz, then the
five-flop design again (l4's RTL). The Pmod's flash holds `io_test.bin` now (the
player's `songs/playme_32.bin` is restorable with `board_flash.py`); the demo board's
2 MB filesystem was full - a copy that fails for space leaves a truncated bitstream, so
the player's bitstream was removed from `/bitstreams` (identical to
`player/fpga/build/tt_um_pettit_adpcm_player.bin`, sha256 checked; `make -C player/fpga
upload` puts it back) and every upload is hash-checked since.

## What is left to Ken

The tall tile's real design (the test design holds the slot; the uADPCM player is built,
hardened and proven in the container, above; the MicroCPU with its program in flash and
others are still to be built, then the choice), the repository on GitHub,
whether the extra 10.08 um of width stays (the spine is 16.8 um; its Metal2 ran at 70% in
c7, nothing failed). Decided 2026-12-29: the tile's left and bottom margins stay as they
are, consistent with the shuttle's tile margins (the 1x1 tile's own edges).
