#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
"""board_feed.py FILE.ua [PORT] [--vol 0-3] [--clock HZ] [--flash IMAGE.bin] - the player's host
mode on the Tiny Tapeout FPGA breakout: the codes of a uADPCM file go in on ui[3:0] with a
strobe on ui[4], from a PIO state machine fed by two chained DMA channels, the file streamed
from this computer in 16 KiB blocks on the board's request (the board prints R, this script
answers with the block), as the Micro ADPCM's host/stream_ua.py does.  ui[7] is held high (the
host mode), ui[6:5] carry the volume; the design is reset with the mode already on.  The
strobe rate is the file's.

--flash IMAGE.bin: meanwhile, program the image into the QSPI Pmod's flash through the uio
pins, which the design leaves as inputs in the host mode (board_flash.py's SPI state machines;
4 KiB sectors erased, programmed and read back one at a time between the audio refills, the
sectors fetched with F).  When both are done the pins are released and ui[7] dropped: the
player starts over from the new image's header and plays its track 0.

Needs mpremote.  The board must hold the player's bitstream (fpga/ `make upload`).  PORT
defaults to the first /dev/cu.usbmodem*.
"""
import glob
import struct
import sys
import time

from mpremote.transport_serial import SerialTransport

BOARD = r'''
import sys, time, micropython, rp2, binascii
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
SECTOR = 4096
TXF0 = 0x50200010
U = tt.pins.uio0.gpio_num
inp = sys.stdin.buffer

def _recv(mv, n):
    k = 0
    while k < n:
        k += inp.readinto(mv[k:n])

# ---- the flash through the uio pins, as board_flash.py (plain SPI from two state machines)
@rp2.asm_pio(out_init=rp2.PIO.OUT_LOW, sideset_init=rp2.PIO.OUT_LOW, out_shiftdir=rp2.PIO.SHIFT_LEFT)
def _spi_tx():
    pull()
    set(x, 7)
    label("bit")
    out(pins, 1).side(0)
    jmp(x_dec, "bit").side(1)
    nop().side(0)

@rp2.asm_pio(sideset_init=rp2.PIO.OUT_LOW, in_shiftdir=rp2.PIO.SHIFT_LEFT)
def _spi_rx():
    pull()
    mov(x, osr)
    label("byte")
    set(y, 7)
    label("bit")
    in_(pins, 1).side(1)
    jmp(y_dec, "bit").side(0)
    push()
    jmp(x_dec, "byte")

cs = tx = rx = None

def _x(head, rd=None, wr=None):
    cs(0)
    tx.put(head, 24)
    if wr is not None:
        tx.put(wr, 24)
    while tx.tx_fifo():
        pass
    time.sleep_us(6)
    if rd is not None:
        rx.put(len(rd) - 1)
        rx.get(rd)
    cs(1)

def _a(op, a):
    return bytes((op, (a >> 16) & 255, (a >> 8) & 255, a & 255))

def _busy():
    b = bytearray(1)
    while True:
        _x(b'\x05', b)
        if not b[0] & 1:
            return

def flash_init():
    global cs, tx, rx
    cs = Pin(U + 0, Pin.OUT, value=1)
    Pin(U + 6, Pin.OUT, value=1); Pin(U + 7, Pin.OUT, value=1)
    Pin(U + 4, Pin.OUT, value=1); Pin(U + 5, Pin.OUT, value=1)
    Pin(U + 1, Pin.OUT, value=1)
    sck = Pin(U + 3, Pin.OUT, value=0)
    cs(0)
    for _ in range(16):
        sck(1); sck(0)
    cs(1)
    Pin(U + 2, Pin.IN)
    tx = rp2.StateMachine(4, _spi_tx, freq=16_000_000, out_base=Pin(U + 1), sideset_base=Pin(U + 3))
    rx = rp2.StateMachine(5, _spi_rx, freq=16_000_000, in_base=Pin(U + 2), sideset_base=Pin(U + 3))
    tx.active(1); rx.active(1)
    b = bytearray(3)
    _x(b'\x9f', b)
    print("ID " + binascii.hexlify(b).decode())
    if b[0] in (0, 255) or not 16 <= b[2] <= 25:
        raise OSError("no flash answers on the uio pins")
    s2 = bytearray(1)
    _x(b'\x35', s2)
    if not s2[0] & 2:
        _x(b'\x06'); _x(bytes((0x31, s2[0] | 2))); _busy()
    return 1 << b[2]

def flash_release():
    if tx: tx.active(0)
    if rx: rx.active(0)
    for i in range(8):
        Pin(U + i, Pin.IN)

class Flasher:
    """one sector at a time: fetched from the host (F), erased, programmed, read back"""
    def __init__(self, n):
        self.n, self.a, self.bad = n, 0, 0
        self.buf = bytearray(SECTOR); self.mv = memoryview(self.buf)
        self.rd = bytearray(SECTOR)
        self.t0 = time.ticks_ms()
        if n > flash_init():
            raise OSError("image larger than the flash")
    def step(self):
        k = min(SECTOR, self.n - self.a)
        sys.stdout.write("F\n")
        _recv(self.mv, k)
        _x(b'\x06'); _x(_a(0x20, self.a)); _busy()
        for o in range(0, k, 256):
            _x(b'\x06'); _x(_a(2, self.a + o), wr=self.mv[o:o + 256]); _busy()
        _x(_a(3, self.a), memoryview(self.rd)[:k])
        if self.rd[:k] != self.buf[:k]:
            self.bad += 1
            print("BAD sector at %%d" %% self.a)
        self.a += k
        if self.a %% (64 * SECTOR) == 0 or self.a >= self.n:
            print("P %%d %%d" %% (self.a, time.ticks_diff(time.ticks_ms(), self.t0)))
        return self.a < self.n

@rp2.asm_pio(out_init=(rp2.PIO.OUT_LOW,) * 4, sideset_init=rp2.PIO.OUT_LOW,
             out_shiftdir=rp2.PIO.SHIFT_RIGHT, autopull=True, pull_thresh=8, fifo_join=rp2.PIO.JOIN_TX)
def _stream():
    out(pins, 4).side(0)[7]       # the next code, strobe low for half a sample
    nop().side(1)[7]              # strobe high; the code stays until the next one

def run(rate, left, nflash=0):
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
    fl = Flasher(nflash) if nflash else None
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
                if more and not dma[cur].active():     # a block done: refill it behind the other
                    more = load(cur)
                    if not more:
                        dma[cur ^ 1].ctrl = ctrl(cur ^ 1, False)
                    cur ^= 1
                if fl:
                    if not fl.step():                  # a sector between the refills (~0.1 s)
                        fl = None
                        print("FLASHED %%d" %% nflash)
                elif more or dma[0].active() or dma[1].active():
                    time.sleep_ms(1)
                else:
                    break
            time.sleep_ms(2)
    finally:
        micropython.kbd_intr(3)
        sm.active(0)
        dma[0].close(); dma[1].close()
    if nflash:
        flash_release()                                # the bus first, then the mode: the player starts over
        print("uo 0x%%02x in the host mode" %% tt.uo_out.value)
        tt.ui_in.value = %(ui)d & 0x7F
        time.sleep_ms(1000)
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
    flash = opt("--flash", None)
    img = open(flash, "rb").read() if flash else b""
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
    if flash:
        print("%s: %d bytes into the flash meanwhile" % (flash, len(img)), flush=True)
    t = SerialTransport(port, baudrate=115200)
    t.enter_raw_repl()
    t.exec_raw_no_follow(BOARD % {"ui": ui, "clock": clock} + "\nrun(%d, %d, %d)\n" % (rate, len(body), len(img)))
    ser = t.serial
    sent, fsent, line, t0 = 0, 0, b"", None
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
            elif text == b"F":
                ser.write(img[fsent:fsent + 4096])
                fsent += 4096
            elif text.startswith(b"P "):
                a, ms = map(int, text.split()[1:])
                print("  flash %d KiB in %.1f s" % (a // 1024, ms / 1000), flush=True)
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
