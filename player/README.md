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
| `ui[6:5]` | volume: 0 full, 1 -6 dB, 2 -12 dB, 3 -18 dB |
| `ui[7]` | host mode (below): `ui[3:0]` the code, `ui[4]` its strobe; the buttons are off, every uio pin an input |
| `uo[7]`, `uo[6]` | the PWM (32 clocks a period, 1.56 MHz at 50 MHz, a sigma-delta below its 5 bits) and its complement; both low while in reset, whatever the clock does then |
| `uo[5]` | playing |
| `uo[4]` | bad image |
| `uo[3:0]` | the track |
| `uio[0]` CS, `uio[3]` SCK | outputs (inputs while in reset and in the host mode, like every uio pin: the host programs the flash then) |
| `uio[1]` SD0 | output during the command and address, an input after |
| `uio[2]`, `uio[4]`, `uio[5]` | SD1, SD2, SD3: inputs |

The sample rate is any the half period allows: 50 MHz / rate between 96 and 131070
clocks, even (3 Hz steps at 8 kHz, 40 Hz steps at 44.1 kHz; 8 kHz is 6250 clocks). The
decoder takes 80 clocks a sample, so rates up to about 500 kHz work.

## The host mode

With `ui[7]` high the player is the Micro ADPCM: the codes come from a host on `ui[3:0]`
(`ui[3]` the sign, `ui[2:0]` the magnitude) and a rising edge on `ui[4]` takes each one,
under the Micro ADPCM's rules (the host holds the code until the next one, since the decoder
reads the pins during its five passes; the strobe is synchronized by three flops and must be
low for 100 ns or more between codes; any rate up to about 250 kHz). The flash is left
alone and every uio pin is an input, so the host can program a new image into the flash
while the design plays what it is fed. The rising edge of `ui[7]` restarts the codec from its
reset values, so the host can switch without a reset; `ui[2:0]` are code bits then, so
play/pause, next and previous are off, and the volume stays on `ui[6:5]`. When `ui[7]` drops
the player starts over as after a reset: the image's header, then track 0 (the image may be
a new one, and a transaction cut short by the switch is not resumable). It cost 360 um2 of
cells with the default synthesis strategy (8054 to 8415 um2: a fourth synchronizer, the
muxes in front of the codec, the mode flops and the start-over), which tipped the tile's
Metal2 budget; Ken's ABC area script (`src/abc_area.abc`, now the recipe) brought the whole
design back to 8066 um2 synthesized and 74.5% of the tile after layout, lighter than before
the host mode.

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
python3 tools/board_feed.py SONG.ua [PORT] [--vol 0-3] [--flash IMAGE.bin]   # the host mode: the codes in on ui[4:0] from a PIO state machine; with --flash, the image programmed meanwhile
```

`board_flash.py` loads the player's bitstream, holds it in reset (its uio are inputs then)
and stops its clock: the SDK clocks a freshly enabled design at 100 Hz, and the first
version of the design toggled its PWM flop every clock while in reset (a mid-scale level at
32 MHz, a 50 Hz buzz on the speaker at 100 Hz: both PWM pins are low in reset now). It
drives the Pmod as plain SPI from two PIO state machines on the RP2 (sets the QE bit if
needed, erases ahead, programs pages, reads every block back; 3.4 MB in 50 s) and lets the
pins go; `board_play.py` releases the reset at the given clock and reports `uo_out` (track,
playing, bad image) once a second, pressing buttons on request; `board_feed.py` holds `ui[7]`
high and streams a `.ua` file's codes in on `ui[3:0]` with the strobe on `ui[4]` from a PIO
state machine fed by two chained DMA channels (the Micro ADPCM's `stream_ua.py`, the file
in 16 KiB blocks over the board's USB serial port); with `--flash` it programs an image into
the flash meanwhile, a 4 KiB sector between the audio refills, through the uio pins the
design leaves as inputs in the host mode, and drops `ui[7]` at the end: the player starts
over on the new image.

SpaceLove (217 s at 31,250 Hz) plays through; a Saleae capture of uo[7] at 125 MS/s, its
duty averaged over each 1024-clock sample window, against the song decoded from the image:
correlation 0.99986, RMS error 138 of 65,536 (0.21 %, the sigma-delta's own noise), the
measured clock 32.003 MHz (`docs/player_fpga_pwm.png`; `tools/pwm_check.py` does the
comparison). The volumes measure 1.000, 0.500, 0.250 and 0.125 of the song, the next
button moves to the next track within a second, and a track's end goes on to the next
(SpaceLove to Playme at 215 s); at 16 and 8 MHz the design plays the image at half and a
quarter speed, as it should. The host mode, a 30 s clip of the song fed by `board_feed.py`
(the PIO state machine at the file's 31,250 Hz): correlation 0.9988, gain 0.999 against the
clip's own decode. Fed a 130 s clip while `--flash` programmed a 3.5 MB image into the flash
(88 s, every sector read back): the audio captured during the programming matched the clip
at 0.9999 and gain 1.0005, and when `ui[7]` dropped at the end the player started over on
the new image, its track 0 playing from the header (captured 14 s in: 0.994, gain 1.000).

![The PWM on the breakout against the decoded song](../docs/player_fpga_pwm.png)
