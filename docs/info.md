<!---
Written by tools/build_datasheet.py: do not edit. The sources are docs/tile.md and the docs/info.md
of each project's repository.
-->

## How it works

This tile holds three independent designs. Two pins select one of them, and that design then has the
tile's pins to itself:

| `uio[7:6]` | Design | What it is | Clock | Notes |
| :------------- | :--------------- | :--------------------------------- | :------------- | :------------------------- |
| 1x | TTLC | A programmable logic controller built around a 1-bit CPU | Up to 50 MHz | Needs the QSPI Pmod |
| 01 | MicroCPU | A 4-bit CPU that runs programs supplied by a host | Up to 20 MHz | The demo board can be the host |
| 00 | Micro Maze | An endless maze scrolling across a VGA display | 25.175 MHz | Needs a VGA Pmod and a monitor |

An `x` means the value of `uio[6]` does not matter. Each design has its own section below, with its
full datasheet.

The designs are built with Michael Bell's
[seven-track standard cell library](https://github.com/MichaelBell/ihp-cmos5l-7t) for IHP
sg13cmos5l. The library has not been tested in silicon, and these designs will be part of its
functional tests.

### Structure of the tile

The tile is a container with three slots. Each design is laid out separately and then placed in its
slot, in the same way as Tiny Tapeout's micro tiles. A standard container holds four micro tiles.
Here the two on the left are merged into one larger slot, which also has bidirectional pins.

![The tile's layout: TTLC on the left, MicroCPU at the upper right and Micro Maze at the lower right](layout.png)

| Slot | Design | Size | Cell area | Notes |
| :------------- | :--------------- | :----------------------- | :------------- | :------------------------- |
| Left | TTLC | 96.48 x 141.12 um | 10789 um2 | Also has `uio[6:0]` |
| Upper right | MicroCPU | 86.40 x 68.04 um | 3943 um2 | Standard micro tile size |
| Lower right | Micro Maze | 86.40 x 68.04 um | 3750 um2 | Standard micro tile size |

The container's own logic is between and above the slots. It is made of standard PDK cells and
connects the selected design to the pins:

- The selected design receives `clk`, `rst_n` and `ui_in`, and drives `uo_out`.
- The other two designs see `clk`, `rst_n` and `ui_in` held low, so they do nothing.
- TTLC controls `uio[6:0]` while it is selected. Otherwise the chip drives none of the `uio` pins.

### Shared pins

The function of `ui_in` and `uo_out` depends on the selected design and is described in its section.
The bidirectional pins work as follows:

| Pin | With TTLC selected | With MicroCPU or Micro Maze selected | Notes |
| :------------- | :--------------------------- | :----------------------------- | :----------------------- |
| `uio[5:0]` | Flash and PSRAM interface | Not used | Matches the QSPI Pmod |
| `uio[6]` | PSRAM chip select, an output | Design select, an input | |
| `uio[7]` | Design select, high | Design select, low | Always an input |

On the QSPI Pmod, `uio[7]` is the chip select of the second PSRAM. Selecting TTLC holds it high, so
that PSRAM stays off and cannot disturb the other two memory chips.

**NOTE:** Do not drive `uio[6]` from outside while TTLC is selected. The chip drives it.

## How to test

These steps select and start any of the designs. The commands are for the demo board, where `tt` is
the demo board object.

1. Connect the hardware the design needs, listed below. Turn off all the input switches on the demo
   board, because the board does not drive an input whose switch is on.
2. Enable the tile, stop the clock and hold the reset low:

   ```
   from ttboard.mode import RPMode
   tt.shuttle.tt_um_pettit_7t_projects.enable()
   tt.clock_project_stop()
   tt.mode = RPMode.ASIC_RP_CONTROL
   tt.reset_project(True)
   tt.uio_oe_pico.value = 0x80
   tt.uio_in.value = 0x00
   ```

   The last two lines drive `uio[7]` low and release `uio[6]`, in case TTLC was selected before.

3. Select the design. Write `tt.uio_oe_pico.value` first, which chooses the `uio` pins the board
   drives, and then `tt.uio_in.value`, which sets their levels:

   | Design | `uio_oe_pico` | `uio_in` | Notes |
   | :--------------- | :----------------- | :----------- | :----------------------------------- |
   | TTLC | 0x80 | 0x80 | The board must not drive `uio[6]` |
   | MicroCPU | 0xC0 | 0x40 | |
   | Micro Maze | 0xC0 | 0x00 | |

4. Follow the "How to test" part of the design's section for its clock, inputs and programs.

**NOTE:** Change the select pins only while `rst_n` is low. To change to another design, go back to
step 2.

**NOTE:** TTLC and Micro Maze only reset on a clock
edge, and a design that is not selected gets no clock. Give the new design at least one clock while
the reset is low, or it may start in an unknown state.

## External hardware

| Design | Hardware | Notes |
| :--------------- | :---------------------------------------- | :---------------------------------------- |
| TTLC | [QSPI Pmod](https://github.com/mole99/qspi-pmod) on the bidirectional port | Two 74HC595 and two 74HC165 shift registers add 16 outputs and 16 inputs |
| MicroCPU | None | The demo board's microcontroller is the host |
| Micro Maze | [Tiny VGA Pmod](https://github.com/mole99/tiny-vga) on the output port, and a VGA monitor | |

## TTLC

Repository: [ttihp27a-um-pettit-ttlc-7t](https://github.com/kdp1965/ttihp27a-um-pettit-ttlc-7t)

### How it works

TTLC is a small programmable logic controller (PLC). It reads inputs, evaluates a logic
program, drives outputs and repeats. The processor is a Verilog version of the Motorola
MC14500B, a 1-bit CPU from 1977 with sixteen instructions. Each instruction works on a single
bit, and the running result is kept in a 1-bit accumulator called the Result Register (RR).

The program is stored in the flash chip of the Tiny Tapeout QSPI Pmod, and the controller reads
it one instruction at a time. Everything a program can read or write is a numbered bit:

| Resource | Size | Notes |
| :--- | :--- | :--- |
| Chain outputs and inputs | 16 + 16 | External 74HC595 and 74HC165 shift registers on four pins |
| Direct inputs | 6 | `ui[6:1]` |
| Direct outputs | 4 | `uo[6:3]` |
| On-chip storage | 32 bits | Cleared by reset |
| PSRAM storage | 4096 bits | In the QSPI Pmod's first PSRAM chip |
| External I/O | 4096 in + 4096 out | Optional SPI device, such as an FPGA, with its own chip select |
| Program | 16K words | 32 KB of flash, one or two words per instruction |

![TTLC block diagram](ttlc_block_diagram.png)

#### A first program

This program is a motor start/stop latch. A press of START turns the motor on, and it stays on
until STOP is pressed.

```
        NOPO       ; scan: send OUT0 to the chain, read IN0 and IN1
        LD   IN0   ; RR = START button
        OR   OUT0  ; ...or the motor is already running
        ANDC IN1   ; ...and the STOP button is not pressed
        STO  OUT0  ; motor output, sent by the next scan
        STO  D0    ; same value on pin uo[3], immediately
        NOPF       ; start again from the top
```

Two instructions that do nothing on the original MC14500B control the loop here. `NOPO` runs an
I/O scan, which exchanges all 32 chain bits with the shift registers. `NOPF` restarts the
program at word 0. At 50 MHz this loop repeats every 5.7 us.

**NOTE:** The chain inputs read 0 until the first scan. Put a `NOPO` at the top of the program so
that the first pass uses real input values.

#### Instructions

In this table, `bit` is the bit the instruction addresses.

| Code | Mnemonic | Operation | Notes |
| :--- | :--- | :--- | :--- |
| 0 | `NOPO` | Scan the I/O chain | The program waits for the scan to finish |
| 1 | `LD` | RR = bit | |
| 2 | `LDC` | RR = NOT bit | |
| 3 | `AND` | RR = RR AND bit | |
| 4 | `ANDC` | RR = RR AND NOT bit | |
| 5 | `OR` | RR = RR OR bit | |
| 6 | `ORC` | RR = RR OR NOT bit | |
| 7 | `XNOR` | RR = NOT (RR XOR bit) | 1 when the two are equal |
| 8 | `STO` | bit = RR | |
| 9 | `STOC` | bit = NOT RR | |
| A | `IEN` | Input enable = bit | While 0, instructions 1 to 7 see every bit as 0 |
| B | `OEN` | Output enable = bit | While 0, `STO` and `STOC` write nothing |
| C | `JMP` | Jump to a word address | Also saves a return address, so it serves as a call |
| D | `RTN` | Return | Continues after the most recent `JMP` |
| E | `SKZ` | Skip the next instruction if RR = 0 | Skips both words of a `JMP` |
| F | `NOPF` | Restart the program at word 0 | Stored bits keep their values |

Reset clears RR and sets both enables to 1. `IEN ONE` and `OEN ONE` turn the enables back on
after a program has turned them off.

**NOTE:** Only one return address is saved. A `JMP` inside a subroutine replaces it, so
subroutines cannot be nested.

#### Bit addresses

The assembler accepts the names in this table, so most programs never use a numeric address.

| Address | Name | Access | Notes |
| :--- | :--- | :--- | :--- |
| 0x00 - 0x0F | `OUT0` - `OUT15` | Read/write | Chain outputs; the pins change at the next scan |
| 0x10 - 0x1F | `IN0` - `IN15` | Read | Chain inputs, as captured by the last scan |
| 0x20 - 0x3F | `S0` - `S31` | Read/write | On-chip storage |
| 0x40 - 0x47 | `P0` - `P7` | Read | The `ui` pins, read live; `P1` to `P6` are the direct inputs |
| 0x48 | `RR` | Read | The Result Register |
| 0x49, 0x4A | `ZERO`, `ONE` | Read | Constants |
| 0x50 | `PG` | Read/write | Page select for the `M` and `X` bits |
| 0x51 | `XIO` | Read/write | 0 = PSRAM, 1 = external I/O device |
| 0x60 - 0x63 | `D0` - `D3` | Read/write | Direct outputs; the pins change immediately |
| 0x80 - 0xFF | `M0` - `M2047`, `X0` - `X2047` | Read/write | PSRAM or external I/O bits, described below |

All other addresses read 0. Reset clears every writable bit on the chip, but not the PSRAM.

#### Instruction format

Each instruction is one 16-bit word, stored high byte first. The program starts at flash
address 0.

| Bits | Field | Notes |
| :--- | :--- | :--- |
| 15:12 | Bank | Upper four bits of an `M` or `X` bit number, otherwise 0 |
| 11:4 | Address | From the table above |
| 3:0 | Instruction code | |

As an example, `STO OUT3` is 0x0038: address 0x03, code 8. An `M` or `X` bit number is split into
a bank of 128 bits and an offset within it, and the address field is 0x80 plus the offset. Bit
200 is bank 1, offset 72 (0x48), so `LD M200` is 0x1C81.

A `JMP` takes two words, 0x000C followed by the target word address.

#### PSRAM bits

The names `M0` to `M2047` refer to bits in the Pmod's first PSRAM and work with every instruction
that takes a bit. The page bit `PG` selects between two sets of 2048, for 4096 in total. Each bit
occupies one PSRAM byte, which holds 0 or 1.

**NOTE:** PSRAM contents are random at power-up, so write each bit before reading it. The PSRAM
also needs 150 us after power-up before its first access, and a clock of at least 13 MHz to stay
within its 8 us limit on a single transaction.

#### External I/O

Setting the `XIO` bit sends the same accesses to an external device instead of the PSRAM. The
device uses the same clock and data pins but has its own chip select, `uo[7]`. Loads read the
device's inputs and stores write its outputs. The names `X0` to `X2047` are the same addresses as
`M0` to `M2047`, and using them makes the intent clear. The `XIO` bit alone decides where an
access goes. This example copies chain input 13 to external output 5:

```
        LD   ONE
        STO  XIO   ; select the external device
        LD   IN13  ; on-chip bits are still available
        STO  X5    ; write external output 5
        LD   ZERO
        STO  XIO   ; back to the PSRAM
```

The device must act as an SPI mode 0 slave that understands two commands:

| Access | Bytes sent by the chip | Response |
| :--- | :--- | :--- |
| Read | 0x0B, 24-bit address, 8 wait clocks | One byte; only its last bit, bit 0, is used |
| Write | 0x02, 24-bit address, data byte 0x00 or 0x01 | None |

Address bits 10:0 are the bit number, bit 11 is `PG`, and the rest are 0. The serial clock runs at
half the system clock.

**NOTE:** The device must release its data output whenever `uo[7]` is high, because the flash and
PSRAM drive the same wire.

**NOTE:** A load skipped by `SKZ` still performs its serial read, although the result is ignored.
Avoid external inputs that change state when they are read. A skipped store sends nothing.

#### The I/O chain

Each scan runs in three steps:

1. The latch pin pulses low, and the 74HC165s capture the 16 inputs.
2. Sixteen shift clocks, at 1/8 of the system clock, move the outputs out and the inputs in. Bit
   15 goes first in both directions.
3. The latch pulses low again, and the 74HC595 outputs change on its rising edge.

The outputs therefore all change together, and the inputs stay constant between scans.

#### Speed

These are the costs in system clocks, measured in simulation. At 50 MHz, 10 clocks is 200 ns.

| Instruction | Clocks | Notes |
| :--- | :--- | :--- |
| Any on-chip bit, `SKZ` | 10 | |
| `JMP` taken | 100 | The flash read restarts at the new address |
| `RTN`, `NOPF` | 92 | The same restart |
| `NOPO` | 143 | One complete scan |
| Load from an `M` or `X` bit | 190 | The flash read is interrupted and restarted |
| Store to an `M` or `X` bit | 174 | The same interruption |

Keep frequently used values in `S0` to `S31`, and use the PSRAM for bulk storage.

#### Inside the fetch unit

The fetch unit owns the serial pins. It reads the flash with the Fast Read Quad Output command
(0x6B), which needs one address and then streams consecutive words, four bits per serial clock.
When the processor is waiting, the serial clock stops with the flash still selected, and the
stream resumes where it left off. A jump, a return, a restart or an `M`/`X` access ends the
stream, and the fetch unit then sends a new read command.

![The streaming fetch unit](ttlc_fetch_diagram.png)

The I/O block decodes the address and connects the processor to the selected bit.

![The I/O block](ttlc_io_diagram.png)

#### Pins

| Pin | Direction | Function | Notes |
| :--- | :--- | :--- | :--- |
| `ui[0]` | Input | Chain data in | From the 74HC165s |
| `ui[6:1]` | Input | Direct inputs | `P1` to `P6` |
| `ui[7]` | Input | Run | High runs the program; low pauses it before the next instruction |
| `uo[0]` | Output | Chain data out | To the 74HC595s |
| `uo[1]` | Output | Chain shift clock | Shared by all four chain chips |
| `uo[2]` | Output | Chain latch | Shared by all four chain chips |
| `uo[6:3]` | Output | Direct outputs | `D0` to `D3`, with `D0` on `uo[3]` |
| `uo[7]` | Output | External I/O chip select | Active low |
| `uio[0]` | Output | Flash chip select | Active low |
| `uio[1]` | In/out | SD0 | Serial data from the chip; also flash data in |
| `uio[2]` | Input | SD1 | Serial data to the chip, from all three devices |
| `uio[3]` | Output | SCK | Serial clock for all three devices |
| `uio[4]`, `uio[5]` | Input | SD2, SD3 | Flash only |
| `uio[6]` | Output | PSRAM chip select | Active low |
| `uio[7]` | Input | Design select | Belongs to the shared tile; high selects TTLC |

During reset the flash pins are inputs, so the demo board can program the flash. Both other chip
selects are held high.

### How to test

TTLC is one of three designs on a shared tile, the
7T projects tile. Pin `uio[7]` must
be high to select it. Run the commands below from the
[TTLC repository](https://github.com/kdp1965/ttihp27a-um-pettit-ttlc-7t). The flash tool
needs the Python package `mpremote`.

1. Save the motor program above as `motor.asm` and assemble it:
   `python3 tools/ttlc_asm.py motor.asm -o motor.bin`
2. Plug the QSPI Pmod into the bidirectional port and write the program to its flash:
   `python3 tools/board_flash.py motor.bin --project tt_um_pettit_7t_projects`
3. Wire the chain as described under External hardware.
4. With `rst_n` low, drive `uio[7]` high and start the clock, 50 MHz at most.
5. Set `ui[7]` (run) high, then release `rst_n`.
6. Set `IN0` high briefly. `OUT0` and `uo[3]` go high and stay high.
7. Set `IN1` high. Both go low.

To try the chip without a chain, use direct pins only. This program copies the AND of `ui[1]` and
`ui[2]` to `uo[3]`:

```
        LD   P1
        AND  P2
        STO  D0
        NOPF
```

The repository also has a self-checking test program, `test/io_test.asm`, a simulation test bench
and an FPGA build.

### External hardware

- **[QSPI Pmod](https://github.com/mole99/qspi-pmod)**, required. Its flash holds the program, and
  its first PSRAM holds the `M` bits.
- **Shift-register chain**, for the `OUT` and `IN` bits: two 74HC595 and two 74HC165, powered at
  3.3 V and wired as below.
- **Switches and LEDs**, optional, on the direct inputs and outputs.
- **External I/O device**, optional, as described under External I/O. A PSRAM chip such as the
  APS6404L also works and adds another 4096 storage bits.

| Chip | Serial connection | Bits | Notes |
| :--- | :--- | :--- | :--- |
| 74HC595 #1 | SER from `uo[0]` | QA - QH = `OUT0` - `OUT7` | |
| 74HC595 #2 | SER from QH' of #1 | QA - QH = `OUT8` - `OUT15` | |
| 74HC165 #1 | QH to `ui[0]` | A - H = `IN8` - `IN15` | SER from QH of #2 |
| 74HC165 #2 | QH to SER of #1 | A - H = `IN0` - `IN7` | Tie SER low |

Connect `uo[1]` to SRCLK on both 74HC595s and CLK on both 74HC165s. Connect `uo[2]` to RCLK on
both 74HC595s and SH/LD on both 74HC165s. Tie OE low and SRCLR high on the 74HC595s, and CLK INH
low on the 74HC165s.

## MicroCPU

Repository: [ttihp27a-um-pettit-microcpu-7t](https://github.com/kdp1965/ttihp27a-um-pettit-microcpu-7t)

### How it works

MicroCPU is a 4-bit CPU with no memory of its own. A host, normally the microcontroller on the
Tiny Tapeout demo board, acts as its program memory, data memory and I/O ports. The CPU shows the
address of the next instruction on its outputs, and the host answers with that instruction on the
inputs. The CPU needs only eight inputs, eight outputs, a clock and a reset.

Arithmetic is bit-serial: the CPU works on one bit per clock, so every instruction takes four
clocks. This keeps the logic small enough for a slot about a quarter the size of a normal Tiny
Tapeout tile.

![MicroCPU block diagram](microcpu_block_diagram.png)

| Register | Bits | Purpose |
| :----------- | :-------- | :------------------------------------------------------------ |
| A | 4 | Accumulator: one operand and the result of most instructions |
| R0 - R3 | 4 each | General registers. The pairs R1:R0 and R3:R2 also serve as 8-bit memory addresses |
| SP | 8 | Stack pointer |
| C | 1 | Carry flag |
| Z | 1 | Zero flag |
| PC | 12 | Program counter, for programs of up to 4096 words |

Reset clears all of them, so a program starts at address 0.

#### A first program

This program adds 5 + 4 + 3 + 2 + 1 and sends the result, 15, to output port 0.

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

The assembler, `tools/microcpu.py`, turns each line into one 8-bit word. `HALT` is not a real
instruction; the assembler replaces it with a branch to itself.

#### Instructions

The upper four bits of an instruction select the operation. The lower four are a number `n`, a
port `p`, or a function code that includes a register `r`. Codes below are in hexadecimal, and
`rr` is the register number in binary. The Flags column lists the flags an instruction changes.

**Arithmetic and logic**

| Code | Instruction | Operation | Flags |
| :-------- | :------------ | :-------------------------------- | :----- |
| 0n | `LDI n` | A = n | Z |
| 1n | `ADI n` | A = A + n | Z C |
| 2n | `ANI n` | A = A AND n | Z |
| 3n | `ORI n` | A = A OR n | Z |
| 4n | `XRI n` | A = A XOR n | Z |
| 5n | `CPI n` | Compare A with n | Z C |
| 6, 00rr | `ADD r` | A = A + r | Z C |
| 6, 01rr | `ADC r` | A = A + r + C | Z C |
| 6, 10rr | `SUB r` | A = A - r | Z C |
| 6, 11rr | `SBC r` | A = A - r - 1 + C | Z C |
| 7, 00rr | `AND r` | A = A AND r | Z |
| 7, 01rr | `OR r` | A = A OR r | Z |
| 7, 10rr | `XOR r` | A = A XOR r | Z |
| 7, 11rr | `CMP r` | Compare A with r | Z C |
| 90 | `SHR` | Shift A right, 0 into bit 3 | Z C |
| 91 | `RRC` | Shift A right, C into bit 3 | Z C |
| 92 | `SHL` | Shift A left, 0 into bit 0 | Z C |
| 93 | `RLC` | Shift A left, C into bit 0 | Z C |

After an addition, C is the carry out. After a shift, C is the bit shifted out. After a subtraction
or compare, C is 1 when there was no borrow, so `CPI n` followed by `BC` branches when A >= n.

**Registers**

| Code | Instruction | Operation | Flags |
| :-------- | :------------ | :-------------------------------- | :----- |
| 8, 00rr | `LD r` | A = r | Z |
| 8, 01rr | `ST r` | r = A | |
| 8, 10rr | `INC r` | r = r + 1 | Z |
| 8, 11rr | `DEC r` | r = r - 1 | Z |
| F8, FA | `INCP R0`, `INCP R2` | R1:R0 or R3:R2 plus 1, as 8 bits | Z |
| FC, FE | `DECP R0`, `DECP R2` | R1:R0 or R3:R2 minus 1, as 8 bits | Z |

After `INCP` and `DECP`, Z is 1 when all eight bits are zero.

**Memory and ports**

The data memory holds 256 nibbles (4-bit values).

| Code | Instruction | Operation | Flags |
| :-------- | :------------ | :-------------------------------- | :----- |
| EF | `LDM` | A = memory[R1:R0] | Z |
| 9F | `STM` | memory[R1:R0] = A | |
| 9E | `STN` | memory[R3:R2] = A | |
| Ep | `IN p` | A = input port p, 0 to 13 | Z |
| 94 + p | `OUT p` | Output port p = A, 0 to 7 | |

**Stack**

| Code | Instruction | Operation | Flags |
| :-------- | :------------ | :-------------------------------- | :----- |
| 9D | `PUSH` | SP = SP - 1, then memory[SP] = A | |
| EE | `IN 14` | A = memory[SP] | Z |
| 9C | `INSP` | SP = SP + 1 | |
| F9 | `LDSP` | SP = R1:R0 | |
| FB | `STSP` | R1:R0 = SP | |

The assembler accepts `POP` and writes it as `IN 14` followed by `INSP`. The stack shares the 256
nibbles of data memory and grows downward. SP is 0 after reset, so the first `PUSH` writes address
0xFF.

**Branches and jumps**

| Code | Instruction | Goes to the target when | Notes |
| :-------- | :------------ | :------------------------ | :-------------------------- |
| An | `BR n` | Always | Branches are one word |
| Bn | `BZ n` | Z = 1 | |
| Cn | `BNZ n` | Z = 0 | |
| Dn | `BC n` | C = 1 | |
| F0 | `JMP addr` | Always | Jumps are two words |
| F1 | `JZ addr` | Z = 1 | |
| F2 | `JNZ addr` | Z = 0 | |
| F3 | `JC addr` | C = 1 | |
| F4 | `JNC addr` | C = 0 | |
| F5 | `CALL addr` | Always | The host saves the return address |
| F6 | `RET` | Always | The host supplies the saved address |
| F7 | `JPX` | Always | The host supplies A:R1:R0 as the address |

A branch replaces only the lower four bits of the PC, so its target must be in the same group of 16
words, called a page. The assembler's `.page` directive moves to the start of the next page. A jump
is followed by a second word holding a 12-bit address, so it reaches the whole program.

**Multiply and divide**

| Code | Instruction | Operation | Flags |
| :-------- | :------------ | :-------------------------------- | :----- |
| FD | `MULS` | One step of a multiply by R2 | C |
| FF | `DIVS` | One step of a divide by R2 | |

Each operation takes four steps and uses R3 as well as A:

- **Multiply:** set R3 to 0, then run `MULS` four times. R3:A is then the 8-bit product A x R2. If
  R3 starts with another value, that value is added to the product.
- **Divide:** set R3 to 0, then run `DIVS` four times. A is then the quotient A / R2, and R3 is the
  remainder. Dividing by 0 gives a quotient of 15.

The programs `test/mul.asm` and `test/div.asm` extend both to 8-bit numbers.

#### The host interface

The host drives `clk` and `ui_in`, and reads `uo_out`. Each word takes four clocks, and the outputs
show a different part of the CPU's state at each point:

| Point | When | `uo_out[7:4]` | `uo_out[3:0]` |
| :------ | :------------------------------------ | :----------------- | :------------- |
| 1 | Before the 1st rising edge, `clk` low | PC[7:4] | PC[3:0] |
| 2 | After the 1st rising edge, `clk` high | R3 | R2 |
| 3 | After the 3rd rising edge, `clk` high | Bit 5 = Z, bit 4 = C | Not used |
| 4 | After the 3rd falling edge, `clk` low | A | Next PC[11:8] |
| 5 | After the 4th rising edge, `clk` high | R1, or SP[7:4] | R0, or SP[3:0] |

After the fourth falling edge, the outputs show the next PC[7:0], which is point 1 of the next word.
Points 3 to 5 show the values after the instruction. Point 2 shows R3 and R2 as they were before it.
Point 5 shows SP only after `PUSH`, `INSP` and `LDSP`. At all other times the outputs are changing
and should be ignored.

**NOTE:** If an instruction changes R2 or R3, point 2 already shows part of the new value. This does
not affect `STN`, the only instruction that needs point 2, because it changes neither register.

**NOTE:** Change `ui_in` only while `clk` is low, and hold the instruction until point 5 has been
read. The CPU uses it to choose between R1:R0 and SP.

To run a program, the host resets the CPU with `clk` low and then repeats these steps:

1. Read PC[7:0]. Together with PC[11:8] from the previous word (0 after reset), it is the address of
   the next word.
2. Put that word on `ui_in`. For a load or an `IN`, replace the lower four bits with the data:
   memory[R1:R0] for `LDM`, memory[SP] for `IN 14`, or the input port.
3. Give four clocks, and read the outputs at points 2 to 5 of the table.
4. Finish any work the instruction needs. Save A for `OUT`, `STM`, `STN` or `PUSH`. For `CALL`, save
   the address after the two-word jump.
5. After a jump (codes F0 to F7), the next word is an address. Send it three bits per clock on
   `ui_in[2:0]`, lowest bits first, with the other inputs at 0. Put the last three bits on the inputs
   before reading point 4. Send the address even if the jump is not taken.

This is the start of the example program, as seen on the pins:

| Instruction | `ui_in` | Point 1 | Point 2 | Point 3 | Point 4 | Point 5 |
| :---------- | :------ | :----- | :----- | :------- | :----- | :----- |
| `LDI 5` | 05 | 00 | 00 | Z=0 C=0 | 50 | 00 |
| `ST R1` | 85 | 01 | 00 | Z=0 C=0 | 50 | 50 |
| `LDI 0` | 00 | 02 | 00 | Z=1 C=0 | 00 | 50 |
| `ADD R1` | 61 | 03 | 00 | Z=0 C=0 | 50 | 50 |

In the second row, for example, point 4 shows A = 5, and point 5 shows that R1 is now 5.

#### Differences from earlier versions

MicroCPU was also built for two earlier shuttles. Programs run on all three chips if they avoid the
instructions below and set the registers they use before reading them.

| Feature | This chip | ttgf26e (gf180mcu) | ttsky26e (sky130) |
| :----------------------- | :------------- | :------------------- | :------------------- |
| `INCP`, `DECP` | Yes | Yes | No |
| Stack, `MULS`, `DIVS` | Yes | No | No |
| Output ports | 0 to 7 | 0 to 9 | 0 to 9 |
| Cleared by reset | Everything | PC only | PC only |

The assembler builds for the other chips with `--gf` or `--sky`.

#### Pins

| Pin | Direction | Function | Notes |
| :------------ | :------------ | :------------------------ | :-------------------------------- |
| `ui[7:4]` | Input | Instruction code | |
| `ui[3:0]` | Input | Operand or data | Jump addresses use `ui[2:0]` |
| `uo[7:0]` | Output | CPU state | See the host interface table |
| `uio[7:6]` | Input | Design select | Belong to the shared tile; 01 selects MicroCPU |

### How to test

Run these commands from the
[MicroCPU repository](https://github.com/kdp1965/ttihp27a-um-pettit-microcpu-7t).

**In simulation.** Save the example program as `sum.asm`, then assemble and run it on a software
model of the CPU:

```
python3 tools/microcpu.py sum.asm -r 20
```

The last result line shows `f` (15) as the first output port.

**On the chip.** MicroCPU is one of three designs on the
7T projects tile. The file
`host/microcpu_host.py` is a host for the demo board, written in MicroPython.

1. Convert the program to the host's file format, two bytes per word. Run this in Python on your
   computer:

   ```
   import sys
   sys.path.insert(0, "tools")
   from microcpu import assemble
   words = assemble(open("sum.asm").read())
   data = b"".join(w.to_bytes(2, "little") for w in words)
   open("sum.rom", "wb").write(data)
   ```

2. Copy `sum.rom` and `host/microcpu_host.py` to the demo board.
3. Enable the project `tt_um_pettit_7t_projects` and stop its clock. Drive `uio[7]` low and `uio[6]`
   high to select MicroCPU.
4. Run the program on the board, where `tt` is the demo board object:

   ```
   import microcpu_host
   cpu = microcpu_host.Cpu(tt, ihp=True)
   cpu.run("/sum.rom")
   print(cpu.out[0])
   ```

   The result is 15.

The clock can run at any speed up to 20 MHz, or stop at any time. More example programs are in
`test/`.

### External hardware

None beyond the demo board, whose microcontroller is the host. Any other host that follows the
interface above also works.

## Micro Maze

Repository: [ttihp27a-um-pettit-micro-maze-7t](https://github.com/kdp1965/ttihp27a-um-pettit-micro-maze-7t)

### How it works

Micro Maze fills a VGA display with an endless maze that scrolls to the left. The maze is the one
drawn by a famous one-line BASIC program for the Commodore 64, which prints one of two diagonal
lines at random, forever:

    10 PRINT CHR$(205.5+RND(1)); : GOTO 10

![The display](maze_maze.png)

The tile has no room to store a picture, so it does not store one. Two counters follow the display's
beam. From the beam's position the chip works out which maze cell it is in, which diagonal that cell
has, and whether the current pixel is on the line. It does this again for every pixel of every
frame.

The design has 55 flip-flops: 30 in three counters, 16 in a shift register that keeps the maze from
repeating, one flag and eight output registers.

#### Pins

| Input | Function | Notes |
| :-------------- | :------------------------ | :------------------------------------------------ |
| `ui[1:0]` | Maze color | 0 light blue, 1 white, 2 yellow, 3 green |
| `ui[3:2]` | Background color | 0 blue, 1 black, 2 dark green, 3 dark red |
| `ui[4]` | Hold | High stops the scrolling |
| `ui[5]` | Big cells | High makes the cells 32 x 32 pixels instead of 16 x 16 |
| `ui[7:6]` | Maze select | Chooses one of four mazes |
| `uio[7:6]` | Design select | Belong to the shared tile; 00 selects Micro Maze |

The inputs can change at any time and take effect at the next pixel.

| Output | Signal | Notes |
| :------ | :----- | :------------------------------ |
| `uo[0]` | R1 | Red, upper bit |
| `uo[1]` | G1 | Green, upper bit |
| `uo[2]` | B1 | Blue, upper bit |
| `uo[3]` | VSYNC | Active low |
| `uo[4]` | R0 | Red, lower bit |
| `uo[5]` | G0 | Green, lower bit |
| `uo[6]` | B0 | Blue, lower bit |
| `uo[7]` | HSYNC | Active low |

The outputs match the [Tiny VGA Pmod](https://github.com/mole99/tiny-vga).

#### Drawing a cell

Each cell is 8 x 8 squares, and a square is 2 x 2 pixels. Within a cell, `u` is the column of the
square and `v` is its row, both from 0 to 7. The pixel belongs to the maze when:

    diagonal 1, drawn as /     (7 - u - v) modulo 8 is 0 or 1
    diagonal 0, drawn as \     (u - v) modulo 8 is 0 or 1

The lines are therefore two squares thick. With big cells selected, a square is 4 x 4 pixels and the
display shows every second column and row of the maze.

![Big cells, yellow on dark green](maze_maze-big.png)

#### Choosing the diagonal

A cell must show the same diagonal in every frame, yet the maze must look random. The chip gets both
from a hash: a fixed function that scrambles the cell's position into one bit.

The position is an 11-bit word, `{row[4:0], col[5:0]}`. In the equations below, `^` is exclusive-or,
and `rol(w, k)` rotates an 11-bit word left by `k` bits:

    x = position ^ maze ^ block
    y = x ^ (rol(x, 7) | rol(x, 8)) ^ rol(x, 2)
    z = y ^ (rol(y, 1) & rol(y, 7))
    diagonal = z[5] ^ (z[3] & z[9]) ^ (z[7] & z[8])
             ^ (z[2] & (z[6] | z[10]))

The word `maze` comes from the two maze select inputs, and is 0x000, 0x021, 0x402 or 0x423. The word
`block` is the lower 11 bits of the shift register described below, 0x4E1 after reset. Changing
either one gives a different maze.

The first three cells of the top row after reset, with maze 0 selected, work out as follows:

| Column | `x` | `y` | `z` | Diagonal | Notes |
| :--------- | :-------- | :-------- | :-------- | :---------- | :----------------------------- |
| 0 | 0x4E1 | 0x6B9 | 0x2DA | 1, `/` | The position is 0, so `x` is `block` |
| 1 | 0x4E0 | 0x7BC | 0x1C5 | 0, `\` | |
| 2 | 0x4E3 | 0x4B3 | 0x5F0 | 0, `\` | |

#### Scrolling

The picture is 800 pixels wide, of which the display shows 640. A line of VGA is also 800 clocks
long, including the part outside the visible area. The chip uses this to scroll without an adder.

The counter `px` gives the horizontal position in the picture. It counts from 0 to 799 and wraps, in
step with the counter `hc` that times the line. Once a frame, on the last line, `px` skips 799 and
wraps one clock early. It is then one pixel ahead for the whole next frame, so the picture has moved
one pixel to the left. The first two frames after reset show how:

| Line | `px` at `hc` = 798 | `px` at `hc` = 799 | `px` at the next `hc` = 0 | Notes |
| :---------------------- | :------- | :------- | :------- | :------------------------------ |
| Frame 0, lines 0 to 523 | 798 | 799 | 0 | |
| Frame 0, line 524 | 798 | 0 | 1 | The last line wraps one clock early |
| Frame 1, line 0 | 799 | 0 | 1 | The display now starts at pixel 1 |

This moves the maze 60 pixels a second. The hold input prevents the early wrap, so the picture stops
where it is.

#### Keeping the maze from repeating

With only the position in the hash, the same 800 pixels would come around every 13 seconds. The
chip avoids this by treating the maze as a long strip of blocks, each 800 pixels wide, and giving
each block its own number in the hash.

The number comes from a 16-bit linear feedback shift register (LFSR), which starts at 0xACE1. It
shifts left, and the bit shifted in is the exclusive-or of bits 15, 13, 12 and 10. The second block
is therefore 0x59C3.

Two blocks are usually on the display at once. Pixels before `px` wraps belong to the current block,
and pixels after it belong to the next one. A flag records the wrap, and the hash then uses the
LFSR's next value. New cells therefore enter from the right with no visible seam.

After 799 frames the old block has left the display and the LFSR steps. It goes through 65,535
values, so the maze repeats after about ten days.

#### Display timing

| Counter | Visible | Front porch | Sync | Back porch | Total | Notes |
| :---------------- | :----------- | :--------- | :------- | :--------- | :----------- | :-------------------------------- |
| Horizontal | 640 | 16 | 96 | 48 | 800 clocks | HSYNC is low for pixels 656 to 751 |
| Vertical | 480 | 10 | 2 | 33 | 525 lines | VSYNC is low for lines 490 and 491 |

All eight outputs pass through a register, so they appear one clock after the counters change. The
color outputs are 0 outside the visible area.

#### Colors

Each color has two bits for red, green and blue.

| Code | Maze color | R, G, B | Background color | R, G, B | Notes |
| :------- | :------------- | :------------- | :---------------- | :------------- | :------------------- |
| 0 | Light blue | 01, 01, 11 | Blue | 00, 00, 10 | All inputs low |
| 1 | White | 11, 11, 11 | Black | 00, 00, 00 | |
| 2 | Yellow | 11, 11, 00 | Dark green | 00, 01, 00 | |
| 3 | Green | 00, 11, 00 | Dark red | 01, 00, 00 | |

### How to test

**In a browser.** Open the design in the
[VGA Playground](https://vga-playground.com/?repo=https://github.com/kdp1965/ttihp27a-um-pettit-micro-maze-7t).

**On the chip.** Micro Maze is one of three designs on the
7T projects tile.

1. Plug a Tiny VGA Pmod into the demo board's output port and connect a VGA monitor.
2. Run these commands on the demo board, where `tt` is the demo board object:

   ```
   from ttboard.mode import RPMode
   tt.shuttle.tt_um_pettit_7t_projects.enable()
   tt.mode = RPMode.ASIC_RP_CONTROL
   tt.reset_project(True)
   tt.uio_oe_pico.value = 0xC0
   tt.uio_in.value = 0x00
   tt.ui_in.value = 0x00
   tt.clock_project_PWM(25_175_000)
   tt.reset_project(False)
   ```

   Writing 0xC0 to `uio_oe_pico` makes the board drive `uio[7:6]`, and the 0x00 after it selects
   Micro Maze. A light blue maze on a blue background scrolls to the left.

3. Change the inputs to try the other settings. For example, `tt.ui_in.value = 0x2A` shows big
   yellow cells on dark green.

**NOTE:** The reset is synchronous. The clock must run for at least one cycle while the reset is
low. The picture after a reset is always the same.

**NOTE:** The clock does not have to be exact. At 25 MHz the display runs at 59.5 Hz instead of
59.9 Hz, which most monitors accept.

### External hardware

- A [Tiny VGA Pmod](https://github.com/mole99/tiny-vga) on the output port
- A VGA monitor
