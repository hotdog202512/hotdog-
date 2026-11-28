param(
  [int]$Port = 4173,
  [switch]$NoBrowser
)

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$url = "http://127.0.0.1:$Port/index.html"
$pythonExe = "$env:LOCALAPPDATA\Python\bin\python.exe"

if (-not (Test-Path $pythonExe)) {
  $cmd = Get-Command python -ErrorAction SilentlyContinue
  if ($cmd) { $pythonExe = $cmd.Source }
}

if (-not $pythonExe -or -not (Test-Path $pythonExe)) {
  Write-Error "Python not found. Please install Python and retry."
  exit 1
}

$listening = Get-NetTCPConnection -LocalPort $Port -State Listen -ErrorAction SilentlyContinue
if ($listening) {
  Write-Host "Dev server already running: $url"
} else {
  Start-Process -FilePath $pythonExe -ArgumentList @(
    '-m', 'http.server', $Port,
    '--bind', '127.0.0.1',
    '--directory', $root
  ) -WindowStyle Hidden
  Start-Sleep -Milliseconds 800
  Write-Host "Dev server started: $url"
}

if (-not $NoBrowser) {
  Start-Process $url
}
