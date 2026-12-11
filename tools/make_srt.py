#!/usr/bin/env python3
"""Transcreve áudio com faster-whisper e gera SRT/VTT.

Uso:
  python tools/make_srt.py --audio "projetos/.../work/audio/voz_norm.wav" --outdir "projetos/.../work/captions" --model small --language pt

Requer: pip install faster-whisper
"""
from __future__ import annotations

import argparse
from pathlib import Path


def format_ts(seconds: float) -> str:
    ms = int(round(seconds * 1000))
    h, ms = divmod(ms, 3600_000)
    m, ms = divmod(ms, 60_000)
    s, ms = divmod(ms, 1000)
    return f"{h:02d}:{m:02d}:{s:02d},{ms:03d}"


def format_ts_vtt(seconds: float) -> str:
    return format_ts(seconds).replace(",", ".")


def main() -> int:
    p = argparse.ArgumentParser()
    p.add_argument("--audio", required=True)
    p.add_argument("--outdir", required=True)
    p.add_argument("--model", default="small")
    p.add_argument("--language", default="pt")
    p.add_argument("--device", default="auto", help="auto|cpu|cuda")
    p.add_argument("--compute-type", default="int8", help="int8, float16, etc")
    args = p.parse_args()

    from faster_whisper import WhisperModel

    outdir = Path(args.outdir)
    outdir.mkdir(parents=True, exist_ok=True)
    audio = Path(args.audio)

    model = WhisperModel(args.model, device=args.device, compute_type=args.compute_type)
    segments, info = model.transcribe(str(audio), language=args.language, vad_filter=True)

    srt_path = outdir / "voz.srt"
    vtt_path = outdir / "voz.vtt"
    txt_path = outdir / "voz.txt"

    segs = list(segments)
    with srt_path.open("w", encoding="utf-8") as srt, \
         vtt_path.open("w", encoding="utf-8") as vtt, \
         txt_path.open("w", encoding="utf-8") as txt:
        vtt.write("WEBVTT\n\n")
        for i, seg in enumerate(segs, start=1):
            text = seg.text.strip()
            srt.write(f"{i}\n{format_ts(seg.start)} --> {format_ts(seg.end)}\n{text}\n\n")
            vtt.write(f"{format_ts_vtt(seg.start)} --> {format_ts_vtt(seg.end)}\n{text}\n\n")
            txt.write(text + "\n")

    print(f"Idioma: {info.language} (p={info.language_probability:.2f})")
    print(f"Segmentos: {len(segs)}")
    print(f"Gerado: {srt_path}")
    print(f"Gerado: {vtt_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
