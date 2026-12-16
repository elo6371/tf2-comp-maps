# verify-maps.ps1 — 按 manifest.json 校验本地 BSP（字节数 + SHA-256）
$root = $PSScriptRoot
$manifest = Get-Content (Join-Path $root 'manifest.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$bad = 0; $ok = 0
foreach ($m in $manifest.maps) {
    $p = Join-Path $root ($m.file -replace '/', '\')
    if (-not (Test-Path $p)) { Write-Output ('MISSING ' + $m.file); $bad++; continue }
    $f = Get-Item $p
    $h = (Get-FileHash $p -Algorithm SHA256).Hash.ToLower()
    if ($f.Length -eq $m.bytes -and $h -eq $m.sha256) { $ok++ } else { Write-Output ('MISMATCH ' + $m.file + ' size=' + $f.Length + '/' + $m.bytes); $bad++ }
}
Write-Output ("verified=$ok bad=$bad total=" + $manifest.maps.Count)
if ($bad -gt 0) { exit 1 }
