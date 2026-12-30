# SPDX-FileCopyrightText: © 2026 Ken Pettit
# SPDX-License-Identifier: Apache-2.0
"""The assembled tile at gate level: each slot answers as its tile does on its own, the
unselected ones are quiet, and uio[6:0] belong to the tall tile. The checks are drawn from
each tile's own bench (the library models have no delay):

  select 3  tall      (uio_in[7] alone: 2 selects it too) whichever design is in the 1x2
                      micro tile (TALL_MACRO in the
                      environment, else local_build/BUILD.json):
                      tt_um_pettit_ttlc_7t, the TTLC-lite: its bench's checks (ttlc_bench.py
                      of ttihp27a-um-pettit-ttlc-7t, the repository beside this one or
                      TTLC_REPO) with the flash model on the QSPI pins and the 74HC595 /
                      74HC165 chain on uo[2:0] / ui[0]
                      tt_um_pettit_tall_test, the slot's test design: ui_in[6] = 0 loops
                      uio_in[6:0] back on uo_out and ui_in[5:0] (their parity on uio[6])
                      out on uio_out with uio_oe following ui_in[7]; ui_in[6] = 1 shows a
                      counter
  select 0  proj2     Micro ADPCM (the 7T port, standing in for the third 7T design):
                      mid-scale in reset, a 50% PWM after it, eight codes of +7 raise the
                      predictor by 7650 (the reference decoder, uadpcm.py): the duty bits
                      and the PWM's high time over 1024 clocks say so
  select 1  proj4     MicroCPU: reset, the init words, then random words checked against
                      the model (microcpu.py), word by word
  select 2  (none)    uo_out reads 0
"""
import json
import os
import random
import sys

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles, FallingEdge, RisingEdge, Timer

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
TTLC_REPO = os.environ.get("TTLC_REPO") or os.path.join(os.path.dirname(ROOT), "ttihp27a-um-pettit-ttlc-7t")
sys.path.insert(0, os.path.join(TTLC_REPO, "test"))
import uadpcm  # noqa: E402
from microcpu import Model, assemble  # noqa: E402
import ttlc_bench as tb  # noqa: E402

tb.FLOP_ROOT = lambda dut: dut.user_project.tall   # the gate-level deposit goes into the tile under test: the
                                                   # others are held in reset without a clock and would keep it

ADPCM, CPU, TALL_TOO, TALL = 0, 1, 2, 3   # uio_in[7:6]; 2 is the tall tile as well
CLK = 20  # ns

TALL_TEST, TTLC = "tt_um_pettit_tall_test", "tt_um_pettit_ttlc_7t"
TALL_MACRO = os.environ.get("TALL_MACRO") or json.load(open(os.path.join(ROOT, "local_build", "BUILD.json")))["slots"]["tall"]["macro"]

_clock = None   # the running clock's task; cocotb cancels it at the end of every test


def clock(dut, period=CLK):
    global _clock
    _clock = cocotb.start_soon(Clock(dut.clk, period, unit="ns").start())


def no_clock(dut):
    global _clock
    if _clock is not None:
        _clock.cancel()
        _clock = None
    dut.clk.value = 0


def bench_idle(dut):
    """no clock, the flash and the chain models off: every test starts here (a failed test
    leaves them as they were)"""
    no_clock(dut)
    dut.flash_en.value = 0
    dut.chain_en.value = 0


async def in_reset(dut):
    """a few clocks in reset before a tile's reset state is read: the TTLC-lite's reset is
    synchronous, and a tile held in reset without a clock keeps its state, as on the chip"""
    await ClockCycles(dut.clk, 4)
    await FallingEdge(dut.clk)
    await settle()


def select(dut, slot, uio=0):
    """the select on uio_in[7:6], the tall tile's inputs on uio_in[6:0] (uio_in[6] reaches
    it only while it is selected)"""
    dut.sel.value = slot
    dut.uio_drive.value = uio & 0x7F
    dut.ena.value = 1


def parity(v):
    return bin(v & 0x3F).count("1") & 1


async def settle():
    await Timer(2, unit="ns")


def low6(dut):
    """uo_out[5:0] as a string: uo_out[7:6] may be X (the ADPCM's PWM flop in reset)"""
    return str(dut.uo_out.value)[2:]


def check_uio_quiet(dut):
    assert int(dut.uio_oe.value) == 0 and int(dut.uio_out.value) == 0, "uio driven: oe 0x%02x out 0x%02x" % (int(dut.uio_oe.value), int(dut.uio_out.value))


# ---- the tall tile (select 3): the test design's bench's checks through the container -----

async def tall_reset(dut):
    select(dut, TALL)
    clock(dut)
    dut.ui_drive.value = 0
    dut.rst_n.value = 0
    await Timer(3 * CLK, unit="ns")
    dut.rst_n.value = 1
    await RisingEdge(dut.clk)
    await settle()


@cocotb.test(skip=TALL_MACRO != TALL_TEST)
async def test_tall_loopback(dut):
    await tall_reset(dut)
    for ui in (0x00, 0x15, 0x2A, 0x3F, 0x80, 0x95, 0xBF):
        for uio in (0x00, 0x7F, 0x2A, 0x55, 0x01, 0x40):
            dut.ui_drive.value = ui
            select(dut, TALL, uio)
            await settle()
            assert int(dut.uo_out.value) == ((ui & 0x80) | uio), "ui 0x%02x uio 0x%02x: uo_out 0x%02x" % (ui, uio, int(dut.uo_out.value))
            assert int(dut.uio_out.value) == ((parity(ui) << 6) | (ui & 0x3F)), "ui 0x%02x: uio_out 0x%02x" % (ui, int(dut.uio_out.value))
            assert int(dut.uio_oe.value) == (0x7F if ui & 0x80 else 0), "ui 0x%02x: uio_oe 0x%02x" % (ui, int(dut.uio_oe.value))


@cocotb.test(skip=TALL_MACRO != TALL_TEST)
async def test_tall_counter(dut):
    await tall_reset(dut)
    dut.ui_drive.value = 0x40
    await settle()
    first = int(dut.uo_out.value)
    for n in range(1, 200):
        await RisingEdge(dut.clk)
        await settle()
        assert int(dut.uo_out.value) == (first + n) & 0xFF, "clock %d: uo_out 0x%02x" % (n, int(dut.uo_out.value))
    assert int(dut.uio_out.value) == 0 and int(dut.uio_oe.value) == 0
    dut.rst_n.value = 0
    await settle()
    assert int(dut.uo_out.value) == 0, "uo_out 0x%02x in reset" % int(dut.uo_out.value)


# ---- the tall tile (select 3): the TTLC-lite's bench through the container -----------------

async def ttlc_run(dut, check):
    """the tall slot selected, the flash and the chain models on, the TTLC-lite bench's check;
    then the models off again, and the TTLC-lite drove CS, SCK, (in a command) SD0 and the
    PSRAM's select on uio[6] only"""
    bench_idle(dut)
    select(dut, TALL)
    dut.flash_en.value = 1
    dut.chain_en.value = 1
    try:
        await check(dut)
    finally:
        dut.flash_en.value = 0
        dut.chain_en.value = 0
    assert int(dut.uio_oe.value) & ~0x4B == 0, "uio_oe 0x%02x" % int(dut.uio_oe.value)


@cocotb.test(skip=TALL_MACRO != TTLC)
async def test_ttlc_io(dut):
    await ttlc_run(dut, tb.check_io)


@cocotb.test(skip=TALL_MACRO != TTLC)
async def test_ttlc_run_pin(dut):
    await ttlc_run(dut, tb.check_run_pin)


@cocotb.test(skip=TALL_MACRO != TTLC)
async def test_ttlc_flash_transactions(dut):
    await ttlc_run(dut, tb.check_flash_transactions)


# ---- the Micro ADPCM (select 0, the 7T port standing in for the third 7T design) ----------

ADPCM_CLK = 32  # ns, 31.25 MHz: 32 clocks a PWM period


@cocotb.test()
async def test_adpcm(dut):
    bench_idle(dut)
    select(dut, ADPCM)
    clock(dut, ADPCM_CLK)
    dut.ui_drive.value = 0
    dut.rst_n.value = 0
    for _ in range(20):
        await FallingEdge(dut.clk)
    # the PWM flop has no reset: uo[7:6] are X until the first clock after it (the tile's bench)
    assert low6(dut) == "010000", "uo_out[5:0] in reset: %s" % low6(dut)
    check_uio_quiet(dut)
    dut.rst_n.value = 1
    # no code: a 50% PWM of 32 clocks, uo[6] its complement, the duty bits mid-scale
    high = 0
    for n in range(64):
        await FallingEdge(dut.clk)
        v = int(dut.uo_out.value)
        assert v & 0x3F == 0b010000, "clock %d after reset: uo_out 0x%02x" % (n, v)
        assert (v >> 7) != ((v >> 6) & 1), "uo[6] is not the complement of uo[7]: 0x%02x" % v
        high += v >> 7
    assert high == 32, "PWM high %d of 64 clocks at mid-scale" % high
    # eight codes of +7 (step 16, 32, ... 2048: the predictor up by 7650), a strobe a code
    codes = [0x7] * 8
    ref = uadpcm.decode(codes)
    period = 128
    busy_seen = False
    for j, code in enumerate(codes):
        for ph in range(period):
            dut.ui_drive.value = code | (0x10 if 3 <= ph < 3 + period // 2 else 0)
            await FallingEdge(dut.clk)
            busy_seen |= bool(int(dut.uo_out.value) & 0x20)
        assert int(dut.uo_out.value) & 0x20 == 0, "sample %d still busy at the end of its period" % j
    assert busy_seen, "uo[5] (busy) never rose"
    assert int(dut.uo_out.value) & 0x1F == ref[-1] >> 11, "duty %d after the codes, the reference predictor %d says %d" % (int(dut.uo_out.value) & 0x1F, ref[-1], ref[-1] >> 11)
    # the PWM's high time over 1024 clocks is the predictor's top 10 bits (the sigma-delta)
    for _ in range(3072):
        await FallingEdge(dut.clk)
    high = 0
    for _ in range(1024):
        await FallingEdge(dut.clk)
        high += int(dut.uo_out.value) >> 7
    assert abs(high - (ref[-1] >> 6)) <= 1, "PWM high %d of 1024 clocks, predictor %d wants %d" % (high, ref[-1], ref[-1] >> 6)
    check_uio_quiet(dut)
    dut._log.info("ADPCM: predictor %d after eight +7 codes, duty %d, PWM high %d/1024", ref[-1], ref[-1] >> 11, high)


# ---- the MicroCPU (select 1): its bench's word protocol, the clock driven by hand ----------

HALF = 10  # ns


async def cpu_reset(dut):
    bench_idle(dut)
    select(dut, CPU)
    dut.clk.value = 0
    dut.ui_drive.value = 0
    dut.rst_n.value = 0
    await Timer(HALF, unit="ns")
    dut.rst_n.value = 1
    await Timer(HALF, unit="ns")


async def word(dut, m, w, what, check=True):
    """Four clocks (the MicroCPU bench's): w is ui_in for an instruction, the 12-bit address
    after a JMP; check=False while the registers are not known yet."""
    lo = int(dut.uo_out.value)
    assert lo == m.pc & 0xFF, "%s: PC[7:0] %02x, model PC %03x" % (what, lo, m.pc)
    operand = m.pend
    old = list(m.r)
    m.step(w)
    wr = () if operand else (w & 3,) if (w >> 4) == 8 and (w & 0xC) else ((), (), (2, 3), (3,))[w & 3] if (w & 0xF8) == 0xF8 else ()
    r32 = [(old[k] & 0xE) | (m.r[k] & 1) if k in wr else old[k] for k in (2, 3)]
    r32 = (r32[1] << 4) | r32[0]
    for ph in range(4):
        dut.ui_drive.value = ((w >> (3 * ph)) & 7) if operand else w
        await Timer(HALF, unit="ns")
        if ph == 3:
            v = int(dut.uo_out.value) if check else int(str(dut.uo_out.value)[-4:], 2) | (m.a << 4)
            assert v == (m.a << 4) | (m.pc >> 8), \
                "%s after %03x: A %x PC[11:8] %x, model %x %x" % (what, w, v >> 4, v & 15, m.a, m.pc >> 8)
        dut.clk.value = 1
        await Timer(HALF, unit="ns")
        if ph == 0 and check:
            got32 = int(dut.uo_out.value)
            assert got32 == r32, "%s, %03x: {R3, R2} %02x, expected %02x" % (what, w, got32, r32)
        if ph == 2 and check:
            f = int(dut.uo_out.value) >> 4 & 3
            assert f == (m.z << 1) | m.c, "%s after %03x: Z C = %d %d, model %d %d" % (what, w, f >> 1, f & 1, m.z, m.c)
        if ph == 3:
            port = int(dut.uo_out.value) if check else m.port
            assert port == m.port, "%s after %03x: {R1, R0} %02x, model %02x" % (what, w, port, m.port)
        dut.clk.value = 0
    await Timer(1, unit="ns")


INIT = assemble("LDI 0\n ST R0\n ST R1\n ST R2\n ST R3\n ADI 0")


@cocotb.test()
async def test_microcpu_random_words(dut):
    await cpu_reset(dut)
    m = Model()
    for i, w in enumerate(INIT):
        await word(dut, m, w, "init %d" % i, check=False)
    rng = random.Random(1)
    steps = int(os.environ.get("STEPS", "400"))
    for i in range(steps):
        if m.pend:
            w = rng.randrange(4096)
        else:
            w = rng.randrange(256) if rng.random() < 0.5 else rng.randrange(0xA0)
        await word(dut, m, w, "word %d" % i)
    check_uio_quiet(dut)
    dut._log.info("%d random words: PC, flags, A and {R1, R0} equal to the model", steps)


# ---- the selection -------------------------------------------------------------------------

@cocotb.test()
async def test_selection(dut):
    """the same pins read differently by select, each tile after a few clocks in reset: the
    tall tile loops uio_in back (the test design) or holds CS high (the TTLC-lite), the ADPCM
    shows mid-scale, the MicroCPU its PC, the empty code 0; uio is the tall tile's only"""
    bench_idle(dut)
    dut.rst_n.value = 0
    dut.ui_drive.value = 0x80          # the tall test design would drive uio
    select(dut, TALL, 0x2A)
    clock(dut)
    await in_reset(dut)
    tall_uo = int(dut.uo_out.value)
    if TALL_MACRO == TALL_TEST:
        assert tall_uo == 0xAA, "tall: 0x%02x" % tall_uo
        assert int(dut.uio_oe.value) == 0x7F and int(dut.uio_out.value) == 0, "tall: oe 0x%02x out 0x%02x" % (int(dut.uio_oe.value), int(dut.uio_out.value))
    elif TALL_MACRO == TTLC:
        # the chain's latch idles high (uo[2]), the direct outputs and the chain's data and clock low
        assert int(dut.uo_out.value) == 0x04, "TTLC-lite uo_out in reset: 0x%02x" % int(dut.uo_out.value)
        assert int(dut.uio_oe.value) == 0x40 and int(dut.uio_out.value) == 0x41, "TTLC-lite: oe 0x%02x out 0x%02x (the flash's pins inputs in reset, its CS high after it; the PSRAM's select high)" % (int(dut.uio_oe.value), int(dut.uio_out.value))
    for slot, expect, what in ((ADPCM, "010000", "ADPCM uo_out[5:0] in reset"), (CPU, "00000000", "MicroCPU PC in reset")):
        select(dut, slot, 0x2A)
        await in_reset(dut)
        got = low6(dut) if slot == ADPCM else str(dut.uo_out.value)
        assert got == expect, "%s: %s" % (what, got)
        check_uio_quiet(dut)
    select(dut, TALL_TOO, 0x2A)        # uio_in[7] alone selects the tall tile: 2 reads as 3 did
    await in_reset(dut)
    assert int(dut.uo_out.value) == tall_uo, "select 2: uo_out 0x%02x, 0x%02x at select 3" % (int(dut.uo_out.value), tall_uo)
