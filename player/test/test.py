# SPDX-License-Identifier: Apache-2.0
"""The player's bench, RTL and gate level (GATES=yes): the checks are player_bench.py's."""
import cocotb

import player_bench as pb


@cocotb.test()
async def test_play(dut):
    await pb.check_play(dut)


@cocotb.test()
async def test_sequence(dut):
    await pb.check_sequence(dut)


@cocotb.test()
async def test_buttons(dut):
    await pb.check_buttons(dut)


@cocotb.test()
async def test_pause(dut):
    await pb.check_pause(dut)


@cocotb.test()
async def test_volume(dut):
    await pb.check_volume(dut)


@cocotb.test()
async def test_bad_magic(dut):
    await pb.check_bad_magic(dut)


@cocotb.test()
async def test_host(dut):
    await pb.check_host(dut)
