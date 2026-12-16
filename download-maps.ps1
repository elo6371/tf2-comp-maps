# download-maps.ps1 — 下载 TF2 竞技地图到 maps/ 与 legacy/（Windows PowerShell）
# 用法: powershell -ExecutionPolicy Bypass -File .\download-maps.ps1 [-Force]
param([switch]$Force)
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$manifestPath = Join-Path $root 'manifest.json'
if (-not (Test-Path $manifestPath)) { throw "manifest.json not found in $root" }
$manifest = Get-Content $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
$sources = @('https://dl.serveme.tf/maps/', 'https://fastdl.serveme.tf/maps/')
New-Item -ItemType Directory -Force -Path (Join-Path $root 'maps') | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $root 'legacy') | Out-Null
$failed = @()
foreach ($m in $manifest.maps) {
    $dest = Join-Path $root ($m.file -replace '/', '\')
    $dir = Split-Path -Parent $dest
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
    if (-not $Force -and (Test-Path $dest)) {
        $f = Get-Item $dest
        if ($f.Length -eq $m.bytes -and (Get-FileHash $dest -Algorithm SHA256).Hash.ToLower() -eq $m.sha256) { Write-Output ("OK   " + $m.name); continue }
    }
    $ok = $false
    foreach ($src in $sources) {
        $url = $src + $m.name + '.bsp'
        & curl.exe -sS -L --retry 3 --retry-delay 2 --max-time 600 -A 'Mozilla/5.0' -o $dest $url
        if ($LASTEXITCODE -eq 0 -and (Test-Path $dest)) {
            $f = Get-Item $dest
            if ($f.Length -eq $m.bytes -and (Get-FileHash $dest -Algorithm SHA256).Hash.ToLower() -eq $m.sha256) {
                Write-Output ("GET  " + $m.name + ' <- ' + $src); $ok = $true; break
            }
        }
    }
    if (-not $ok) { $failed += $m.name; Write-Output ("FAIL " + $m.name) }
}
if ($failed.Count -gt 0) { Write-Output ('FAILED: ' + ($failed -join ', ')); exit 1 }
Write-Output ('ALL DONE: ' + $manifest.maps.Count + ' maps verified')
