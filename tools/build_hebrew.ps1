param(
    [Parameter(Mandatory=$true)][string]$FlutterSdk,
    [Parameter(Mandatory=$true)][string]$JavaHome,
    [Parameter(Mandatory=$true)][string]$AndroidSdk
)
$ErrorActionPreference = 'Stop'
$env:JAVA_HOME = $JavaHome
$env:ANDROID_HOME = $AndroidSdk
$env:CI = 'true'
$sourceRoot = Split-Path -Parent $PSScriptRoot
$flutter = Join-Path $FlutterSdk 'bin\flutter.bat'
Set-Location -LiteralPath $sourceRoot
# אין להפיק חבילת מסירה לא חתומה. המפתח והסיסמאות נשארים מקומיים.
if (-not (Test-Path -LiteralPath 'android\key.properties')) { throw 'Missing private signing configuration: android/key.properties' }
& $flutter pub get --enforce-lockfile
if ($LASTEXITCODE -ne 0) { throw 'Dependency resolution failed' }
& $flutter gen-l10n
if ($LASTEXITCODE -ne 0) { throw 'Localization generation failed' }
python 'tools\escape_generated_bidi.py'
if ($LASTEXITCODE -ne 0) { throw 'Localization source normalization failed' }
python 'tools\verify_hebrew.py'
if ($LASTEXITCODE -ne 0) { throw 'Localization verification failed' }
& $flutter analyze --no-pub
if ($LASTEXITCODE -ne 0) { throw 'Static analysis failed' }
# אותה חבילה מכילה ARM64 לטלפון ו־x86_64 לבדיקה באמולטור.
& $flutter build apk --release --no-pub --target-platform android-arm64,android-x64 --build-name 0.8.4-he.3 --build-number 36
if ($LASTEXITCODE -ne 0) { throw 'APK build failed' }
# Flutter עשוי ליצור שוב את הקוד בזמן הבנייה; משחזרים ייצוג גלוי לבדיקת המקור.
python 'tools\escape_generated_bidi.py'
if ($LASTEXITCODE -ne 0) { throw 'Final localization source normalization failed' }
