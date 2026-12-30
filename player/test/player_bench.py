# SPDX-License-Identifier: Apache-2.0
"""player_bench.py - the player's checks, for its own bench (test.py, RTL and gate level)
and for the assembled tile's (../../test/test.py, gate level): a flash model on the QSPI
pins (flash_model.v, `flash` in the testbench, enabled there by `flash_en`) holds an image
built by tools/flash_image.py from three short tracks at a "sample rate" of 160 clocks
(312.5 kHz, to keep the simulation short).  The testbench has `uio_drive` for the uio
inputs the flash does not drive.

  check_play       the header, track 0's entry and track 0 read in that order and from the
                   right addresses; the codes on the pins are the image's; the PWM follows
                   the decoded samples (and at RTL the decoder's predictor is exact)
  check_sequence   track 0, 1, 2, then 0 again; the track number on uo[3:0]
  check_buttons    next, previous (wrapping), repeat
  check_pause      play/pause: the stream and the output stop and resume
  check_volume     -12 dB
  check_bad_magic  an image without "PLAY": uo[4], and nothing more is read
"""
import math
import os
import random
import sys

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles, FallingEdge, Timer

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(HERE)), "test"))   # uadpcm.py
sys.path.insert(0, os.path.join(os.path.dirname(HERE), "tools"))
import uadpcm  # noqa: E402
import flash_image  # noqa: E402

CLK = 20          # ns
PERIOD = 160      # clocks a sample in the bench's tracks
RATE = 50_000_000 // PERIOD
DATA0, DATA1, DATA2 = 0x200, 0x300, 0x400     # the tracks: 32, 24, 20 bytes, 256-byte aligned


def sine(n, cycle, amp=0.8, phase=0.0):
    return [int(round(0x8000 + amp * 0x7FFF * math.sin(2 * math.pi * (i / cycle + phase)))) for i in range(n)]


def the_tracks():
    """[(codes, rate)]: a slow sine, a ramp, a faster sine"""
    t0 = flash_image.encode(sine(64, 64))
    t1 = flash_image.encode([0x2000 + i * 0xC000 // 47 for i in range(48)])
    t2 = flash_image.encode(sine(40, 20, amp=0.5))
    return [(t0, RATE), (t1, RATE), (t2, RATE)]


TRACKS = the_tracks()
IMAGE = flash_image.build(TRACKS)


def load_flash(dut, img):
    for i, b in enumerate(img):
        dut.flash.mem[i].value = b
    dut.flash.ncmd.value = 0
    dut.flash.last_cmd.value = 0
    dut.flash.last_addr.value = 0


async def init_flops(dut):
    """Gate level: every flop's Q set to a pseudo-random value (GL_INIT_SEED, default 1; 0 = all
    zeros) in place of the X the netlist powers up with.  A synchronous reset that ABC folds
    into a flop's own cone (D = q & !q under reset) never clears X in four-state simulation,
    although every real power-up value does: the TTLC-lite's cnt[3] stayed X forever
    (HARDEN.md), and this bench passed only by the luck of its logic's shape.  A real flop
    powers up 0 or 1, so a random start is the honest model; two seeds show the reset works
    from different states.  At RTL the sub-blocks have no Q pin: nothing happens."""
    seed = int(os.environ.get("GL_INIT_SEED", "1"))
    rnd = random.Random(seed)
    n = 0
    for h in dut.user_project:
        try:
            q = h.Q
        except AttributeError:
            continue
        try:
            q.value = rnd.getrandbits(1) if seed else 0
            n += 1
        except Exception:
            pass
    if n:
        await Timer(1, unit="ns")       # the values settle through the logic before the first clock edge
        dut._log.info("gate level: %d flops initialized (seed %d)", n, seed)


async def reset(dut, img=IMAGE):
    load_flash(dut, img)
    dut.ui_in.value = 0                 # the inputs first, then the flops, then a moment to settle:
    dut.uio_drive.value = 0             # a clock edge in the same timestep as new values samples X
    dut.rst_n.value = 0
    await init_flops(dut)
    await Timer(1, unit="ns")
    cocotb.start_soon(Clock(dut.clk, CLK, unit="ns").start())
    await ClockCycles(dut.clk, 10)
    await FallingEdge(dut.clk)
    dut.rst_n.value = 1


async def until(dut, cond, clocks, what):
    for _ in range(clocks):
        await FallingEdge(dut.clk)
        if cond():
            return
    raise AssertionError("%s: not within %d clocks" % (what, clocks))


async def transaction(dut, n, what):
    """Waits for the flash to see its n-th command, lets its address come in, returns (cmd, addr)."""
    await until(dut, lambda: int(dut.flash.ncmd.value) >= n, 80000, "transaction %d (%s)" % (n, what))
    assert int(dut.flash.ncmd.value) == n, "%s: transaction %d came while %d was expected" % (what, int(dut.flash.ncmd.value), n)
    await ClockCycles(dut.clk, 40 * 4 + 8)     # the command phase: 40 bits at clk/4
    return int(dut.flash.last_cmd.value), int(dut.flash.last_addr.value)


def level(pred, vol=0):
    """The PWM's level for a predictor value, after the volume"""
    s = (pred - 0x8000) >> vol
    return (s + 0x8000) / 65536.0


async def play(dut, codes, vol=0, n_codes=None, offset=0):
    """From inside a track's read to its end (CS high): the codes seen on the pins (the
    track's, then the end marker's two nibbles, the first of which is decoded as a code),
    the PWM level of every sample window against the decoded samples, and at RTL the
    predictor itself.  n_codes: stop after that many codes instead (the track goes on).
    offset: the stream resumes at that code of the track (after a pause).  Returns the
    number of the TRACK's codes seen."""
    codes = list(codes) + [8]
    ref = uadpcm.decode(codes)
    codes.append(8)
    ref.append(ref[-1])
    expect = codes[offset:]
    got, windows = [], []
    loads = []
    high, sck_prev, cur = 0, 0, None
    rtl = hasattr(dut.user_project, "dec")
    while True:
        await FallingEdge(dut.clk)
        uio_out = int(dut.uio_out.value)
        if uio_out & 1:
            if sck_prev and cur is not None:            # the track's last code: CS rises as SCK falls
                got.append(cur)
                windows.append(high)
            break
        sck = (uio_out >> 3) & 1
        if sck and not sck_prev and int(dut.flash.drive.value):
            uio_in = int(dut.uio_in.value)              # the nibble, on the pins while SCK is high
            cur = ((uio_in >> 5) & 1) << 3 | ((uio_in >> 4) & 1) << 2 | ((uio_in >> 2) & 1) << 1 | ((uio_in >> 1) & 1)
        if sck_prev and not sck and cur is not None:    # taken by the design a clock before SCK fell
            got.append(cur)
            windows.append(high)
            high = 0
            if n_codes is not None and len(got) == n_codes:
                break
        sck_prev = sck
        high += int(dut.uo_out.value) >> 7
        # the predictor between samples: the registers in place (the low 4 bits of ramp 0)
        # and the decoder idle, after its reset pass
        if rtl and int(dut.user_project.dec.ramp.value) & 0xF == 0 and int(dut.user_project.dec.phase.value) == 0 \
                and int(dut.user_project.dec.init.value) == 0:
            loads.append(int(dut.user_project.dec.pred.value))
    n = len(got)
    assert got == expect[:n], "the codes on the pins differ from the image's (first difference at %d)" % next(i for i in range(n) if got[i] != expect[i])
    # window k (from code k-1's edge to code k's) shows sample k-2 and, late in it, sample k-1
    lv = [level(p, vol) for p in ref]
    for k in range(2, n):
        m = windows[k] / PERIOD
        a, b = lv[offset + k - 2], lv[offset + k - 1]
        assert min(a, b) - 0.06 <= m <= max(a, b) + 0.06, "window %d: PWM level %.3f, samples %.3f / %.3f" % (k, m, a, b)
    if rtl:
        seq = ([0x8000] + ref)[offset:offset + n + 1]     # before the first expected code, then after each
        j = 0
        for v in loads:
            if v == seq[j]:
                continue
            if j + 1 < len(seq) and v == seq[j + 1]:
                j += 1
                continue
            raise AssertionError("predictor %d loaded after sample %d of %s" % (v, j, seq[max(0, j - 2):j + 3]))
        assert j >= len(seq) - 3, "the predictor got to sample %d of %d" % (j, len(seq) - 1)
    return n - 2 if n_codes is None else n


async def press(dut, bit):
    dut.ui_in.value = int(dut.ui_in.value) | (1 << bit)
    await ClockCycles(dut.clk, 8)
    dut.ui_in.value = int(dut.ui_in.value) & ~(1 << bit)
    await ClockCycles(dut.clk, 8)


async def check_play(dut):
    await reset(dut)
    assert await transaction(dut, 1, "header") == (0x6B, 0)
    assert await transaction(dut, 2, "entry 0") == (0x6B, 0x10)
    assert await transaction(dut, 3, "track 0") == (0x6B, DATA0)
    await until(dut, lambda: int(dut.uo_out.value) & 0x20, 2000, "playing")
    assert int(dut.uo_out.value) & 0x1F == 0, "uo_out[4:0] while playing track 0: 0x%02x" % int(dut.uo_out.value)
    n = await play(dut, TRACKS[0][0])
    assert n == len(TRACKS[0][0]), "%d codes of %d" % (n, len(TRACKS[0][0]))
    dut._log.info("track 0: %d codes, the PWM followed the samples", n)


async def check_sequence(dut):
    await reset(dut)
    expect = [(0, "header"), (0x10, "entry 0"), (DATA0, "track 0"), (0x20, "entry 1"), (DATA1, "track 1"),
              (0x30, "entry 2"), (DATA2, "track 2"), (0x10, "entry 0 again"), (DATA0, "track 0 again")]
    for n, (addr, what) in enumerate(expect, 1):
        cmd, got = await transaction(dut, n, what)
        assert (cmd, got) == (0x6B, addr), "%s: command %02x at %06x" % (what, cmd, got)
        if what.startswith("track"):
            t = int(what.split()[1])
            await until(dut, lambda: int(dut.uo_out.value) & 0x20, 2000, "playing " + what)
            assert int(dut.uo_out.value) & 0xF == t, "uo_out[3:0] %d during %s" % (int(dut.uo_out.value) & 0xF, what)
    dut._log.info("tracks 0, 1, 2, 0: the entries and the data read in order")


async def check_buttons(dut):
    await reset(dut)
    await transaction(dut, 3, "track 0")
    await until(dut, lambda: int(dut.uo_out.value) & 0x20, 2000, "playing")
    await ClockCycles(dut.clk, 5 * PERIOD)
    await press(dut, 1)                                             # next: CS high for the 8-clock gap, then the entry
    assert await transaction(dut, 4, "entry 1") == (0x6B, 0x20)
    assert await transaction(dut, 5, "track 1") == (0x6B, DATA1)
    await until(dut, lambda: int(dut.uo_out.value) & 0x20, 2000, "playing 1")
    assert int(dut.uo_out.value) & 0xF == 1
    await press(dut, 2)                                             # previous
    assert await transaction(dut, 6, "entry 0") == (0x6B, 0x10)
    assert await transaction(dut, 7, "track 0") == (0x6B, DATA0)
    await until(dut, lambda: int(dut.uo_out.value) & 0x20, 2000, "playing 0")
    await press(dut, 2)                                             # previous from 0: the last
    assert await transaction(dut, 8, "entry 2") == (0x6B, 0x30)
    assert await transaction(dut, 9, "track 2") == (0x6B, DATA2)
    await until(dut, lambda: int(dut.uo_out.value) & 0x20, 2000, "playing 2")
    assert int(dut.uo_out.value) & 0xF == 2
    dut.ui_in.value = 0x08                                          # repeat
    n = await play(dut, TRACKS[2][0])
    assert n == len(TRACKS[2][0])
    assert await transaction(dut, 10, "entry 2 again") == (0x6B, 0x30)
    assert await transaction(dut, 11, "track 2 again") == (0x6B, DATA2)
    dut.ui_in.value = 0
    n = await play(dut, TRACKS[2][0])
    assert await transaction(dut, 12, "entry 0 after") == (0x6B, 0x10)
    dut._log.info("next, previous (wrapping to the last), repeat")


async def check_pause(dut):
    await reset(dut)
    await transaction(dut, 3, "track 0")
    await until(dut, lambda: int(dut.uo_out.value) & 0x20, 2000, "playing")
    n1 = await play(dut, TRACKS[0][0], n_codes=20)
    await press(dut, 0)                                             # pause
    await ClockCycles(dut.clk, 2 * PERIOD)
    assert int(dut.uo_out.value) & 0x20 == 0, "still playing"
    assert int(dut.uio_out.value) & 1 == 0, "CS went high on pause"
    edges, high, prev = 0, 0, int(dut.uio_out.value) >> 3 & 1
    for _ in range(1024):
        await FallingEdge(dut.clk)
        sck = int(dut.uio_out.value) >> 3 & 1
        edges += sck and not prev
        prev = sck
        high += int(dut.uo_out.value) >> 7
    assert edges == 0, "%d SCK edges while paused" % edges
    assert abs(high - 512) <= 1, "PWM high %d of 1024 while paused (mid-scale is 512)" % high
    await press(dut, 0)                                             # play
    await until(dut, lambda: int(dut.uo_out.value) & 0x20, 2000, "playing again")
    # the rest of the track, from where it stopped
    n2 = await play(dut, TRACKS[0][0], offset=n1)
    assert n1 + n2 == len(TRACKS[0][0]), "%d + %d codes of %d" % (n1, n2, len(TRACKS[0][0]))
    dut._log.info("paused after %d codes: no SCK, mid-scale; resumed for the other %d", n1, n2)


async def check_volume(dut):
    await reset(dut)
    dut.ui_in.value = 0x40                                          # -12 dB on ui[6:5]
    await transaction(dut, 3, "track 0")
    await until(dut, lambda: int(dut.uo_out.value) & 0x20, 2000, "playing")
    n = await play(dut, TRACKS[0][0], vol=2)
    assert n == len(TRACKS[0][0])
    dut._log.info("track 0 at -12 dB: the PWM followed the attenuated samples")


async def check_bad_magic(dut):
    img = bytearray(IMAGE)
    img[3] = ord("X")
    await reset(dut, bytes(img))
    assert await transaction(dut, 1, "header") == (0x6B, 0)
    await until(dut, lambda: int(dut.uo_out.value) & 0x10, 400, "uo[4] after a bad header")
    await ClockCycles(dut.clk, 5000)
    assert int(dut.flash.ncmd.value) == 1, "%d transactions after a bad header" % int(dut.flash.ncmd.value)
    assert int(dut.uio_out.value) & 1 == 1, "CS low after a bad header"
    assert int(dut.uo_out.value) & 0x3F == 0x10, "uo_out[5:0] 0x%02x after a bad header" % (int(dut.uo_out.value) & 0x3F)
    dut._log.info("bad magic: uo[4] set, one transaction, CS high")


async def host_feed(dut, codes, ui=0x80, vol=0, period=2 * PERIOD):
    """The host mode: the codes in on ui[3:0] with a strobe on ui[4] in the middle of each
    period (the code must stay 112 clocks after the strobe: the decoder reads the pins during
    its passes), the PWM level of every window against the decoded samples, and at RTL the
    predictor.  ui: the static bits (the mode, the volume; a value just written cannot be
    read back).  Every uio pin is an input meanwhile."""
    base = ui & 0xE0
    ref = uadpcm.decode(codes)
    lv = [level(p, vol) for p in ref]
    rtl = hasattr(dut.user_project, "dec")
    windows, loads = [], []
    half = period // 2
    for k, c in enumerate(codes):
        dut.ui_in.value = base | c                                      # the code, strobe low
        high = 0
        for _ in range(half):
            await FallingEdge(dut.clk)
            high += int(dut.uo_out.value) >> 7
            assert int(dut.uio_oe.value) == 0, "uio_oe 0x%02x in the host mode" % int(dut.uio_oe.value)
        dut.ui_in.value = base | 0x10 | c                               # the strobe
        for _ in range(period - half):
            await FallingEdge(dut.clk)
            high += int(dut.uo_out.value) >> 7
            if rtl and int(dut.user_project.dec.ramp.value) & 0xF == 0 and int(dut.user_project.dec.phase.value) == 0 \
                    and int(dut.user_project.dec.init.value) == 0:
                loads.append(int(dut.user_project.dec.pred.value))
        windows.append(high)
    dut.ui_in.value = base
    # window k (code k's strobe comes in its middle) shows sample k-1 and, late in it, sample k
    for k in range(2, len(codes)):
        m = windows[k] / period
        a, b = lv[k - 1], lv[k]
        assert min(a, b) - 0.06 <= m <= max(a, b) + 0.06, "window %d: PWM level %.3f, samples %.3f / %.3f" % (k, m, a, b)
    if rtl:
        seq = [0x8000] + ref
        j = 0
        for v in loads:
            if v == seq[j]:
                continue
            if j + 1 < len(seq) and v == seq[j + 1]:
                j += 1
                continue
            raise AssertionError("predictor %d loaded after sample %d of %s" % (v, j, seq[max(0, j - 2):j + 3]))
        assert j >= len(seq) - 2, "the predictor got to sample %d of %d" % (j, len(seq) - 1)


async def check_host(dut):
    """ui[7] high from the reset: the flash is never touched, every uio pin is an input, the
    codes from the pins decode as in the Micro ADPCM; ui[7] low wakes the streamer (the
    header read comes); ui[7] high again in the middle of a track lets the bus go, restarts
    the codec and takes codes from the pins once more; ui[7] low again starts over from
    the header: track 0 plays from its first code."""
    await reset(dut)
    dut.ui_in.value = 0x80                                              # the host mode, before the first tick
    await host_feed(dut, TRACKS[0][0], ui=0x80)
    assert int(dut.flash.ncmd.value) == 0, "%d flash transactions in the host mode" % int(dut.flash.ncmd.value)
    assert int(dut.uo_out.value) & 0x3F == 0, "uo_out[5:0] 0x%02x in the host mode" % (int(dut.uo_out.value) & 0x3F)
    dut.ui_in.value = 0x40                                              # the player, -12 dB
    await transaction(dut, 1, "header")
    await transaction(dut, 2, "entry 0")
    assert await transaction(dut, 3, "track 0") == (0x6B, DATA0)
    await ClockCycles(dut.clk, 5 * PERIOD)
    ncmd = int(dut.flash.ncmd.value)
    dut.ui_in.value = 0xC0                                              # the host again: the codec restarts
    await ClockCycles(dut.clk, 40)
    await host_feed(dut, TRACKS[1][0], ui=0xC0, vol=2)
    assert int(dut.flash.ncmd.value) == ncmd, "the flash was read in the host mode"
    assert int(dut.uo_out.value) & 0x20 == 0, "playing shown in the host mode"
    dut.ui_in.value = 0                                                 # the player once more: from the header
    assert await transaction(dut, ncmd + 1, "header again") == (0x6B, 0)
    assert await transaction(dut, ncmd + 2, "entry 0 again") == (0x6B, 0x10)
    assert await transaction(dut, ncmd + 3, "track 0 again") == (0x6B, DATA0)
    assert await play(dut, TRACKS[0][0], n_codes=12) == 12
    assert int(dut.uo_out.value) & 0x3F == 0x20, "uo_out[5:0] 0x%02x: track 0 playing expected" % (int(dut.uo_out.value) & 0x3F)
