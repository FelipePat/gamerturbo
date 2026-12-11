param(
  [Parameter(Mandatory=$true)][string]$ProjectDir, # ex: projetos/2026-12-11_dieselgate-vw-software-emissoes
  [string]$Voice = "pt-BR-AntonioNeural",
  [string]$Rate = "+0%",
  [string]$WhisperModel = "small"
)

$ErrorActionPreference = "Stop"

$root = Resolve-Path (Join-Path $PSScriptRoot "..")
$proj = Resolve-Path (Join-Path $root $ProjectDir)
$roteiro = Join-Path $proj "input/roteiro.md"
$ttsDir = Join-Path $proj "work/tts"
$audioDir = Join-Path $proj "work/audio"
$captionsDir = Join-Path $proj "work/captions"
$manifestsDir = Join-Path $proj "manifests"

New-Item -ItemType Directory -Force -Path $ttsDir,$audioDir,$captionsDir,$manifestsDir | Out-Null

Write-Host "== 1/4 TTS por bloco =="
python (Join-Path $root "tools/tts_blocks.py") --roteiro $roteiro --outdir $ttsDir --voice $Voice --rate $Rate

Write-Host "== 2/4 Concatenar áudio =="
$raw = Join-Path $audioDir "voz_raw.mp3"
$norm = Join-Path $audioDir "voz_norm.wav"
ffmpeg -y -f concat -safe 0 -i (Join-Path $ttsDir "list.txt") -c copy $raw

Write-Host "== 3/4 Normalizar loudness =="
ffmpeg -y -i $raw -af loudnorm -ar 48000 -ac 2 $norm

Write-Host "== 4/4 Legendas (faster-whisper) =="
python (Join-Path $root "tools/make_srt.py") --audio $norm --outdir $captionsDir --model $WhisperModel --language pt

"ffmpeg -y -f concat -safe 0 -i `"$ttsDir/list.txt`" -c copy `"$raw`"" | Out-File -Encoding utf8 (Join-Path $manifestsDir "ffmpeg_cmd.txt")
"ffmpeg -y -i `"$raw`" -af loudnorm -ar 48000 -ac 2 `"$norm`"" | Out-File -Append -Encoding utf8 (Join-Path $manifestsDir "ffmpeg_cmd.txt")

Write-Host "OK. Áudio: $norm"
Write-Host "SRT: $(Join-Path $captionsDir 'voz.srt')"