#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
"""flash_image.py - the flash image of tt_um_pettit_adpcm_player: a header, a track table
and the tracks' uADPCM codes.

    flash_image.py [--clock HZ] [--hex OUT.hex] OUT.bin TRACK...

TRACK is a 16-bit PCM .wav, encoded here at its own rate, or a .ua stream (test/uadpcm.py),
decoded and encoded again so that the end marker cannot occur inside it.  --clock is the
chip's clock (50 MHz by default): a track's clocks per sample is the clock over its rate,
rounded to an even number.  OUT.bin is what goes into the flash at 0; --hex writes it as
one byte a line for a Verilog $readmemh.

The image:

    0x000  "PLAY"   0x004  tracks - 1 (0..15)   0x005..0x00F  0
    0x010 + 16 n    the entry of track n: start (3 bytes, big-endian), half the clocks per
                    sample less one (2 bytes, big-endian), 0 (3 bytes); then for the
                    reader: codes (u32 little-endian), rate in Hz (u32 little-endian)
    0x200..         the tracks, each starting on a 256-byte boundary: two codes a byte,
                    the first in the HIGH nibble (the order a quad read gives them), the
                    byte 0x88 after the last, 0xFF to the boundary

The chip reads the first 10 nibbles of the header and of the entry of the track it is about
to play, then streams the track until the 0x88.  The encoder (uadpcm.py's, with one rule)
never produces 0x88 on a byte boundary: when the second code of a byte would be 8 after an
8 it takes the next best code.
"""
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(HERE)), "test"))
import uadpcm  # noqa: E402

MAGIC = b"PLAY"
TABLE = 0x10
DATA = 0x200
ENTRY = 16
MAX_TRACKS = 16
MARKER = 0x88
MIN_PERIOD = 96     # the decoder's 80 clocks a sample, and a few more


def encode(samples):
    """uadpcm.encode's search (the nearest reachable value), never a 0x88 byte."""
    pred, step = uadpcm.PRED0, uadpcm.STEP0
    codes = []
    for i, s in enumerate(samples):
        best = None
        for m in range(8):
            ns = uadpcm.next_step(step, m)
            if ns > uadpcm.MASK:
                continue
            d = uadpcm.delta_of(step, m)
            for sign in (0, 8):
                c = sign | m
                if c == 8 and (i & 1) and codes[-1] == 8:
                    continue
                p = pred - d if sign else pred + d
                if 0 <= p <= uadpcm.MASK:
                    e = abs(p - s)
                    if best is None or e < best[0]:
                        best = (e, c, p, ns)
        _, c, pred, step = best
        codes.append(c)
    return codes


def pack_track(codes):
    """The track's bytes: the codes two a byte (an odd count gets a code 0), then 0x88."""
    codes = list(codes)
    if len(codes) & 1:
        codes.append(0)
    body = bytes((codes[i] << 4) | codes[i + 1] for i in range(0, len(codes), 2))
    assert MARKER not in body, "the end marker inside a track"
    return body + bytes([MARKER])


def build(tracks, clock=50_000_000):
    """tracks: [(codes, rate)] -> the image bytes."""
    if not 1 <= len(tracks) <= MAX_TRACKS:
        raise ValueError("1 to %d tracks" % MAX_TRACKS)
    img = bytearray(MAGIC + bytes([len(tracks) - 1]) + bytes(DATA - 5))
    pos = DATA
    for n, (codes, rate) in enumerate(tracks):
        period = 2 * int(round(clock / rate / 2))
        hp1 = period // 2 - 1
        if not MIN_PERIOD <= period <= 0x1FFFE:
            raise ValueError("track %d: %d clocks a sample (rate %d at %d Hz) is outside %d..131070" % (n, period, rate, clock, MIN_PERIOD))
        body = pack_track(codes)
        e = TABLE + ENTRY * n
        img[e:e + 3] = pos.to_bytes(3, "big")
        struct.pack_into(">H", img, e + 3, hp1)
        struct.pack_into("<II", img, e + 8, len(codes), rate)
        img += body
        img += bytes([0xFF]) * ((-len(img)) % 256)
        pos = len(img)
    return bytes(img)


def track_of(path):
    """(codes, rate) of a .wav or a .ua"""
    if path.endswith(".ua"):
        rate, codes = uadpcm.read_ua(path)
        return encode(uadpcm.decode(codes)), rate
    rate, pcm = uadpcm.read_audio(path)
    return encode([max(0, min(uadpcm.MASK, s + 32768)) for s in pcm]), rate


def write_hex(path, img):
    with open(path, "w") as f:
        f.write("".join("%02x\n" % b for b in img))


def main():
    args = sys.argv[1:]
    clock = 50_000_000
    hexout = None
    if "--clock" in args:
        i = args.index("--clock")
        clock = int(float(args[i + 1]))
        del args[i:i + 2]
    if "--hex" in args:
        i = args.index("--hex")
        hexout = args[i + 1]
        del args[i:i + 2]
    if len(args) < 2:
        sys.exit(__doc__)
    out, paths = args[0], args[1:]
    tracks = [track_of(p) for p in paths]
    img = build(tracks, clock)
    open(out, "wb").write(img)
    if hexout:
        write_hex(hexout, img)
    for n, (codes, rate) in enumerate(tracks):
        print("track %2d: %7d codes at %5d Hz (%6.1f s), %d clocks a sample" % (n, len(codes), rate, len(codes) / rate, 2 * int(round(clock / rate / 2))))
    print("%s: %d bytes%s" % (out, len(img), ", %s" % hexout if hexout else ""))


if __name__ == "__main__":
    main()
