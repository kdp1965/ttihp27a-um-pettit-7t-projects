# SPDX-FileCopyrightText: © 2026 Ken Pettit
# SPDX-License-Identifier: Apache-2.0
"""The 1x2 micro tile's test design: every pin reachable (RTL and gate level)."""
import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, Timer

CLK = 20  # ns


async def reset(dut):
    cocotb.start_soon(Clock(dut.clk, CLK, unit="ns").start())
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await Timer(3 * CLK, unit="ns")
    dut.rst_n.value = 1
    await RisingEdge(dut.clk)
    await Timer(1, unit="ns")


async def settle():
    await Timer(2, unit="ns")


def parity(v):
    return bin(v & 0x3F).count("1") & 1


@cocotb.test()
async def test_loopback(dut):
    """ui_in[6] = 0: uo_out reads back uio_in[6:0] under ui_in[7], uio_out shows ui_in[5:0]
    and their parity on uio[6], uio_oe follows ui_in[7]"""
    await reset(dut)
    for ui in (0x00, 0x15, 0x2A, 0x3F, 0x80, 0x95, 0xBF):
        for uio in (0x00, 0x7F, 0x2A, 0x55, 0x01, 0x40):
            dut.ui_in.value = ui
            dut.uio_in.value = uio
            await settle()
            assert int(dut.uo_out.value) == ((ui & 0x80) | uio), "ui 0x%02x uio 0x%02x: uo_out 0x%02x" % (ui, uio, int(dut.uo_out.value))
            assert int(dut.uio_out.value) == ((parity(ui) << 6) | (ui & 0x3F)), "ui 0x%02x: uio_out 0x%02x" % (ui, int(dut.uio_out.value))
            assert int(dut.uio_oe.value) == (0x7F if ui & 0x80 else 0), "ui 0x%02x: uio_oe 0x%02x" % (ui, int(dut.uio_oe.value))


@cocotb.test()
async def test_counter(dut):
    """ui_in[6] = 1: uo_out counts with clk from reset, uio_out shows count[24:18]"""
    await reset(dut)
    dut.ui_in.value = 0x40
    await settle()
    first = int(dut.uo_out.value)
    for n in range(1, 300):
        await RisingEdge(dut.clk)
        await settle()
        assert int(dut.uo_out.value) == (first + n) & 0xFF, "clock %d: uo_out 0x%02x" % (n, int(dut.uo_out.value))
        assert int(dut.uio_out.value) == 0, "uio_out 0x%02x before 2^18 clocks" % int(dut.uio_out.value)
        assert int(dut.uio_oe.value) == 0
    # the reset clears the counter
    dut.rst_n.value = 0
    await settle()
    assert int(dut.uo_out.value) == 0, "uo_out 0x%02x in reset" % int(dut.uo_out.value)
    dut.rst_n.value = 1
    # the high bits: force the counter near 2^18 at RTL only (the gate-level netlist has no such register)
    if hasattr(dut.user_project, "count"):
        dut.user_project.count.value = (1 << 18) - 2
        await RisingEdge(dut.clk)
        await RisingEdge(dut.clk)
        await settle()
        assert int(dut.uio_out.value) == 1, "uio_out 0x%02x at 2^18" % int(dut.uio_out.value)
