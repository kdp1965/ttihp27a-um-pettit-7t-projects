<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

The 7T projects tile is a 1x1 Tiny Tapeout tile that carries three separately hardened
designs. It is built the way the shuttle builds its micro tile container: the container is
hardened once with empty slots, and the finished layout of each design is placed into its slot
afterwards. The shuttle's container holds four micro tiles in two columns. This tile keeps the
right column as it is and merges the left column into one slot two micro tiles high. A design
in that slot gets more than two and a half micro tiles of core area, and it gets the seven
bidirectional pins that a micro tile does not have.

All three designs are hardened in Michael Bell's seven-track standard cell library for
sg13cmos5l, `sg13cmos5l7t` ([ihp-cmos5l-7t](https://github.com/MichaelBell/ihp-cmos5l-7t)).
They are working designs on the library rather than test structures. The library's comparison
against the PDK's own cells is the
[7T characterization tile](https://github.com/kdp1965/ttihp27a-um-pettit-7t-char-quad).

![The assembled tile. The TTLC-lite fills the 1x2 slot on the left, the MicroCPU is in the upper right slot and the Micro Maze in the lower right slot. The container's own logic lives in the strip above the slots and in the spine between the columns.](layout.png)

The tile consists of:

- One 1x2 slot on the left, 96.48 x 141.12 um, with a clock, a reset, eight inputs, eight
  outputs and seven bidirectional pins.
- Two standard micro tile slots on the right, 86.40 x 68.04 um each, with a clock, a reset,
  eight inputs and eight outputs.
- A two-bit select on the two upper bidirectional pins that connects one slot at a time to the
  tile's pins.
- The container's own logic, hardened in the PDK's cells, which gates the clock, the reset and
  the inputs of each slot and multiplexes the outputs.

### The three designs

| Select code | Slot | Design | What it does | Notes |
| :--------------- | :--------------- | :----------------- | :------------------------------------------------ | :---------------------------------------- |
| 1x | left, 1x2 | TTLC-lite | An MC14500B one-bit controller. It streams its program from the QSPI Pmod's flash, scans a 74HC595 / 74HC165 chain for 16 outputs and 16 inputs, keeps 4096 bits of its I/O space in the Pmod's first PSRAM, and has a second chip select for an external I/O device. | [ttihp27a-um-pettit-ttlc-7t](https://github.com/kdp1965/ttihp27a-um-pettit-ttlc-7t). 10789 um2, 83% of the slot. |
| 01 | upper right | MicroCPU | A bit-serial 4-bit accumulator CPU. The host holds the program and the data memory and feeds one instruction word at a time. This port adds an 8-bit stack pointer and multiply and divide steps. | [ttihp27a-um-pettit-microcpu-7t](https://github.com/kdp1965/ttihp27a-um-pettit-microcpu-7t). 3943 um2, 79% of the slot. |
| 00 | lower right | Micro Maze | An endless 10 PRINT maze scrolling across a 640 x 480 VGA display. Nothing is stored: which diagonal a cell shows is a hash of its position, and a 16-bit LFSR names each 800-pixel block so the strip repeats only after ten days. | [ttihp27a-um-pettit-micro-maze-7t](https://github.com/kdp1965/ttihp27a-um-pettit-micro-maze-7t). 3750 um2, 75% of the slot. |

The select code is the value of the two select pins, the upper pin first. An `x` means the
lower pin does not matter. The hardened macros are `tt_um_pettit_ttlc_7t`,
`tt_um_pettit_microcpu_7t` and `tt_um_pettit_micro_maze_7t`; each one's repository holds its
RTL, its bench and its own datasheet.

### Tile selection

The two upper bidirectional pins, `uio[7]` and `uio[6]`, are the container's select inputs,
and the chip never drives them. Driving `uio[7]` high connects the 1x2 slot to the tile's pins. With
`uio[7]` low, `uio[6]` chooses between the two micro slots: high selects the upper right slot
and low selects the lower right slot. While the 1x2 slot is selected, `uio[6]` is also that
slot's seventh bidirectional pin, as the next section describes.

The container does four things with the select:

- The selected slot receives the tile's clock, reset and eight inputs unchanged.
- The unselected slots see their clock, reset and inputs held low, so they sit in reset
  without toggling.
- The tile's eight outputs are driven by the selected slot.
- The seven lower bidirectional pins follow the 1x2 slot's outputs and output enables while
  it is selected, and they are inputs otherwise.

One design at a time therefore owns every pin of the tile, and the other two are quiet. The
select is a plain input decode with no register behind it, which is why it has to be set
before the reset is released.

| `uio[7]` | `uio[6]` | Selected slot | Design | Notes |
| :----------: | :----------: | :-------------- | :------------- | :------------------------------------------------- |
| 1 | x | left, 1x2 | TTLC-lite | `uio[6]` is then the TTLC-lite's PSRAM chip select |
| 0 | 1 | upper right | MicroCPU | |
| 0 | 0 | lower right | Micro Maze | The state with both pins low or left floating |

**NOTE:** Change the select only while `rst_n` is low, then release the reset. A slot that is
deselected while it is running is reset immediately. A slot selected while the clock is
running would receive a partial first clock pulse, because the clock gate is combinational.

### The bidirectional pins

The seven lower bidirectional pins belong to the 1x2 slot. The TTLC-lite drives them as its
QSPI interface while it is selected, and the container turns all of them into inputs whenever
a micro slot is selected. The pin `uio[6]` is the TTLC-lite's PSRAM chip select while the 1x2
slot is selected and the micro slot select otherwise. The pin `uio[7]` is always an input.

The pinout matches the Tiny Tapeout QSPI Pmod, which places the flash on chip select 0 and its
two PSRAMs on the two upper pins:

| Pin | Owner | Direction | Function | Notes |
| :----------------- | :---------------------- | :--------------------- | :---------------------- | :---------------------------------------- |
| `uio[0]` | 1x2 slot | output | flash chip select | QSPI Pmod CS0 |
| `uio[1]` | 1x2 slot | output, then input | flash SD0, PSRAM SI | An output during the command and address, an input while data returns |
| `uio[2]` | 1x2 slot | input | flash SD1, PSRAM SO | |
| `uio[3]` | 1x2 slot | output | serial clock | Shared by the flash, the PSRAM and the external I/O device |
| `uio[4]`, `uio[5]` | 1x2 slot | input | flash SD2, SD3 | |
| `uio[6]` | 1x2 slot when selected, else the container | output while the 1x2 slot is selected | PSRAM chip select, or the micro slot select | High in reset and between accesses, so the host can program the flash while the design is held in reset |
| `uio[7]` | container | input | select, upper bit | The Pmod's second PSRAM chip select |

**NOTE:** With the QSPI Pmod plugged in, the 1x2 slot's select code holds the second PSRAM's
chip select high, so that PSRAM never answers. The micro slots' codes hold it low, but the
container drives no bidirectional output then, so the PSRAM sees no clock and stays idle.

### The slots

| | 1x2 slot | Micro slot | Notes |
| :--------------- | :---------------------------------- | :------------------------------ | :------------------------------------------ |
| Tile size | 96.48 x 141.12 um | 86.40 x 68.04 um | The 1x2 slot spans two micro slots, the gap between them, two of the container's rows above them and 10.08 um of the spine |
| Core | 47 seven-track rows of 195 sites, 12934 um2 | 21 rows of 168 sites, 4979 um2 | 2.6 micro cores |
| Pins | 39 on Metal3: 18 on the right edge facing the spine, 21 on the top edge | 18 on Metal3, on the edge facing the spine | The 21 top pins are the bidirectional in, out and enable signals in three groups of seven |
| Routing | Metal1 to Metal4, except a lane over each pair of the container's Metal4 power stripes | The same | The container routes no Metal4 signal of its own over a slot |
| Power | Metal3 straps every 15.12 um, a Metal2 stripe pair at each quarter point of the core | Metal3 straps every 15.12 um, two Metal2 stripe pairs | The container's Metal4 stripes cross the slots and feed the straps through vias |

![The TTLC-lite on the 1x2 tile. Its 18 micro tile pins are on the right edge in the upper half, and its 21 bidirectional pins are on the top edge between the container's power stripe lanes.](tall_layout.png)

## How to test

The same four steps select and start any of the three designs:

1. Hold `rst_n` low and set the two select pins to the code of the design you want, from the
   select table above.
2. Connect the design's hardware to the input, output and bidirectional ports as described
   in its section below.
3. Set the clock. The TTLC-lite and the container were hardened at 50 MHz, the Micro Maze
   expects 25.175 MHz, and the MicroCPU is stepped by the host at any rate up to 20 MHz.
4. Release `rst_n` and drive the design through `ui_in` and `uo_out` as if it were alone on
   the tile. The demo board's RP2 can drive all of these pins.

The sections below summarize each design. Its own repository has the full description, the
test programs and the host-side tools.

### The TTLC-lite (select code 1x)

The TTLC-lite runs a program of 16-bit words from the flash on the QSPI Pmod, one instruction
per word, and talks to the outside world through a shift-register chain, the direct pins and
the PSRAM bits. To run a program:

1. Assemble it with the TTLC-lite repository's assembler:
   `python3 tools/ttlc_asm.py prog.asm -o prog.bin`.
2. Plug the QSPI Pmod into the bidirectional port and program the flash with
   `python3 tools/board_flash.py prog.bin [PORT]`. The script holds the design in reset,
   where its bidirectional pins are inputs, and drives the Pmod as plain SPI from the demo
   board's RP2.
3. Wire the chain, two 74HC595 followed by two 74HC165, to the three chain pins and the chain
   input pin. On the demo board, `python3 tools/board_ttlc.py [PORT] --clock HZ` has the RP2's
   PIO stand in for the chain, runs the design and checks the test program's truth table.
4. Set the clock (50 MHz at most), raise the run input and release the reset. The program
   streams from word 0, and every `NOPO` instruction runs one scan of the chain.

The pins of the input and output ports:

| Pin | Direction | Function | Notes |
| :------------- | :--------------- | :------------------------------------- | :------------------------------------------------ |
| `ui[0]` | input | chain data in | From the last 74HC165 |
| `ui[6:1]` | input | direct inputs `P1` to `P6` | Read at addresses 0x41 to 0x46 |
| `ui[7]` | input | run | Low holds the core, and no scan starts |
| `uo[2:0]` | output | chain data out, shift clock, latch | To the first 74HC595 |
| `uo[6:3]` | output | direct outputs `D0` to `D3` | Addresses 0x60 to 0x63, read back as written |
| `uo[7]` | output | external I/O chip select | High except during an access with the `XIO` bit set |

The 8-bit address of an instruction selects one bit of the I/O map:

| Address | Bit | Notes |
| :--------------- | :------------------------------------- | :------------------------------------------------------- |
| 0x00 - 0x0F | `OUT0` to `OUT15`, the 74HC595 chain | Presented at the end of the next scan |
| 0x10 - 0x1F | `IN0` to `IN15`, the 74HC165 chain | Captured by the last scan |
| 0x20 - 0x3F | `S0` to `S31`, storage | Cleared by reset |
| 0x40 - 0x47 | `P0` to `P7`, the input pins as read | `P0` is the chain input pin, `P7` the run pin |
| 0x48 | `RR`, the result register | |
| 0x49, 0x4A | constant 0, constant 1 | `IEN ONE` and `OEN ONE` enable all inputs and outputs |
| 0x50 | `PG`, the PSRAM page | Address bit 11 of every PSRAM access: 0 selects bytes 0 to 2047, 1 selects 2048 to 4095 |
| 0x51 | `XIO`, the external I/O steer | While set, PSRAM accesses go out with `uo[7]` low instead of `uio[6]` |
| 0x60 - 0x63 | `D0` to `D3`, the direct output flops | |
| 0x80 - 0xFF | `M0` to `M2047`, a PSRAM bit | One byte of the PSRAM per bit; `X0` to `X2047` are the same addresses named for the external device |

A minimal program reads as follows. The instructions `IEN ONE` and `OEN ONE` enable the inputs and the outputs,
`LD IN0` and `AND IN1` compute the AND of two chain inputs, `STO OUT0` writes it to the first
chain output, and `NOPO` runs the scan that makes it visible. Any address not in the table
reads 0.

**NOTE:** The PSRAM's bytes are random at power-up. A program writes a PSRAM bit before it
reads it.

**NOTE:** An external I/O device on the Pmod's clock, SI and SO lines with its select on
`uo[7]` sees a Fast Read (0x0B) for every read of an `M` bit and a Write (0x02) for every
store to one. It must leave SO floating while its select is high, because the line is also the
PSRAM's SO and the flash's SD1, and it must present the input bit within the eight wait clocks
of the read, 330 ns at 24 MHz.

**NOTE:** The page bits change only when a store to them executes, never during an access, so
neither chip select glitches. Both selects are high in reset and between accesses.

### The Micro Maze (select code 00)

The Micro Maze needs only a VGA Pmod and a monitor:

1. Plug a [Tiny VGA Pmod](https://github.com/mole99/tiny-vga) into the output port and connect
   a monitor.
2. Set the clock to 25.175 MHz. 25 MHz works on most monitors.
3. Release the reset. With all inputs low the maze is light blue on blue, in cells of 16 x 16
   pixels, and scrolls to the left.

| Input | Function | Notes |
| :------------- | :---------------------------- | :------------------------------------------------------- |
| `ui[1:0]` | the colour of the maze | 0 light blue, 1 white, 2 yellow, 3 green |
| `ui[3:2]` | the colour behind it | 0 blue, 1 black, 2 dark green, 3 dark red |
| `ui[4]` | hold | High: the maze stands still |
| `ui[5]` | big cells | High: cells of 32 x 32 pixels |
| `ui[7:6]` | maze select | One of four mazes |

| Output | Signal | Notes |
| :-------- | :----- | :---------------------- |
| `uo[0]` | R1 | The Tiny VGA pinout |
| `uo[1]` | G1 | |
| `uo[2]` | B1 | |
| `uo[3]` | VSYNC | |
| `uo[4]` | R0 | |
| `uo[5]` | G0 | |
| `uo[6]` | B0 | |
| `uo[7]` | HSYNC | |

### The MicroCPU (select code 01)

The MicroCPU keeps nothing but its registers on the chip. The host is the program memory, the
data memory, the I/O ports and the return stack: it reads the program counter from the output
port and presents the instruction at that address on the input port. An instruction is a
4-bit opcode in the upper half of the input port and a 4-bit operand in the lower half, and it
takes four clocks. Reset the CPU with the clock low, then for each word:

1. Read the low eight bits of the program counter from the outputs while the clock is low.
2. Put the instruction word on the inputs and give four clocks. For the address word after a
   `JMP`, give four clocks with three address bits on the low inputs at a time.
3. After the third rising edge, while the clock is high, read the flags. Then, with the clock
   low before the fourth rising edge, read the upper four bits of the next program counter
   and the accumulator.
4. After the fourth rising edge, while the clock is high, read R1 and R0. After `INSP`, `PUSH`
   or `LDSP` that byte is the stack pointer instead; keep it.
5. If the instruction was `OUT`, `STM`, `STN` or `PUSH`, act on it with the registers just
   read. R3 and R2, which `STN` addresses with, are read after the first rising edge.

What the output port shows through an instruction:

| Phase | Clock | `uo_out` | Notes |
| :--------- | :--------- | :---------------------------------------------- | :------------------------------------------- |
| 1 | high | R3 in the upper half, R2 in the lower | As they were before this instruction |
| 3 | high | C on bit 4, Z on bit 5 | As they will be after this instruction |
| 3 | low | the next PC's upper four bits in the lower half, A in the upper | |
| 0 | high | R1 in the upper half, R0 in the lower | SP instead after `INSP`, `PUSH` and `LDSP` |
| 0 | low | PC bits 7 to 0 | |

The MicroCPU repository documents the instruction set, and its `tools/microcpu.py` is the
assembler and the host model that the gate-level bench of this tile also uses.

## External hardware

- The Tiny Tapeout QSPI Pmod on the bidirectional port, for the TTLC-lite's program in the
  flash and its 4096 PSRAM bits in the first PSRAM.
- A chain of two 74HC595 and two 74HC165 on the TTLC-lite's chain pins, or the demo board's
  PIO standing in for it.
- Optionally an external SPI I/O device, such as an FPGA or a PIO state machine, that decodes
  Fast Read and Write on the Pmod's clock, SI and SO lines with its select on the TTLC-lite's
  second chip select output.
- A Tiny VGA Pmod and a monitor for the Micro Maze.
- Nothing beyond the demo board's RP2 for the MicroCPU, which it serves as program and data
  memory.
