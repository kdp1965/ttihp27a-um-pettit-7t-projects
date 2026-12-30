#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
"""pwm_check.py [--vol N] [--track N] [--near SECONDS] [--variant swap|shift1|bitsPQRS] digital.csv IMAGE.bin|FILE.ua [PLOT.png]

The player's PWM pin, captured by a Saleae (Logic 2's CSV export of one digital channel, one
row per transition), against the song decoded from the flash image (or, for the host mode, from the .ua file fed in): the capture's duty is
averaged over each 1024-clock sample window (the PWM period and so the clock are measured
from the capture, any clock), the song is decoded from the image's track (scaled as the
design does for --vol), the capture is placed in the song by a normalized cross-correlation
(a plain one picks a loud passage over the right quiet one), then the correlation, the RMS
error and the least-squares gain are printed; with a PNG, 20 ms of both and the error.
Reference numbers on the FPGA breakout at 32 MHz: correlation 0.99986 and RMS error 138
LSB16 on a loud passage (the sigma-delta's own floor is ~140-190 LSB16, so a quiet passage
correlates less), gain 1.00 at every volume.  --variant decodes an altered code stream
(swapped nibbles, the first code dropped, permuted code bits) to recognize a streamer fault.
Needs numpy (and matplotlib for the plot).
"""
import sys, os
import numpy as np
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(HERE)), "test"))
import uadpcm

args = sys.argv[1:]
vol = int(args[args.index("--vol") + 1]) if "--vol" in args else 0
near = float(args[args.index("--near") + 1]) if "--near" in args else None
track = int(args[args.index("--track") + 1]) if "--track" in args else 0
variant = args[args.index("--variant") + 1] if "--variant" in args else ""
for k in ("--vol", "--near", "--track", "--variant"):
    if k in args:
        i = args.index(k); del args[i:i + 2]
csv, img_path = args[0], args[1]
png = args[2] if len(args) > 2 else None

# --- the capture: transitions -> cumulative high time
d = np.loadtxt(csv, delimiter=",", skiprows=1)
t, v = d[:, 0], d[:, 1].astype(int)
print("capture: %d transitions over %.4f s, first value %d" % (len(t), t[-1] - t[0], v[0]))
rise = t[v == 1]
dr = np.diff(rise)
T0 = np.median(dr[dr < 50e-6])                            # the PWM period: the common short interval, whatever the clock
sel = dr[(dr > 0.8 * T0) & (dr < 1.25 * T0)]
T_pwm = sel.mean()
clk = 32 / T_pwm
print("PWM period %.4f us from %d rises -> clock %.4f MHz; sample period %.3f us (%.1f Hz)" % (T_pwm * 1e6, len(sel), clk / 1e6, 32 * T_pwm * 1e6, 1 / (32 * T_pwm)))
dt = np.diff(t)
C = np.concatenate(([0.0], np.cumsum(v[:-1] * dt)))      # high time before t[i]
def H(x):
    i = np.searchsorted(t, x, side="right") - 1
    i = np.clip(i, 0, len(t) - 1)
    return C[i] + v[i] * (x - t[i])
Ts = 32 * T_pwm
n = int((t[-1] - t[0] - 2 * Ts) / Ts)
def duties(phi):
    s = t[0] + phi + Ts * np.arange(n)
    return (H(s + Ts) - H(s)) / Ts

# --- the song from the image
if img_path.endswith(".ua"):                              # the host mode: the file's codes as they are
    _, codes = uadpcm.read_ua(img_path)
    if variant == "swap":
        codes = [c for i in range(0, len(codes) - 1, 2) for c in (codes[i + 1], codes[i])]
else:
    img = open(img_path, "rb").read()
    start = int.from_bytes(img[0x10 + 16 * track:0x13 + 16 * track], "big")
    print("track %d at 0x%06x" % (track, start))
    codes = []
    p = start
    while img[p] != 0x88:
        if variant == "swap":
            codes.append(img[p] & 15); codes.append(img[p] >> 4)
        else:
            codes.append(img[p] >> 4); codes.append(img[p] & 15)
        p += 1
if variant == "shift1":
    codes = codes[1:]
if variant.startswith("bits"):                              # bit permutation of every code, e.g. bits0123 = identity, bits3210 = reversed
    perm = [int(c) for c in variant[4:]]
    codes = [sum(((c >> perm[i]) & 1) << i for i in range(4)) for c in codes]
pred = np.array(uadpcm.decode(codes), dtype=np.int64)
s = (pred - 0x8000) >> vol                                 # the design: pred is offset binary (0x8000 = 0), the RTL's pred ^ 0x8000 read as signed, shifted by the volume
vv = (s + 0x8000) & 0xFFFF
exp = (vv >> 6) / 1024.0                                   # the 10 bits the PWM + sigma-delta average to
print("song: %d codes, %.1f s at %.1f Hz" % (len(codes), len(codes) / (1 / (32 * T_pwm)), 1 / (32 * T_pwm)))

# --- align by FFT cross-correlation
cap = duties(0.0)
a = cap - cap.mean(); b = exp - exp.mean()
N = 1 << int(np.ceil(np.log2(len(b) + len(a))))
xc = np.fft.irfft(np.fft.rfft(b, N) * np.conj(np.fft.rfft(a, N)), N)
L = len(a)
cb = np.concatenate(([0.0], np.cumsum(b * b)))
cs = np.concatenate(([0.0], np.cumsum(b)))
E = (cb[L:] - cb[:-L]) - (cs[L:] - cs[:-L]) ** 2 / L           # the song segment's energy about its own mean, per lag
span = xc[:len(b) - L + 1] / np.sqrt(np.maximum(E, 1e-9)) / np.sqrt(np.sum(a * a))   # Pearson correlation per lag
if near is not None:
    lim = int(near / (32 * T_pwm)); span = span[:lim]
lag = int(np.argmax(span))
print("alignment: Pearson %.4f at the best lag; the runner-up elsewhere %.4f" % (span[lag], np.sort(span)[-2] if len(span) > 1 else 0))
print("capture starts at song sample %d (%.2f s into the song)" % (lag, lag / (1 / (32 * T_pwm))))

# --- the window phase: the best of 32 PWM-period offsets
best = None
for k in range(32):
    cap = duties(k * T_pwm)
    ref = exp[lag:lag + n]
    m = min(len(cap), len(ref))
    c = np.corrcoef(cap[:m], ref[:m])[0, 1]
    err = (cap[:m] - ref[:m]) * 65536
    rms = np.sqrt(np.mean(err ** 2))
    if best is None or rms < best[0]:
        best = (rms, k, c, np.abs(err).max(), cap[:m], ref[:m])
rms, k, c, mx, cap, ref = best
print("best window phase %d/32: correlation %.5f, RMS error %.1f LSB16 (%.3f%% of full scale), max %.0f LSB16" % (k, c, rms, 100 * rms / 65536, mx))
print("capture mean duty %.4f, song mean %.4f; capture peak-to-peak %.3f, song %.3f" % (cap.mean(), ref.mean(), cap.max() - cap.min(), ref.max() - ref.min()))
if png:
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    fs = 1 / Ts
    i0 = 0; w = int(0.02 * fs)
    fig, ax = plt.subplots(2, 1, figsize=(11, 6), sharex=False)
    tt = np.arange(w) / fs * 1e3
    ax[0].plot(tt, ref[i0:i0 + w] * 65536 - 32768, lw=0.8, label="song, decoded from the flash image")
    ax[0].plot(tt, cap[i0:i0 + w] * 65536 - 32768, lw=0.8, alpha=0.7, label="PWM duty on uo[7] (Saleae, 125 MS/s), per 1024-clock window")
    ax[0].set_ylabel("16-bit sample"); ax[0].set_xlabel("ms"); ax[0].legend(loc="upper right", fontsize=8)
    ax[0].set_title("SpaceLove on the FPGA player at %.3f MHz: %.1f s into the song; correlation %.5f, RMS error %.1f LSB" % (clk / 1e6, lag / fs, c, rms))
    tt2 = np.arange(len(cap)) / fs
    ax[1].plot(tt2, (cap - ref) * 65536, lw=0.5)
    ax[1].set_ylabel("error, 16-bit LSB"); ax[1].set_xlabel("s of capture")
    fig.tight_layout(); fig.savefig(png, dpi=100)
    print("plot", png)

# --- amplitude: the least-squares gain of the capture against the expectation
ca = cap - cap.mean(); rb = ref - ref.mean()
g = float(np.dot(ca, rb) / np.dot(rb, rb))
print("gain capture/expected %.4f (1/%.1f of the expectation); RMS capture %.5f expected %.5f" % (g, 1 / g if g else 0, ca.std(), rb.std()))
