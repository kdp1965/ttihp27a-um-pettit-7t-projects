# The three tiles

The hardened views (GDS, LEF, the unpowered `nl.v` and powered `pnl.v` netlists) of the
tiles in the slots. Every run: LibreLane 3.1.0rc1, ihp-sg13cmos5l at ciel e73adb4, the
sg13cmos5l7t library (lib/), the slot's check OK (`make -C harden check`: pins and power
straps on the slot's template, power labels), the gate-level bench passed. Utilization is of
the tile's core after the flow.

| slot | select (`uio_in[7:6]`) | macro | repository, commit, run | cells | utilization | hold (fast) |
|---|---|---|---|---|---|---|
| tall (the 1x2 micro tile, left) | 1x | `tt_um_pettit_ttlc_7t` | ttihp27a-um-pettit-ttlc-7t, `harden/runs/l12` (2026-12-30 evening: l11's recipe; the page bits: 4096 bits on two pages of the QSPI Pmod's first PSRAM through uio[6], and uo[7] a second select that sends the same accesses to an external I/O device, four direct flops; tested on the FPGA breakout with the real PSRAMs at 16 and 24 MHz; not promoted there, its `local_build/` is still l11) | 10789 um2 | 83.4% | +0.123 ns |
| tall, the slot's test design (not in a slot) | 1x | `tt_um_pettit_tall_test` | this repository, `tall/harden/runs/t6` (2026-12-30): a loopback and a counter on all 39 pins, the design that proved the integration and each change of the slot (`make -C harden ... TALL=tt_um_pettit_tall_test` puts it back) | 1804 um2 | 13.9% | +0.138 ns |
| proj2 (lower right) | 00 | `tt_um_pettit_micro_maze_7t` | ttihp27a-um-pettit-micro-maze-7t, `harden/runs/t2` (2026-12-30: the ttgf26e Micro Maze in the 7T cells with a 16-bit block LFSR and a second mixing round, AREA 0, density 80, 20 ns; 417 cells, router 111 94 68 0, setup +10.6 ns; the micro tile check OK, precheck passed, gate level from two seeds; t1 was the gf180 design as it was, 287 cells, 50.3%) | 3750 um2 | 75.3% | +0.133 ns |
| proj4 (upper right) | 01 | `tt_um_pettit_microcpu_7t` | ttihp27a-um-pettit-microcpu-7t a07628b, `harden/runs/t9` (2026-12-30: the 8-bit stack pointer, MULS and DIVS, the output view in its own module; Metal4 as a routing layer between the container's stripe lanes with Ken's ABC area script, the first recipe that routed it: 7 router iterations, setup +13.2 ns; the micro tile check OK, the lane check OK, gate level 8/8; t4 was the CPU without them, 3316 um2, 66.6%) | 3943 um2 | 79.2% | +0.052 ns |

Since c9 (2026-12-30) the micro slots' macros may route on Metal4 outside the container's three stripe-pair lanes, as the tall slot does (`make -C harden check` tests it, `tall_container.check_micro_lanes`); the container keeps its own Metal4 off the slots.

`rtl/` holds the tiles' RTL as copied from their repositories at those commits, for
reference only (nothing here is synthesized from it; the test design's RTL is `../tall/src`).

To replace one: copy `final/gds/<macro>.gds`, `final/lef/<macro>.lef`, `final/nl/<macro>.nl.v`
and `final/pnl/<macro>.pnl.v` of its run here (the tall tile's from its repository's
`local_build/`), name it in `harden/build.py` SLOTS (the tall slot's is the Makefile's
`TALL=`), update this table, then `make -C harden check assemble lvs precheck gl promote`
(the container run, `harden/build/`, serves any tile: no `prepare` or `container` again).
