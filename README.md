# 7T Projects: a PLC, a CPU and a VGA maze in one tile

[![gds](../../actions/workflows/gds.yaml/badge.svg)](../../actions/workflows/gds.yaml)
[![test](../../actions/workflows/test.yaml/badge.svg)](../../actions/workflows/test.yaml)
[![docs](../../actions/workflows/docs.yaml/badge.svg)](../../actions/workflows/docs.yaml)

Three independent designs share this 1x1 Tiny Tapeout tile on the ttihp27a shuttle. Two pins select
which one is connected to the chip's pins.

| `uio[7:6]` | Design | What it does | Needs |
| :--- | :--- | :--- | :--- |
| 1x | [TTLC](#ttlc) | A programmable logic controller built around a 1-bit CPU | QSPI Pmod |
| 01 | [MicroCPU](#microcpu) | A 4-bit CPU that runs programs supplied by a host | The demo board only |
| 00 | [Micro Maze](#micro-maze) | An endless maze scrolling across a VGA display | VGA Pmod and monitor |

**[Read the datasheet](docs/info.md)** for how to select and run each design. It includes the full
datasheets of all three.

![The tile's layout](docs/layout.png)

*TTLC is on the left, MicroCPU at the upper right and Micro Maze at the lower right.*

All three use Michael Bell's
[seven-track cell library](https://github.com/MichaelBell/ihp-cmos5l-7t) for IHP sg13cmos5l. The
library has not been taped out before, so these designs will be part of its functional tests.

## TTLC

The Tiny Tapeout Logic Controller reads inputs, evaluates a logic program, drives outputs and
repeats. Its processor is a Verilog version of the Motorola MC14500B, a 1-bit CPU from 1977 with
sixteen instructions.

- Programs of up to 16K words, read from the flash on the QSPI Pmod
- 16 inputs and 16 outputs through external shift registers, plus 6 direct inputs and 4 direct
  outputs
- 32 storage bits on the chip and 4096 more in the Pmod's PSRAM
- An optional SPI port for 4096 more inputs and 4096 more outputs
- Up to 50 MHz, 200 ns for most instructions

This program is a motor start/stop latch:

```
        NOPO               ; scan the shift registers: outputs out, inputs in
        LD   IN0           ; START button
        OR   OUT0          ; ...or already running
        ANDC IN1           ; ...and STOP not pressed
        STO  OUT0          ; motor output
        NOPF               ; start again from the top
```

[Datasheet](docs/info.md#ttlc) ·
[Repository](https://github.com/kdp1965/ttihp27a-um-pettit-ttlc-7t), with the assembler, flash tool,
test bench and FPGA build

## MicroCPU

A bit-serial 4-bit CPU with no memory of its own. It shows the address of each instruction on its
outputs, and a host, such as the demo board's microcontroller, answers with the instruction. The
host also holds the data memory and the I/O ports.

- 4-bit accumulator, four 4-bit registers, 8-bit stack pointer, carry and zero flags
- 47 instructions, including multiply and divide steps
- Programs of up to 4096 words and 256 nibbles of data memory, both held by the host
- Four clocks per instruction, at up to 20 MHz

This program adds 5 + 4 + 3 + 2 + 1 and sends the result to output port 0:

```
        LDI 5        ; A = 5
        ST  R1       ; R1 = A, the counter
        LDI 0        ; A = 0, the sum
loop:   ADD R1       ; A = A + R1
        DEC R1       ; count down; sets Z at zero
        BNZ loop     ; repeat until R1 is zero
        OUT 0        ; send A to port 0
        HALT         ; stop here
```

[Datasheet](docs/info.md#microcpu) ·
[Repository](https://github.com/kdp1965/ttihp27a-um-pettit-microcpu-7t), with the assembler, software
model, demo board host and FPGA build

## Micro Maze

An endless maze that scrolls across a VGA display, after the one-line Commodore 64 program
`10 PRINT CHR$(205.5+RND(1)); : GOTO 10`. The maze is not stored anywhere: the chip works out every
pixel as the display draws it.

<img alt="The Micro Maze display" src="docs/maze_maze.png" width="480">

- 640 x 480 at 60 Hz, on the Tiny VGA Pmod pinout
- Four maze colors, four background colors, two cell sizes and four different mazes
- The maze repeats only after ten days

[Datasheet](docs/info.md#micro-maze) ·
[Try it in your browser](https://vga-playground.com/?repo=https://github.com/kdp1965/ttihp27a-um-pettit-micro-maze-7t) ·
[Repository](https://github.com/kdp1965/ttihp27a-um-pettit-micro-maze-7t), with the software model,
test bench and FPGA build

## How the tile was built

- [`BUILD.md`](BUILD.md): the container, its double-height slot, the build steps and the layout of
  this repository
- [`HARDEN.md`](HARDEN.md): the log of every layout run
- [`macros/SOURCES.md`](macros/SOURCES.md): which version of each design is in the tile, and the
  checks it passed

## Related tiles

- [Micro audio](https://github.com/kdp1965/ttihp27a-um-pettit-micro-audio): the second tile with this
  container on the shuttle. It holds my ADPCM audio decoder in both PDK and seven-track cells, and a
  full audio player.
- [7T characterization](https://github.com/kdp1965/ttihp27a-um-pettit-7t-char-quad): measures the
  seven-track cells against the PDK's own cells.

Licensed under [Apache 2.0](LICENSE).
