# Builds separate 64-bit (arm64-v8a) and 32-bit (armeabi-v7a) release APKs.
# Run once JDK 17 and minimal Android SDK CLI tools are installed.

$ErrorActionPreference = "Stop"

Write-Host "Building separate 64-bit and 32-bit Nova Store APKs..." -ForegroundColor Cyan

flutter build apk --release --split-per-abi --target-platform android-arm,android-arm64

$outDir = "build\app\outputs\flutter-apk"
$arm64 = Join-Path $outDir "app-arm64-v8a-release.apk"
$arm32 = Join-Path $outDir "app-armeabi-v7a-release.apk"

Write-Host ""
if (Test-Path $arm64) {
    $size64 = [math]::Round((Get-Item $arm64).Length / 1MB, 2)
    Write-Host "64-bit (arm64-v8a):  $arm64 ($size64 MB)" -ForegroundColor Green
}
if (Test-Path $arm32) {
    $size32 = [math]::Round((Get-Item $arm32).Length / 1MB, 2)
    Write-Host "32-bit (armeabi-v7a): $arm32 ($size32 MB)" -ForegroundColor Green
}
