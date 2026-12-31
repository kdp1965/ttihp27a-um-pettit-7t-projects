<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

Three separately hardened tiles in one 1x1 tile, in a container built like the shuttle's
micro tile container with one change: its left column, two micro tile slots there, is one
slot here, two micro tiles high and 10 um wider, with the seven uio pins the
container's select leaves free brought to it. All three tiles are hardened in Michael Bell's
seven-track cell library for sg13cmos5l, `sg13cmos5l7t`
([ihp-cmos5l-7t](https://github.com/MichaelBell/ihp-cmos5l-7t)); they are working designs
on the library (the comparison against the PDK's cells is the
[7T characterization tile](https://github.com/kdp1965/ttihp27a-um-pettit-7t-char-quad)).

`uio_in[7]` high selects the 1x2 tile, and with it low `uio_in[6]` one of the micro tiles:
only the selected one gets `clk`, `rst_n` and `ui_in` and drives `uo_out`; the others get no
clock and are held in reset.

| Select | Slot | Tile | What it is |
| :----- | :---------- | :---------------------- | :------------------------------------------------ |
| 1x | left, 1x2 | `tt_um_pettit_ttlc_7t` | the TTLC-lite: an MC14500B one-bit controller fetching its program from the QSPI Pmod's flash on `uio[5:0]`, one 74HC595 / 74HC165 chain (16 outputs, 16 inputs) on `uo[2:0]` / `ui[0]`, the ui pins as direct inputs, four direct flops on `uo[6:3]`, 32 storage bits, 4096 bits in the Pmod's first PSRAM and a second chip select on `uo[7]` for an external I/O device ([ttihp27a-um-pettit-ttlc-7t](https://github.com/kdp1965/ttihp27a-um-pettit-ttlc-7t)) |
| 00 | lower right | `tt_um_pettit_micro_maze_7t` | the Micro Maze: an endless 10 PRINT maze scrolling across a 640 x 480 VGA display, the Tiny VGA Pmod's pinout on `uo`, each 800-pixel block of the strip named by a 16-bit LFSR so it repeats after ten days ([ttihp27a-um-pettit-micro-maze-7t](https://github.com/kdp1965/ttihp27a-um-pettit-micro-maze-7t), the ttgf26e design in the 7T cells, mixed harder) |
| 01 | upper right | `tt_um_pettit_microcpu_7t` | the 4-bit MicroCPU, its program fed by the host a word at a time ([ttihp27a-um-pettit-microcpu-7t](https://github.com/kdp1965/ttihp27a-um-pettit-microcpu-7t)) |

![the assembled tile: the TTLC-lite on the 1x2 tile on the left, the Micro Maze lower right, the MicroCPU upper right, the container's mux in the strip above and the spine between](layout.png)

`uio[6:0]` belong to the 1x2 tile: its `uio_in`, `uio_out` and `uio_oe`, inputs while
another tile is selected (`uio[6]` is then the micro tiles' select). With the QSPI Pmod
plugged in, `uio[7]` high holds its second PSRAM's chip select high; the first PSRAM's
(`uio[6]`) is the 1x2 tile's to drive: the TTLC-lite keeps 4096 bits of its I/O space in
that PSRAM (a byte each, on two pages, read and written by its fetch over the flash's SD0,
SD1 and SCK with the select low, high otherwise), beside the flash on `uio[5:0]` that holds
its program; with its `XIO` bit set the same accesses go out with `uo[7]` low instead, for
an external device on those three pins to decode as 2048 more inputs and outputs.

The 1x2 tile is 96.48 x 141.12 um (a micro tile is 86.40 x 68.04): 47 seven-track rows of
195 sites, a core of 12934 um2, routing up to Metal4 but for a lane over each pair of the
container's Metal4 power stripes, its power straps on Metal3 where those stripes cross
them. Its 18 micro tile pins sit on its right edge in the upper half, facing the upper right
slot's; its 21 uio pins sit on its top edge, where the container's logic lives.

## How to test

Select a tile with `uio_in[7:6]` and drive it through `ui_in` and `uo_out` as if it were
alone; the demo board's RP2 drives both. Each tile's own repository has its host side:

- the TTLC-lite (`uio[7]` high): program the QSPI Pmod's flash with a TTLC program (the
  TTLC-lite repository's `tools/ttlc_asm.py` assembles one, `tools/board_flash.py` writes it
  from the demo board), wire a 74HC595 / 74HC165 chain to `uo[0]` (data out), `uo[1]`
  (shift clock), `uo[2]` (latch) and `ui[0]` (data in), raise `ui[7]` (run) and release the
  reset: the program runs from address 0, scanning the chain on every `nopo`. `ui[7:0]` are
  also the direct inputs (addresses 0x40 to 0x47) and `uo[6:3]` the direct output flops
  (0x60 to 0x63); `uo[7]` is the external I/O device's select (its `XIO` bit, 0x51, and the
  PSRAM page bit `PG`, 0x50). The 24 MHz bitstream test of the breakout has the PIO emulate
  the chain and the Pmod's second PSRAM stand in for the external device.
- the Micro Maze: a Tiny VGA Pmod on `uo` and a monitor, the clock at 25.175 MHz (25 works
  on most monitors); `ui_in[1:0]` the maze's colour, `[3:2]` the background's, `[4]` holds
  the picture, `[5]` big cells, `[7:6]` one of four mazes
- the MicroCPU: the program's words on `ui_in`, four clocks a word, the state on `uo_out`

## External hardware

The Tiny Tapeout QSPI Pmod on uio for the TTLC-lite's program and a 74HC595 / 74HC165
chain (or the demo board's PIO standing in for it) on its chain pins. A Tiny VGA Pmod on uo
and a monitor for the maze. None for the MicroCPU.
