#!/usr/bin/env python3
"""Gera áudio TTS por bloco (B01..Bn) a partir de um roteiro.md.

Uso:
  python tools/tts_blocks.py --roteiro "projetos/.../input/roteiro.md" --outdir "projetos/.../work/tts" --voice pt-BR-AntonioNeural

Requer: pip install edge-tts
"""
from __future__ import annotations

import argparse
import asyncio
import json
import re
from dataclasses import dataclass, asdict
from pathlib import Path


@dataclass
class Block:
    id: str
    title: str
    narration: str


BLOCK_RE = re.compile(r"^##\s+(B\d{2})\b(?:\s*(.*))?$", re.MULTILINE)


def parse_blocks(md: str) -> list[Block]:
    matches = list(BLOCK_RE.finditer(md))
    blocks: list[Block] = []
    for i, m in enumerate(matches):
        block_id = m.group(1).strip()
        title = (m.group(2) or "").strip()
        start = m.end()
        end = matches[i + 1].start() if i + 1 < len(matches) else len(md)
        section = md[start:end]
        # Captura texto após **NARRAÇÃO:** até **VISUAL:** (ou próximo marcador)
        nar_match = re.search(
            r"\*\*NARRA[ÇC][AÃ]O:\*\*\s*(.*?)(?=\n\*\*VISUAL:\*\*|\n##\s+B\d{2}\b|\Z)",
            section,
            re.DOTALL | re.IGNORECASE,
        )
        if not nar_match:
            continue
        narration = nar_match.group(1).strip()
        # limpa quebras/espacos
        narration = re.sub(r"\s+", " ", narration).strip()
        if narration:
            blocks.append(Block(id=block_id, title=title, narration=narration))
    return blocks


async def synth_one(text: str, voice: str, rate: str, out: Path) -> None:
    import edge_tts

    communicate = edge_tts.Communicate(text=text, voice=voice, rate=rate)
    await communicate.save(str(out))


async def main_async(args: argparse.Namespace) -> int:
    roteiro = Path(args.roteiro)
    outdir = Path(args.outdir)
    outdir.mkdir(parents=True, exist_ok=True)

    md = roteiro.read_text(encoding="utf-8")
    blocks = parse_blocks(md)
    if not blocks:
        print("ERRO: nenhum bloco B01..Bn com NARRAÇÃO encontrado.")
        return 1

    manifest = {
        "roteiro": str(roteiro),
        "voice": args.voice,
        "rate": args.rate,
        "blocks": [],
    }

    for b in blocks:
        out = outdir / f"{b.id}.mp3"
        if out.exists() and not args.force:
            print(f"[skip] {b.id} já existe")
        else:
            print(f"[tts]  {b.id} ({len(b.narration)} chars) -> {out.name}")
            await synth_one(b.narration, args.voice, args.rate, out)
        manifest["blocks"].append({
            **asdict(b),
            "chars": len(b.narration),
            "file": str(out),
        })

    # lista para ffmpeg concat
    list_path = outdir / "list.txt"
    with list_path.open("w", encoding="utf-8", newline="\n") as f:
        for b in blocks:
            f.write(f"file '{b.id}.mp3'\n")

    manifest_path = outdir / "tts_manifest.json"
    manifest_path.write_text(json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8")

    print(f"OK: {len(blocks)} blocos. Manifest: {manifest_path}")
    print(f"Concat list: {list_path}")
    return 0


def main() -> int:
    p = argparse.ArgumentParser()
    p.add_argument("--roteiro", required=True, help="Caminho para roteiro.md")
    p.add_argument("--outdir", required=True, help="Pasta de saída dos mp3")
    p.add_argument("--voice", default="pt-BR-AntonioNeural", help="Voz edge-tts")
    p.add_argument("--rate", default="+0%", help="Velocidade (ex: +0%, -5%, +10%)")
    p.add_argument("--force", action="store_true", help="Regerar mesmo se existir")
    args = p.parse_args()
    return asyncio.run(main_async(args))


if __name__ == "__main__":
    raise SystemExit(main())
