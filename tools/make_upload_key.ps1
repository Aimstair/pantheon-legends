# Creates the Android upload keystore (C8 §4) and app/android/key.properties.
# Run it yourself in a PowerShell window: it asks for the password, so no one else sees it.
#   powershell -ExecutionPolicy Bypass -File tools\make_upload_key.ps1
# The keystore stays outside the repo; key.properties is git-ignored. Back both up in a password manager.

$ErrorActionPreference = 'Stop'
$keyDir   = 'C:\keys'
$keystore = Join-Path $keyDir 'pantheon-upload.jks'
$props    = Join-Path $PSScriptRoot '..\app\android\key.properties'

if (Test-Path $keystore) { throw "$keystore already exists. Not overwriting it." }
New-Item -ItemType Directory -Force $keyDir | Out-Null

$secure  = Read-Host 'Choose a keystore password (6+ characters)' -AsSecureString
$confirm = Read-Host 'Type it again' -AsSecureString
$plain   = [Runtime.InteropServices.Marshal]::PtrToStringBSTR([Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure))
$plain2  = [Runtime.InteropServices.Marshal]::PtrToStringBSTR([Runtime.InteropServices.Marshal]::SecureStringToBSTR($confirm))
if ($plain -ne $plain2) { throw 'Passwords do not match.' }
if ($plain.Length -lt 6) { throw 'Password must be at least 6 characters.' }

$env:PL_KS_PASS = $plain
try {
  & keytool -genkeypair -v -keystore $keystore -alias upload -keyalg RSA -keysize 4096 -validity 10000 `
    -storepass:env PL_KS_PASS -keypass:env PL_KS_PASS -dname 'CN=Aimtera Labs, O=Aimtera Labs'
  if ($LASTEXITCODE -ne 0) { throw 'keytool failed.' }
} finally { Remove-Item Env:PL_KS_PASS }

$lines = @(
  "storeFile=$($keystore -replace '\\','\\')",
  "storePassword=$plain",
  'keyAlias=upload',
  "keyPassword=$plain"
)
[IO.File]::WriteAllLines((Resolve-Path (Split-Path $props)).Path + '\key.properties', $lines)
Write-Host ''
Write-Host "Done. Keystore: $keystore"
Write-Host 'Wrote app\android\key.properties (git-ignored).'
Write-Host 'Save the keystore file and password in your password manager now, and keep a backup.'
