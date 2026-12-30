#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
"""board_feed.py FILE.ua [PORT] [--vol 0-3] [--clock HZ] - the player's host mode on the Tiny Tapeout
FPGA breakout: the codes of a uADPCM file go in on ui[3:0] with a strobe on ui[4], from a PIO
state machine fed by two chained DMA channels, the file streamed from this computer in 16 KiB
blocks on the board's request (the board prints R, this script answers with the block), as the
Micro ADPCM's host/stream_ua.py does.  ui[7] is held high (the host mode), ui[6:5] carry the
volume; the design is reset with the mode already on.  The strobe rate is the file's.

Needs mpremote.  The board must hold the player's bitstream (fpga/ `make upload`).  PORT
defaults to the first /dev/cu.usbmodem*.
"""
import glob
import struct
import sys
import time

from mpremote.transport_serial import SerialTransport

BOARD = r'''
import sys, time, micropython, rp2
from machine import Pin
from ttboard.boot.demoboard_detect import DemoboardDetect
from ttboard.demoboard import DemoBoard
from ttboard.mode import RPMode
DemoboardDetect.probe()
tt = DemoBoard()
tt.shuttle.tt_um_pettit_adpcm_player.enable()
tt.mode = RPMode.ASIC_RP_CONTROL          # the breakout comes up in MANUAL_INPUTS: ui_in writes would not reach the pins
tt.uio_oe_pico.value = 0
tt.ui_in.value = %(ui)d                   # the host mode and the volume, before the reset
tt.clock_project_PWM(%(clock)d)
tt.reset_project(True); time.sleep_ms(5); tt.reset_project(False)
U0 = tt.pins.ui_in0.gpio_num              # ui[3:0] = four consecutive GPIOs, ui[4] the next

BLOCK = 16384
TXF0 = 0x50200010

@rp2.asm_pio(out_init=(rp2.PIO.OUT_LOW,) * 4, sideset_init=rp2.PIO.OUT_LOW,
             out_shiftdir=rp2.PIO.SHIFT_RIGHT, autopull=True, pull_thresh=8, fifo_join=rp2.PIO.JOIN_TX)
def _stream():
    out(pins, 4).side(0)[7]       # the next code, strobe low for half a sample
    nop().side(1)[7]              # strobe high; the code stays until the next one

def run(rate, left):
    inp = sys.stdin.buffer
    sm = rp2.StateMachine(0, _stream, freq=16 * rate, out_base=Pin(U0), sideset_base=Pin(U0 + 4))
    bufs = [bytearray(BLOCK), bytearray(BLOCK)]
    mvs = [memoryview(b) for b in bufs]
    dma = [rp2.DMA(), rp2.DMA()]
    def ctrl(i, chain):
        return dma[i].pack_ctrl(size=0, inc_read=True, inc_write=False, treq_sel=0,
                                chain_to=dma[i ^ 1 if chain else i].channel)
    def load(i):
        nonlocal left
        n = min(BLOCK, left)
        if n:
            sys.stdout.write("R\n")
            k = 0
            while k < n:
                k += inp.readinto(mvs[i][k:n])
            left -= n
            dma[i].config(read=bufs[i], write=TXF0, count=n, ctrl=ctrl(i, True), trigger=False)
        return n
    micropython.kbd_intr(-1)            # the stream is binary: 0x03 is data
    try:
        if load(0):
            more = load(1)
            if not more:
                dma[0].ctrl = ctrl(0, False)
            sm.active(1)
            dma[0].active(1)
            sys.stdout.write("PLAYING\n")
            cur = 0
            while True:
                while dma[cur].active():
                    time.sleep_ms(1)
                if not more:
                    break
                more = load(cur)
                if not more:
                    dma[cur ^ 1].ctrl = ctrl(cur ^ 1, False)
                cur ^= 1
            time.sleep_ms(2)
    finally:
        micropython.kbd_intr(3)
        sm.active(0)
        dma[0].close(); dma[1].close()
    print("uo 0x%%02x" %% tt.uo_out.value)
    sys.stdout.write("DONE\n")
'''


def main():
    args = sys.argv[1:]
    def opt(name, default, conv=str):
        if name in args:
            i = args.index(name); v = conv(args[i + 1]); del args[i:i + 2]; return v
        return default
    vol = opt("--vol", 0, int)
    clock = int(float(opt("--clock", "32e6")))
    if not args:
        sys.exit(__doc__)
    path = args[0]
    port = args[1] if len(args) > 1 else (glob.glob("/dev/cu.usbmodem*") or [None])[0]
    if not port:
        sys.exit("no /dev/cu.usbmodem* port")
    blob = open(path, "rb").read()
    magic, samples, rate = struct.unpack_from("<4sII", blob, 0)
    assert magic == b"uADP", "not a uADPCM file"
    body = blob[12:]
    ui = 0x80 | ((vol & 3) << 5)
    print("%s: %d codes at %d Hz, %.0f s; ui_in 0x%02x -> %s" % (path, samples, rate, samples / rate, ui, port), flush=True)
    t = SerialTransport(port, baudrate=115200)
    t.enter_raw_repl()
    t.exec_raw_no_follow(BOARD % {"ui": ui, "clock": clock} + "\nrun(%d, %d)\n" % (rate, len(body)))
    ser = t.serial
    sent, line, t0 = 0, b"", None
    try:
        while True:
            c = ser.read(1)
            if not c:
                continue
            if c != b"\n":
                line += c
                continue
            text, line = line.strip(), b""
            if text == b"R":
                if t0 is None:
                    t0 = time.time()
                ser.write(body[sent:sent + 16384])
                sent += 16384
                if (sent // 16384) % 20 == 0:
                    print("  %3.0f s sent, %.0f s elapsed" % (min(sent, len(body)) * 2 / rate, time.time() - t0), flush=True)
            elif text == b"PLAYING":
                print("PLAYING", flush=True)
            elif text.startswith(b"uo "):
                print("  " + text.decode(), flush=True)
            elif text == b"DONE":
                print("played %d codes in %.1f s" % (samples, time.time() - t0), flush=True)
                break
            elif b"Traceback" in text or b"Error" in text:
                print(text.decode(errors="replace"), flush=True)
                print(ser.read(2000).decode(errors="replace"), flush=True)
                break
            elif text and not text.startswith(b"BOOT"):
                print("  " + text.decode(errors="replace"), flush=True)
    finally:
        try:
            t.exit_raw_repl()
        except Exception:
            pass
        t.close()


if __name__ == "__main__":
    main()
