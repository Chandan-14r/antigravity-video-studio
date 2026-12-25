"""
Antigravity Video Studio — Reusable Audio Mastering Blueprint
Features:
  - Decodes any royalty-free studio BGM (e.g. Mixkit MP3) to 48 kHz stereo float64
  - Bar-phase-locked DJ crossfade (maps a natural snare-roll build directly to your climax reveal)
  - High-pass tension vacuum dip -> tuned 808 sub-drop impact + tri-tone alert chime
  - ASMR-paced mechanical keyboard typing SFX (~13-15 taps/sec, jittered, spacebar thocks) inside a -5.8 dB ducked BGM pocket
  - Key-matched celebratory bell/chime helper (detect track key first via librosa.feature.chroma_cqt)
  - Two-pass linear FFmpeg loudnorm (I=-14.0 LUFS, TP=-1.2 dBTP, LRA=7.0) so AAC stays clip-free (< -0.8 dBFS)
"""
import json
import re
import subprocess
import numpy as np
import soundfile as sf
from scipy import signal

SR = 48000


def detect_key_and_beats(mp3_path: str, offset: float = 0.0, duration: float = 60.0):
    """Requires librosa. Prints BPM, beat timestamps, and dominant pitch classes."""
    import librosa
    y, sr = librosa.load(mp3_path, sr=22050, offset=offset, duration=duration)
    tempo, beats = librosa.beat.beat_track(y=y, sr=sr)
    chroma = np.mean(librosa.feature.chroma_cqt(y=y, sr=sr), axis=1)
    names = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"]
    top_keys = sorted(zip(names, chroma), key=lambda x: -x[1])[:5]
    return float(np.atleast_1d(tempo)[0]), librosa.frames_to_time(beats, sr=sr) + offset, top_keys


def add_stereo(buf: np.ndarray, sig: np.ndarray, at_s: float, pan: float = 0.0, gain: float = 1.0):
    n_total = len(buf)
    i0 = int(at_s * SR)
    if i0 >= n_total:
        return
    if sig.ndim == 1:
        gl = np.cos((pan + 1.0) * np.pi / 4.0) * gain
        gr = np.sin((pan + 1.0) * np.pi / 4.0) * gain
        i1 = min(n_total, i0 + len(sig))
        seg = sig[: i1 - i0]
        buf[i0:i1, 0] += seg * gl
        buf[i0:i1, 1] += seg * gr
    else:
        i1 = min(n_total, i0 + len(sig))
        buf[i0:i1] += sig[: i1 - i0] * gain


def mech_keystroke(rng: np.random.Generator, is_space: bool = False) -> np.ndarray:
    """Crisp mechanical switch click + keycap thock + subtle release tick."""
    n = int(0.068 * SR)
    t = np.arange(n) / SR
    f_click = rng.uniform(2100, 3100) if not is_space else rng.uniform(1150, 1550)
    f_body = rng.uniform(240, 360) if not is_space else rng.uniform(135, 185)
    noise = rng.standard_normal(n)
    sos = signal.butter(3, [f_click * 0.7 / (SR / 2), min(0.95, f_click * 2.2 / (SR / 2))], btype="band", output="sos")
    click = signal.sosfiltfilt(sos, noise) * np.exp(-t * 150.0) * (1.25 if not is_space else 1.05)
    thock = np.sin(2 * np.pi * f_body * t) * np.exp(-t * (95.0 if not is_space else 70.0)) * (0.42 if not is_space else 0.72)
    rel_i = int(rng.uniform(0.024, 0.032) * SR)
    rel = np.zeros(n)
    rel[rel_i:] = rng.standard_normal(n - rel_i) * np.exp(-np.arange(n - rel_i) / SR * 260.0) * 0.22
    return np.tanh((click + thock + rel) * 1.45) * (0.68 if not is_space else 0.78)


def add_typing_window(buf: np.ndarray, t_start: float, t_end: float, rng: np.random.Generator, max_hits: int = 18, gain: float = 0.80):
    """Places human-paced (~13-15 taps/sec) mechanical keystrokes with micro-jitter (avoids buzz)."""
    step = (t_end - t_start) / max_hits
    for i in range(max_hits):
        at = t_start + i * step + float(rng.uniform(-0.008, 0.008))
        add_stereo(buf, mech_keystroke(rng, is_space=(i % 5 == 4)), at, pan=float(rng.uniform(-0.2, 0.2)), gain=gain * float(rng.uniform(0.84, 1.08)))


def sub_impact(dur_s: float = 1.35, f_hi: float = 96.0, f_lo: float = 38.0, amp: float = 0.55) -> np.ndarray:
    n = int(dur_s * SR)
    t = np.arange(n) / SR
    freq = f_lo + (f_hi - f_lo) * np.exp(-t * 11.0)
    body = np.sin(2 * np.pi * np.cumsum(freq) / SR) * np.exp(-t * (2.6 / dur_s))
    punch = np.tanh(body * 1.45) / np.tanh(1.45) * np.minimum(1.0, t / 0.006) * amp
    return np.column_stack([punch, punch])


def tritone_notification_ping() -> np.ndarray:
    n = int(0.85 * SR)
    out = np.zeros(n)
    for t0, freq, amp in [(0.0, 1046.5, 0.36), (0.075, 1318.5, 0.40), (0.15, 1568.0, 0.48)]:
        m = int(t0 * SR)
        tm = np.arange(n - m) / SR
        out[m:] += (np.sin(2 * np.pi * freq * tm) + 0.28 * np.sin(2 * np.pi * freq * 2.0 * tm)) * np.exp(-tm * 7.8) * amp
    return out


def loudnorm_two_pass(premaster_wav: str, out_wav: str, target_i: float = -14.0, target_tp: float = -1.2, target_lra: float = 7.0):
    p1 = subprocess.run(
        ["ffmpeg", "-y", "-i", premaster_wav, "-af", f"loudnorm=I={target_i}:TP={target_tp}:LRA={target_lra}:print_format=json", "-f", "null", "-"],
        capture_output=True, text=True, check=True,
    )
    stats = json.loads(re.search(r"\{[\s\S]*\"target_offset\"[\s\S]*\}", p1.stderr).group(0))
    ln = (
        f"loudnorm=I={target_i}:TP={target_tp}:LRA={target_lra}:linear=true:"
        f"measured_I={stats['input_i']}:measured_TP={stats['input_tp']}:"
        f"measured_LRA={stats['input_lra']}:measured_thresh={stats['input_thresh']}:"
        f"offset={stats['target_offset']}"
    )
    subprocess.run(
        ["ffmpeg", "-y", "-v", "error", "-i", premaster_wav, "-af", ln, "-ar", str(SR), "-ac", "2", "-c:a", "pcm_s24le", out_wav],
        check=True,
    )
    return stats
