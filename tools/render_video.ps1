param(
  [Parameter(Mandatory=$true)][string]$ProjectDir,
  [string]$Background = "",            # imagem/video OU pasta com imagens (01.jpg, 02.png...)
  [ValidateSet("16:9","9:16")][string]$Aspect = "16:9",
  [switch]$BurnSubs,
  [string]$Audio = "",                 # default: work/audio/voz_norm.wav
  [string]$Srt = "",                   # default: work/captions/voz.srt
  [string]$OutName = "draft_render.mp4",
  [int]$Fps = 30,
  [int]$ImageDuration = 5              # segundos por imagem quando Background for pasta
)

$ErrorActionPreference = "Stop"
$root = Resolve-Path (Join-Path $PSScriptRoot "..")
$proj = Resolve-Path (Join-Path $root $ProjectDir)

if (-not $Audio) { $Audio = Join-Path $proj "work/audio/voz_norm.wav" }
if (-not $Srt)   { $Srt   = Join-Path $proj "work/captions/voz.srt" }
$outDir = Join-Path $proj "output"
$manifestsDir = Join-Path $proj "manifests"
New-Item -ItemType Directory -Force -Path $outDir,$manifestsDir | Out-Null
$out = Join-Path $outDir $OutName

if (-not (Test-Path $Audio)) { throw "Áudio não encontrado: $Audio" }

if ($Aspect -eq "16:9") { $W=1920; $H=1080 } else { $W=1080; $H=1920 }

# Resolve background
$bgArgs = @()
$bgIsDir = $false
if (-not $Background) {
  # fundo preto padrão
  $bgArgs = @("-f","lavfi","-i","color=c=black:s=${W}x${H}:r=$Fps")
} else {
  $bgPath = $Background
  if (-not (Test-Path $bgPath)) { $bgPath = Join-Path $proj $Background }
  if (-not (Test-Path $bgPath)) { throw "Background não encontrado: $Background" }
  $item = Get-Item $bgPath
  if ($item.PSIsContainer) {
    $bgIsDir = $true
    $imgs = Get-ChildItem $item.FullName -File | Where-Object { $_.Extension -match '\.(jpg|jpeg|png|webp)$' } | Sort-Object Name
    if ($imgs.Count -eq 0) { throw "Nenhuma imagem encontrada em $bgPath" }
    $listFile = Join-Path $proj "work/video_images.txt"
    New-Item -ItemType Directory -Force -Path (Split-Path $listFile) | Out-Null
    # duração igual por imagem (ajuste com -ImageDuration)
    $dur = $ImageDuration
    $lines = @()
    foreach ($img in $imgs) { $lines += "file '$($img.FullName.Replace("'","'\''"))'"; $lines += "duration $dur" }
    # repete última
    $last = $imgs[$imgs.Count-1].FullName.Replace("'","'\''")
    $lines += "file '$last'"
    $lines | Out-File -Encoding ascii $listFile
    $bgArgs = @("-f","concat","-safe","0","-i",$listFile)
  } elseif ($item.Extension -match '\.(mp4|mov|mkv|webm)$') {
    $bgArgs = @("-stream_loop","-1","-i",$item.FullName)
  } else {
    $bgArgs = @("-loop","1","-i",$item.FullName)
  }
}

# filtro de vídeo: escala/crop para aspecto + legenda opcional
$vf = "scale=${W}:${H}:force_original_aspect_ratio=decrease,pad=${W}:${H}:(ow-iw)/2:(oh-ih)/2,format=yuv420p"
if ($BurnSubs) {
  if (-not (Test-Path $Srt)) { throw "SRT não encontrado: $Srt" }
  # copia srt para caminho simples para evitar problemas de escape do filtro subtitles no Windows
  $safeSrt = Join-Path $proj "work/captions/subs.srt"
  Copy-Item $Srt $safeSrt -Force
  $srtEsc = $safeSrt.Replace('\\','/').Replace(':','\:').Replace("'","\'")
  $vf = "scale=${W}:${H}:force_original_aspect_ratio=decrease,pad=${W}:${H}:(ow-iw)/2:(oh-ih)/2,subtitles='$srtEsc':force_style='FontName=Arial,FontSize=42,Outline=2,Shadow=0,MarginV=50',format=yuv420p"
}

$cmd = @("ffmpeg","-y") + $bgArgs + @("-i",$Audio,"-vf",$vf,"-r",$Fps,"-c:v","libx264","-preset","medium","-crf","20","-c:a","aac","-b:a","192k","-shortest",$out)

Write-Host "== Renderizando =="
Write-Host ($cmd -join " ")
& $cmd[0] $cmd[1..($cmd.Count-1)]
if ($LASTEXITCODE -ne 0) { throw "ffmpeg falhou com código $LASTEXITCODE" }

# salva comando
($cmd -join " ") | Out-File -Encoding utf8 (Join-Path $manifestsDir "render_cmd.txt")
Write-Host "OK: $out"