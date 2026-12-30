# The uADPCM player: a candidate design for the 1x2 micro tile

`tt_um_pettit_adpcm_player` plays uADPCM tracks from the flash of the Tiny Tapeout QSPI
Pmod (`uio[5:0]`: CS, SD0, SD1, SCK, SD2, SD3) on the audio Pmod's pin (`uo[7]`), with the
Micro ADPCM tile's decoder (`src/uadpcm_dec.v`: the bit-serial codec of
ttihp27a-um-pettit-adpcm-7t as a module, with a restart, a volume and a mute). It is the
first of the candidate designs for the tall slot of the 7T projects tile; `make -C
tall/harden harden DESIGN=../../player TAG=` hardens it on the tile, `make -C harden
assemble TALL=tt_um_pettit_adpcm_player` puts it in the container.

## How it plays

The flash is read with Fast Read Quad Output (0x6B): a command and a 24-bit address on SD0,
eight dummy clocks, then a nibble on SD3..SD0 every clock, for as long as CS stays low.
A track is one such read: SCK runs at the sample rate and every clock brings one 4-bit code
straight to the decoder, so the design has no buffer, no byte to unpack and no address to
count. The command phases run at clk/4 (12.5 MHz at 50 MHz); the nibble is taken at the
end of SCK's high half. The streamer is one 16-bit down-counter for all its timing (the
start-up delay, the command bits, the SCK halves, the CS gaps), a 6-bit bit/nibble/step
counter, a 24-bit address register that shifts the command out and shifts the next
transaction's address in, and a 16-bit half-period register: 95 flops besides the
decoder's 56.

The image (`tools/flash_image.py`):

| offset | content |
|---|---|
| 0x000 | `PLAY` |
| 0x004 | tracks - 1 (0..15) |
| 0x010 + 16 n | the entry of track n: its start (3 bytes, big-endian), half its clocks per sample less one (2 bytes, big-endian), 0 (3 bytes), then for the reader its code count and its rate in Hz (two little-endian u32) |
| 0x200.. | the tracks, each from a 256-byte boundary: two codes a byte, the first in the high nibble, the byte 0x88 after the last, 0xFF to the boundary |

The track ends at the byte 0x88 (two codes 8, "- step/8" twice): the tool's encoder, the
reference codec's search with one rule, never writes that byte inside a track (when the
second code of a byte would be 8 after an 8 it takes the next best code; the codec is
adaptive and encoder and decoder stay in step, so the cost is one slightly worse sample now
and then). The decoder restarts (predictor 0x8000, step 16) at every track's start.

After reset, and 65536 clocks for the flash to be ready, the design reads the header (the
first 10 nibbles: the magic and the track count; a wrong magic sets `uo[4]` and stops it),
then track 0's entry, then streams track 0; at its end the next track's entry and track,
after the last track 0 again. Between transactions CS is high for 20 clocks, during which
the next entry's address (0x10 + 16 n) is shifted into the address register, a constant
nibble a step.

| pin | function |
|---|---|
| `ui[0]` | play / pause: a rising edge toggles; paused, the stream waits (CS low, SCK still) and the output is mid-scale |
| `ui[1]`, `ui[2]` | next, previous track (rising edges; they also resume); previous from track 0 is the last |
| `ui[3]` | repeat the track |
| `ui[5:4]` | volume: 0 full, 1 -6 dB, 2 -12 dB, 3 -18 dB |
| `uo[7]`, `uo[6]` | the PWM (32 clocks a period, 1.56 MHz at 50 MHz, a sigma-delta below its 5 bits) and its complement; both low while in reset, whatever the clock does then |
| `uo[5]` | playing |
| `uo[4]` | bad image |
| `uo[3:0]` | the track |
| `uio[0]` CS, `uio[3]` SCK | outputs (inputs while in reset, like every uio pin: the host programs the flash then) |
| `uio[1]` SD0 | output during the command and address, an input after |
| `uio[2]`, `uio[4]`, `uio[5]` | SD1, SD2, SD3: inputs |

The sample rate is any the half period allows: 50 MHz / rate between 96 and 131070
clocks, even (3 Hz steps at 8 kHz, 40 Hz steps at 44.1 kHz; 8 kHz is 6250 clocks). The
decoder takes 80 clocks a sample, so rates up to about 500 kHz work.

## The tools

`tools/flash_image.py [--clock HZ] [--hex OUT.hex] OUT.bin TRACK...` builds the image from
16-bit PCM `.wav` files (encoded at their own rate) or `.ua` streams (test/uadpcm.py's,
decoded and encoded again under the marker rule); `--hex` writes a `$readmemh` copy.
`uadpcm.py` itself is the Micro ADPCM tile's reference codec, at `../test/uadpcm.py`.

## The bench

`test/`: cocotb on Icarus, the design with a flash model on its QSPI pins
(`flash_model.v`: 0x6B only, a nibble a falling SCK edge, a log of the transactions) and an
image of three short tracks at 160 clocks a sample. `make` runs the RTL, `make -C
../../tall/harden gl RUN=runs/<tag> DESIGN=../../player` the hardened netlist with the 7T
library's models. The checks (`player_bench.py`, shared with the assembled tile's bench):
the transactions' order and addresses, the codes on the pins against the image, the PWM's
level in every sample window against the reference decoder's samples (and at RTL the
predictor itself, sample by sample), the track sequence and wrap, next, previous, repeat,
pause and resume, the volume, a bad magic.

## On the FPGA breakout

The design runs on the Tiny Tapeout demo board's iCE40UP5K breakout with the QSPI Pmod on
the uio connector and the audio Pmod on uo (PWM on uo[7]).  The breakout makes 42.9 MHz at
best, so it runs at 32 MHz with an image built for that clock:

```
make -C fpga                                   # build/tt_um_pettit_adpcm_player.bin (OSS CAD Suite)
make -C fpga upload PORT=/dev/cu.usbmodemXXXX  # to the board's /bitstreams (mpremote)
python3 tools/flash_image.py --clock 32e6 songs/spacelove_32.bin .../SpaceLove.ua
python3 tools/board_flash.py songs/spacelove_32.bin [PORT]     # into the Pmod's flash, through the board
python3 tools/board_play.py [PORT] --clock 32e6 [--seconds N] [--press play|next|prev] [--repeat] [--vol 0-3]
```

`board_flash.py` loads the player's bitstream, holds it in reset (its uio are inputs then)
and stops its clock: the SDK clocks a freshly enabled design at 100 Hz, and the first
version of the design toggled its PWM flop every clock while in reset (a mid-scale level at
32 MHz, a 50 Hz buzz on the speaker at 100 Hz: both PWM pins are low in reset now). It
drives the Pmod as plain SPI from two PIO state machines on the RP2 (sets the QE bit if
needed, erases ahead, programs pages, reads every block back; 3.4 MB in 50 s) and lets the
pins go; `board_play.py` releases the reset at the given clock and reports `uo_out` (track,
playing, bad image) once a second, pressing buttons on request.

SpaceLove (217 s at 31,250 Hz) plays through; a Saleae capture of uo[7] at 125 MS/s, its
duty averaged over each 1024-clock sample window, against the song decoded from the image:
correlation 0.99986, RMS error 138 of 65,536 (0.21 %, the sigma-delta's own noise), the
measured clock 32.003 MHz (`docs/player_fpga_pwm.png`; `tools/pwm_check.py` does the
comparison). The volumes measure 1.000, 0.500, 0.250 and 0.125 of the song, the next
button moves to the next track within a second, and a track's end goes on to the next
(SpaceLove to Playme at 215 s); at 16 and 8 MHz the design plays the image at half and a
quarter speed, as it should.

![The PWM on the breakout against the decoded song](../docs/player_fpga_pwm.png)
