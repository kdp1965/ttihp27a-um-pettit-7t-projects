# The three tiles

The hardened views (GDS, LEF, the unpowered `nl.v` and powered `pnl.v` netlists) of the
tiles in the slots. Every run: LibreLane 3.1.0rc1, ihp-sg13cmos5l at ciel e73adb4, the
sg13cmos5l7t library (lib/), the slot's check OK (`make -C harden check`: pins and power
straps on the slot's template, power labels), the gate-level bench passed. Utilization is of
the tile's core after the flow.

| slot | select (`uio_in[7:6]`) | macro | repository, commit, run | cells | utilization | hold (fast) |
|---|---|---|---|---|---|---|
| tall (the 1x2 micro tile, left) | 3 | `tt_um_pettit_tall_test` | this repository, `tall/harden/runs/t4` (2026-12-29) | 1633 um2 | 12.9% | +0.138 ns |
| tall, the design (not in `local_build/` yet) | 3 | `tt_um_pettit_adpcm_player` | this repository's `player/` at the time, `tall/harden/runs/p10` (2026-12-29; the host mode, Ken's ABC area script, the right Metal2 stripes at the edge); the design is ttihp27a-um-pettit-adpcm-player-7t since 2026-12-30, module `tt_um_pettit_adpcm_player_7t`, to be re-hardened there and taken from its `local_build/` | 9442 um2 | 74.6% | +0.043 ns |
| proj2 (lower right) | 0 | `tt_um_pettit_adpcm_7t` | ttihp27a-um-pettit-adpcm-7t 8fbea38, `harden/runs/t1` | 3146 um2 | 63.2% | +0.041 ns |
| proj4 (upper right) | 1 | `tt_um_pettit_microcpu_7t` | ttihp27a-um-pettit-microcpu-7t ea881fb, `harden/runs/t4` | 3316 um2 | 66.6% | +0.042 ns |

`rtl/` holds the two micro tiles' RTL as copied from their repositories at those commits, for
reference only (nothing here is synthesized from it; the tall tile's RTL is `../tall/src`).

To replace one: copy `final/gds/<macro>.gds`, `final/lef/<macro>.lef`, `final/nl/<macro>.nl.v`
and `final/pnl/<macro>.pnl.v` of its run here, name it in `harden/build.py` SLOTS (the tall
slot's is the Makefile's `TALL=`), update this table, then `make -C harden check assemble
lvs precheck gl promote`.
