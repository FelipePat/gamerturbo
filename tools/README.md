# Tools — pipeline de áudio/legenda (custo zero)

Scripts para transformar `roteiro.md` (blocos B01..Bn) em narração + SRT.

## Pré-requisitos (uma vez)
- Python 3.11+
- FFmpeg no PATH
- Dependências Python:

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r tools/requirements.txt
```

> Se não quiser instalar Whisper local agora, pule a etapa 4 e gere legendas pelo CapCut (exportar SRT).

## Uso rápido (projeto Dieselgate)

```powershell
# na raiz do repo
powershell -ExecutionPolicy Bypass -File tools/build_audio.ps1 -ProjectDir "projetos/2026-12-11_dieselgate-vw-software-emissoes" -Voice "pt-BR-AntonioNeural" -Rate "+0%" -WhisperModel "small"
```

O script executa:
1. `tts_blocks.py` — lê `input/roteiro.md`, extrai `**NARRAÇÃO:**` de cada bloco Bxx e gera `work/tts/Bxx.mp3` + `list.txt` + `tts_manifest.json`
2. FFmpeg concat — junta em `work/audio/voz_raw.mp3`
3. FFmpeg loudnorm — normaliza em `work/audio/voz_norm.wav`
4. `make_srt.py` — transcreve com faster-whisper e gera `work/captions/voz.srt/.vtt/.txt`

## Uso manual (passo a passo)

```powershell
# 1) TTS por bloco
python tools/tts_blocks.py --roteiro "projetos/2026-12-11_dieselgate-vw-software-emissoes/input/roteiro.md" --outdir "projetos/2026-12-11_dieselgate-vw-software-emissoes/work/tts" --voice pt-BR-AntonioNeural

# 2) Concatenar
ffmpeg -y -f concat -safe 0 -i "projetos/2026-12-11_dieselgate-vw-software-emissoes/work/tts/list.txt" -c copy "projetos/2026-12-11_dieselgate-vw-software-emissoes/work/audio/voz_raw.mp3"

# 3) Normalizar
ffmpeg -y -i "projetos/2026-12-11_dieselgate-vw-software-emissoes/work/audio/voz_raw.mp3" -af loudnorm -ar 48000 -ac 2 "projetos/2026-12-11_dieselgate-vw-software-emissoes/work/audio/voz_norm.wav"

# 4) Legenda (Whisper)
python tools/make_srt.py --audio "projetos/2026-12-11_dieselgate-vw-software-emissoes/work/audio/voz_norm.wav" --outdir "projetos/2026-12-11_dieselgate-vw-software-emissoes/work/captions" --model small --language pt
```

## Vozes PT-BR (edge-tts)
Listar vozes:
```powershell
edge-tts --list-voices | Select-String "pt-BR"
```
Opções comuns: `pt-BR-AntonioNeural` (masc), `pt-BR-FranciscaNeural` (fem).

## Render de vídeo (draft/final simples)

Quando tiver o áudio pronto e pelo menos um fundo (imagem, vídeo ou pasta de imagens), gere um MP4:

```powershell
# Draft com fundo preto + legenda queimada (16:9)
powershell -ExecutionPolicy Bypass -File tools/render_video.ps1 -ProjectDir "projetos/2026-12-11_dieselgate-vw-software-emissoes" -BurnSubs

# Com imagem de capa/fundo
powershell -ExecutionPolicy Bypass -File tools/render_video.ps1 -ProjectDir "projetos/2026-12-11_dieselgate-vw-software-emissoes" -Background "input/assets/capa.png" -BurnSubs

# Com pasta de imagens (slideshow, 6s por imagem)
powershell -ExecutionPolicy Bypass -File tools/render_video.ps1 -ProjectDir "projetos/2026-12-11_dieselgate-vw-software-emissoes" -Background "input/assets/slides" -ImageDuration 6 -BurnSubs

# Formato Shorts (9:16)
powershell -ExecutionPolicy Bypass -File tools/render_video.ps1 -ProjectDir "projetos/2026-12-11_dieselgate-vw-software-emissoes" -Background "input/assets/capa_vertical.png" -Aspect "9:16" -BurnSubs -OutName "short_draft.mp4"
```

Saída: `projetos/<projeto>/output/draft_render.mp4` (ou `-OutName`). O comando FFmpeg fica salvo em `manifests/render_cmd.txt`.

> Para edição fina (cortes, B-roll, zoom, diagramas animados), use o CapCut/DaVinci com `voz_norm.wav` + `voz.srt`; o render por script é ótimo para draft rápido.

## Observações
- O parser do `tts_blocks.py` espera o formato do template: `## B01 ...` e linha `**NARRAÇÃO:** ...` seguida de `**VISUAL:**`.
- Se mudar só um bloco do roteiro, gere de novo com `--force` (ou apague o mp3 do bloco para regerar só ele).
- `voz_norm.wav` é o áudio recomendado para editar; `voz.srt` para legenda.
- No Windows, o filtro `subtitles` do FFmpeg é sensível a caminho; o `render_video.ps1` copia o SRT para `work/captions/subs.srt` para evitar erro de escape.