import math
import os
import random
import struct
import wave

OUT = "/workspace/jogo-runner/godot/audio"
os.makedirs(OUT, exist_ok=True)
SR = 22050


def save_wav(name, samples):
    path = os.path.join(OUT, name)
    with wave.open(path, "w") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(SR)
        data = bytearray()
        for s in samples:
            v = max(-1.0, min(1.0, s))
            data.extend(struct.pack("<h", int(v * 32767)))
        w.writeframes(bytes(data))
    print(f"Saved {name} ({os.path.getsize(path)} bytes)")


def gen_coin():
    # Crisp two-note golden chime (B5 -> E6)
    dur = 0.24
    n = int(SR * dur)
    out = []
    for i in range(n):
        t = i / SR
        f = 987.77 if t < 0.08 else 1318.51
        env = math.exp(-t * 14.0)
        s = (math.sin(2 * math.pi * f * t) * 0.7 + math.sin(4 * math.pi * f * t) * 0.25) * env * 0.55
        out.append(s)
    save_wav("coin.wav", out)


def gen_jump():
    # Bouncy rising pitch chirp
    dur = 0.20
    n = int(SR * dur)
    out = []
    phase = 0.0
    for i in range(n):
        t = i / SR
        f = 260.0 + 520.0 * (t / dur) ** 0.7
        phase += 2 * math.pi * f / SR
        env = math.sin(math.pi * (t / dur)) ** 0.5 * math.exp(-t * 5.0)
        out.append(math.sin(phase) * env * 0.5)
    save_wav("jump.wav", out)


def gen_slide():
    # Quick leafy whoosh
    dur = 0.22
    n = int(SR * dur)
    out = []
    lp = 0.0
    for i in range(n):
        t = i / SR
        noise = random.uniform(-1.0, 1.0)
        alpha = 0.18 * (1.0 - t / dur) + 0.04
        lp = lp + alpha * (noise - lp)
        env = math.sin(math.pi * (t / dur))
        out.append(lp * env * 0.65)
    save_wav("slide.wav", out)


def gen_splash():
    # Muddy puddle splash
    dur = 0.26
    n = int(SR * dur)
    out = []
    lp = 0.0
    for i in range(n):
        t = i / SR
        noise = random.uniform(-1.0, 1.0)
        lp = lp + 0.12 * (noise - lp)
        bloop = math.sin(2 * math.pi * (160 - 90 * t / dur) * t) * 0.45
        env = math.exp(-t * 10.0)
        out.append((lp * 0.6 + bloop) * env * 0.6)
    save_wav("splash.wav", out)


def gen_hit():
    # Cartoon bonk/thud
    dur = 0.30
    n = int(SR * dur)
    out = []
    phase = 0.0
    for i in range(n):
        t = i / SR
        f = 190.0 * math.exp(-t * 8.0) + 55.0
        phase += 2 * math.pi * f / SR
        noise = random.uniform(-1.0, 1.0) * math.exp(-t * 25.0) * 0.35
        env = math.exp(-t * 9.0)
        out.append((math.sin(phase) * 0.75 + noise) * env * 0.65)
    save_wav("hit.wav", out)


def gen_win():
    # Cheerful ascending victory fanfare (C5 E5 G5 C6)
    notes = [(523.25, 0.00, 0.14), (659.25, 0.11, 0.14), (783.99, 0.22, 0.14), (1046.50, 0.33, 0.42)]
    dur = 0.78
    n = int(SR * dur)
    out = [0.0] * n
    for freq, start, ndur in notes:
        i0 = int(start * SR)
        i1 = min(n, int((start + ndur) * SR))
        for i in range(i0, i1):
            t = (i - i0) / SR
            env = math.exp(-t * 6.0) * min(1.0, t * 80.0)
            s = (math.sin(2 * math.pi * freq * t) * 0.7 + math.sin(4 * math.pi * freq * t) * 0.2) * env * 0.45
            out[i] += s
    save_wav("win.wav", out)


def gen_button():
    dur = 0.08
    n = int(SR * dur)
    out = []
    for i in range(n):
        t = i / SR
        env = math.exp(-t * 40.0)
        out.append(math.sin(2 * math.pi * 660.0 * t) * env * 0.38)
    save_wav("button.wav", out)


def gen_bgm():
    # Upbeat 6.4s looping tropical marimba/kalimba melody (16th notes @ 125 BPM -> 0.12s step, 53 steps? Use 32 eighth notes @ 0.2s = 6.4s)
    step = 0.20
    # C major / pentatonic cheerful Brazilian park vibe
    melody = [
        523.25, 659.25, 783.99, 659.25, 880.00, 783.99, 659.25, 587.33,
        523.25, 587.33, 659.25, 783.99, 659.25, 0.0,    587.33, 0.0,
        523.25, 659.25, 783.99, 880.00, 1046.5, 880.00, 783.99, 659.25,
        587.33, 659.25, 783.99, 587.33, 523.25, 0.0,    392.00, 0.0,
    ]
    bass = [
        130.81, 0.0, 196.00, 0.0, 174.61, 0.0, 196.00, 0.0,
        130.81, 0.0, 196.00, 0.0, 146.83, 0.0, 196.00, 0.0,
        130.81, 0.0, 196.00, 0.0, 174.61, 0.0, 220.00, 0.0,
        146.83, 0.0, 196.00, 0.0, 130.81, 0.0, 196.00, 0.0,
    ]
    total_dur = len(melody) * step
    n = int(SR * total_dur)
    out = [0.0] * n
    for idx in range(len(melody)):
        i0 = int(idx * step * SR)
        # Marimba note
        mf = melody[idx]
        if mf > 0:
            i1 = min(n, i0 + int(0.32 * SR))
            for i in range(i0, i1):
                t = (i - i0) / SR
                env = math.exp(-t * 11.0) * min(1.0, t * 140.0)
                out[i] += (math.sin(2 * math.pi * mf * t) * 0.75 + math.sin(6 * math.pi * mf * t) * 0.12) * env * 0.16
        # Warm soft bass
        bf = bass[idx]
        if bf > 0:
            i1 = min(n, i0 + int(0.36 * SR))
            for i in range(i0, i1):
                t = (i - i0) / SR
                env = math.exp(-t * 7.5) * min(1.0, t * 90.0)
                out[i] += math.sin(2 * math.pi * bf * t) * env * 0.14
    save_wav("bgm.wav", out)


if __name__ == "__main__":
    gen_coin()
    gen_jump()
    gen_slide()
    gen_splash()
    gen_hit()
    gen_win()
    gen_button()
    gen_bgm()
    print("AUDIO COMPLETE!")
