param(
  [Parameter(Mandatory=$true)]
  [string]$SdkRoot,

  [Parameter(Mandatory=$true)]
  [ValidateSet("x86_64", "arm64", "aarch64")]
  [string]$ExpectedArch
)

$ErrorActionPreference = "Stop"

$required = @(
  "include/HCNetSDK.h",
  "include/DataType.h",
  "include/DecodeCardSdk.h",
  "include/plaympeg4.h",
  "lib/libhcnetsdk.so",
  "lib/libPlayCtrl.so"
)

foreach ($relative in $required) {
  $path = Join-Path $SdkRoot $relative
  if (-not (Test-Path -LiteralPath $path)) {
    throw "missing: $relative"
  }
  Write-Output "ok: $relative"
}

$componentDir = Join-Path $SdkRoot "lib/HCNetSDKCom"
if (-not (Test-Path -LiteralPath $componentDir -PathType Container)) {
  throw "missing: lib/HCNetSDKCom"
}
Write-Output "ok: lib/HCNetSDKCom"

$lib = Join-Path $SdkRoot "lib/libhcnetsdk.so"
$bytes = [System.IO.File]::ReadAllBytes($lib)
if ($bytes.Length -lt 20) {
  throw "libhcnetsdk.so is too small to be a valid ELF shared library"
}

if ($bytes[0] -ne 0x7f -or $bytes[1] -ne 0x45 -or $bytes[2] -ne 0x4c -or $bytes[3] -ne 0x46) {
  throw "libhcnetsdk.so is not an ELF file"
}

$machine = [BitConverter]::ToUInt16($bytes, 18)
$actual = switch ($machine) {
  0x3e { "x86_64" }
  0xb7 { "arm64" }
  default { "unknown(0x{0:x})" -f $machine }
}

$expected = if ($ExpectedArch -eq "aarch64") { "arm64" } else { $ExpectedArch }
if ($actual -ne $expected) {
  throw "architecture mismatch: expected $expected, actual $actual"
}

Write-Output "libhcnetsdk.so architecture: $actual"
Write-Output "sdk layout verified: $SdkRoot ($expected)"
