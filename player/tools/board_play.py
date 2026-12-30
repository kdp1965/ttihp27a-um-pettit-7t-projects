#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
"""board_play.py [PORT] [--clock HZ] [--seconds N] [--press play|next|prev]... [--repeat] [--vol 0-3]

The player on the Tiny Tapeout FPGA breakout: loads /bitstreams/tt_um_pettit_adpcm_player.bin
(fpga/ `make upload`), clocks it (32 MHz by default: the image must have been built for
the same clock, flash_image.py --clock), releases the reset and reports what uo_out says
(track, playing, bad image, the PWM's high fraction) once a second for --seconds (10).
--press pulses a button (ui[0] play/pause, ui[1] next, ui[2] previous) after the first
report; --repeat holds ui[3], --vol sets ui[6:5].  The design keeps playing when the
script ends (the board is left as it is).

Needs mpremote.  PORT defaults to the first /dev/cu.usbmodem*.
"""
import glob
import subprocess
import sys

BOARD = r'''
import time
from machine import Pin
from ttboard.boot.demoboard_detect import DemoboardDetect
from ttboard.demoboard import DemoBoard
DemoboardDetect.probe()
tt = DemoBoard()
tt.shuttle.tt_um_pettit_adpcm_player.enable()
from ttboard.mode import RPMode
tt.mode = RPMode.ASIC_RP_CONTROL          # the breakout comes up in MANUAL_INPUTS: ui_in writes would not reach the pins
tt.uio_oe_pico.value = 0                      # the QSPI pins are the design's
tt.ui_in.value = %(ui)d
tt.clock_project_PWM(%(clock)d)
tt.reset_project(True); time.sleep_ms(5); tt.reset_project(False)
uo = [Pin(getattr(tt.pins, "uo_out%%d" %% i).gpio_num, Pin.IN) for i in range(8)]
def status():
    v = 0
    for i in range(8):
        v |= uo[i]() << i
    hi = 0
    for _ in range(2000):
        hi += uo[7]()
    return v, hi / 2000
presses = %(presses)r
for s in range(%(seconds)d):
    v, duty = status()
    print("t=%%2ds track %%d %%s%%s pwm %%.2f" %% (s, v & 15, "playing" if v & 0x20 else "stopped",
          " BAD IMAGE" if v & 0x10 else "", duty))
    if s == 0 and presses:
        for p in presses:
            tt.ui_in.value = %(ui)d | (1 << p); time.sleep_ms(20)
            tt.ui_in.value = %(ui)d; time.sleep_ms(300)
            print("pressed ui[%%d]" %% p)
    time.sleep(1)
'''


def main():
    args = sys.argv[1:]
    def opt(name, default, conv=str):
        if name in args:
            i = args.index(name); v = args[i + 1]; del args[i:i + 2]; return conv(v)
        return default
    clock = int(float(opt("--clock", "32e6")))
    seconds = opt("--seconds", 10, int)
    vol = opt("--vol", 0, int)
    repeat = "--repeat" in args
    if repeat:
        args.remove("--repeat")
    presses = []
    while "--press" in args:
        i = args.index("--press"); presses.append({"play": 0, "next": 1, "prev": 2}[args[i + 1]]); del args[i:i + 2]
    port = args[0] if args else (glob.glob("/dev/cu.usbmodem*") or ["auto"])[0]
    ui = (vol & 3) << 5 | (8 if repeat else 0)
    code = BOARD % {"clock": clock, "seconds": seconds, "presses": presses, "ui": ui}
    r = subprocess.run(["mpremote", "connect", port, "exec", code], capture_output=True, text=True)
    out = "\n".join(l for l in (r.stdout + r.stderr).splitlines() if not l.startswith("BOOT"))
    print(out)
    sys.exit(r.returncode)


if __name__ == "__main__":
    main()
