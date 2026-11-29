param(
  [switch]$Android,
  [switch]$IOS
)

$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

function Write-Step($msg) { Write-Host "`n== $msg" -ForegroundColor Cyan }

$localJdk = Get-ChildItem '.tools\jdk17' -Directory -ErrorAction SilentlyContinue | Select-Object -First 1
if ($localJdk) {
  $env:JAVA_HOME = $localJdk.FullName
  Write-Host "Using JDK: $env:JAVA_HOME" -ForegroundColor DarkGray
}
$sdk = 'C:\Users\46166\AppData\Local\Android\Sdk'
if (Test-Path $sdk) {
  $env:ANDROID_HOME = $sdk
  $env:ANDROID_SDK_ROOT = $sdk
}

Write-Step '1/4 Install dependencies'
npm install

Write-Step '2/4 Generate icons and sync web assets'
npm run prepare:web

Write-Step '3/4 Prepare native projects'
if (-not (Test-Path 'android')) { npx cap add android }
if (-not (Test-Path 'ios')) { npx cap add ios }
npx cap sync

foreach ($f in @('android\app\capacitor.build.gradle', 'node_modules\@capacitor\android\capacitor\build.gradle')) {
  if (Test-Path $f) {
    $txt = Get-Content $f -Raw
    $txt = $txt -replace 'JavaVersion\.VERSION_21', 'JavaVersion.VERSION_17'
    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText((Join-Path $PSScriptRoot $f), $txt, $utf8NoBom)
  }
}

Write-Step '4/4 Build status'
if ($Android) {
  if ($env:JAVA_HOME -and (Test-Path "$env:JAVA_HOME\bin\java.exe")) {
    Push-Location android
    .\gradlew.bat assembleDebug --no-daemon
    Pop-Location
    Write-Host 'Android Debug APK: android\app\build\outputs\apk\debug\app-debug.apk' -ForegroundColor Green
  } else {
    Write-Host 'No usable JDK found. Install JDK 17 and retry.' -ForegroundColor Yellow
  }
}
if ($IOS) {
  if ($IsMacOS) {
    npx cap open ios
  } else {
    Write-Host 'iOS build needs macOS + Xcode. iOS project generated; open it on a Mac with: npx cap open ios' -ForegroundColor Yellow
  }
}

Write-Host "`nDone. Android Studio: npx cap open android" -ForegroundColor Green
