[CmdletBinding()]
param(
  [string]$Destination = (Join-Path (Get-Location) "HEXCORE-JB")
)
$ErrorActionPreference = "Stop"
$RepoZip = "https://codeload.github.com/hit2345/Peabl/zip/refs/heads/main"
$Temp = Join-Path $env:TEMP ("hexcore-peabl-" + [guid]::NewGuid().ToString("N"))
$Zip = Join-Path $Temp "upstream.zip"
$Extract = Join-Path $Temp "extract"
$Expected = @(
 "README.md","START_HEN_1402_EXPERIMENTAL.bat","START_HEN_1404.bat",
 "afterglow-g.js","akatsuki.png","core.js","go-s.html","go.html",
 "hen1402_184.bin","hen1404.bin","index.html","int64.js","jb-g.js",
 "launch.html","launch.js","logo.png","matrix.js","mem.js","patchset.bin",
 "ps4_offsets.js","server.py","sp_hx_krw.js","sp_hx_tables.js","style.css"
)
try {
  New-Item -ItemType Directory -Force -Path $Temp,$Extract | Out-Null
  Write-Host "Downloading upstream PS4 14.04 project..."
  Invoke-WebRequest -Uri $RepoZip -OutFile $Zip
  Expand-Archive -LiteralPath $Zip -DestinationPath $Extract -Force
  $Root = Get-ChildItem -LiteralPath $Extract -Directory | Select-Object -First 1
  if (-not $Root) { throw "Archive extraction did not produce a repository directory." }

  $Missing = @($Expected | Where-Object { -not (Test-Path (Join-Path $Root.FullName $_)) })
  if ($Missing.Count -gt 0) {
    throw ("Upstream archive is missing expected files: " + ($Missing -join ", "))
  }

  New-Item -ItemType Directory -Force -Path $Destination | Out-Null
  $DestFull = (Resolve-Path $Destination).Path
  $Original = Join-Path $DestFull "upstream-original"
  if (Test-Path $Original) { Remove-Item -LiteralPath $Original -Recurse -Force }
  Copy-Item -LiteralPath $Root.FullName -Destination $Original -Recurse

  # Preserve the user's prior HEXCORE browser UI before placing upstream runtime files.
  $UiBackup = Join-Path $DestFull "hexcore-ui-backup"
  if (Test-Path $UiBackup) { Remove-Item -LiteralPath $UiBackup -Recurse -Force }
  $LocalUi = Join-Path $PSScriptRoot ".."
  foreach ($Name in @("index.html","README.txt","assets")) {
    $Candidate = Join-Path $LocalUi $Name
    if (Test-Path $Candidate) { Copy-Item -LiteralPath $Candidate -Destination $UiBackup -Recurse -Force }
  }

  # Install an unmodified working copy of all upstream files at project root.
  Get-ChildItem -LiteralPath $Root.FullName -Force | ForEach-Object {
    Copy-Item -LiteralPath $_.FullName -Destination $DestFull -Recurse -Force
  }

  # Install branding assets and inject only references; original exploit JS stays untouched.
  $Assets = Join-Path $DestFull "assets"
  New-Item -ItemType Directory -Force -Path $Assets | Out-Null
  Copy-Item -LiteralPath (Join-Path $LocalUi "assets\hexcore-brand.css") -Destination $Assets -Force
  Copy-Item -LiteralPath (Join-Path $LocalUi "assets\hexcore-brand.js") -Destination $Assets -Force

  $Index = Join-Path $DestFull "index.html"
  $Html = Get-Content -LiteralPath $Index -Raw
  if ($Html -notmatch 'hexcore-brand\.css') {
    $Html = $Html -replace '(?i)</head>', '<link rel="stylesheet" href="assets/hexcore-brand.css"></head>'
  }
  if ($Html -notmatch 'hexcore-brand\.js') {
    $Html = $Html -replace '(?i)</body>', '<script src="assets/hexcore-brand.js"></script></body>'
  }
  Set-Content -LiteralPath $Index -Value $Html -Encoding UTF8

  @"
HEXCORE JB — source port result
===============================
Upstream: https://github.com/hit2345/Peabl
Original upstream files are preserved in ./upstream-original/
Working upstream runtime files are at the project root.
The prior HEXCORE browser UI is backed up in ./hexcore-ui-backup/
Branding is added as assets/hexcore-brand.css and assets/hexcore-brand.js.
The exploit JavaScript and payload binaries are not rewritten by this script.
GoldHEN is NOT bundled and 14.04 GoldHEN support is NOT asserted.
The upstream README marks later kernel stages as in progress/pending.
No real PS4 execution test is performed by this script.
"@ | Set-Content -LiteralPath (Join-Path $DestFull "HEXCORE-PORT-REPORT.txt") -Encoding UTF8

  Write-Host ""
  Write-Host "HEXCORE source files installed successfully."
  Write-Host "Destination: $DestFull"
  Write-Host "Original source backup: $Original"
  Write-Host "Review README.md and HEXCORE-PORT-REPORT.txt before use."
}
finally {
  if (Test-Path $Temp) { Remove-Item -LiteralPath $Temp -Recurse -Force -ErrorAction SilentlyContinue }
}
