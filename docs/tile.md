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
