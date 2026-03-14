$models = @(
    "2d106det.onnx",
    "79999_iter.pth",
    "codeformer_fp16.onnx",
    "det_10g.onnx",
    "epoch_16_best.ckpt",
    "faceparser_fp16.onnx",
    "GFPGANv1.4.onnx",
    "GPEN-BFR-256.onnx",
    "GPEN-BFR-512.onnx",
    "inswapper_128.fp16.onnx",
    "occluder.onnx",
    "rd64-uni-refined.pth",
    "res50.onnx",
    "scrfd_2.5g_bnkps.onnx",
    "w600k_r50.onnx",
    "yoloface_8n.onnx"
)

$base = "https://github.com/Hillobar/Rope/releases/download/Sapphire/"
$dest = Join-Path $PSScriptRoot "models"

if (-not (Test-Path $dest)) { New-Item -ItemType Directory -Path $dest | Out-Null }

$total = $models.Count
$i = 0
foreach ($model in $models) {
    $i++
    $out = Join-Path $dest $model
    if (Test-Path $out) {
        Write-Host "[$i/$total] SKIP (already exists): $model"
        continue
    }
    Write-Host "[$i/$total] Downloading: $model ..."
    Invoke-WebRequest -Uri "$base$model" -OutFile $out -UseBasicParsing
    $sizeMB = [math]::Round((Get-Item $out).Length / 1MB, 1)
    Write-Host "[$i/$total] Done: $model ($sizeMB MB)"
}

Write-Host ""
Write-Host "All done! Models saved to: $dest"
