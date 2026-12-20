# A release's installer on the runner, before the release is published (release.yml's
# `windows-arm64-install` job, on Windows 11 on ARM64, for the installer cross-compiled on x64;
# docs/M20.md §3.1). Installed silently, for the runner's user:
# - BeeZip's own programs are there and built for -Arch (the PE header's machine);
# - bin\beezip.exe runs: --version names the installer's version, and it tests a fixture zip;
# - the user's PATH has bin\, Apps & features has BeeZip at this version, and BeeZip's
#   capabilities are under RegisteredApplications;
# - Explorer's menu is registered with this version's menu DLL: Windows 11's own menu when
#   Windows trusts the package's signature (the Artifact Signing certificate), otherwise the
#   classic one, with a warning when Windows trusts the installer's signer; and the preview pane's
#   handler, with its DLL.
# Then the silent uninstaller must leave none of it: no program, package, key, PATH entry or
# registration.
# CI's `release-install` job runs it on the x64 debug installer, so it's known to work before a
# tag needs it.
#
# Usage: release-install.ps1 <BeeZip_V_<arch>-setup.exe> -Arch x64|arm64
param(
  [Parameter(Mandatory, Position = 0)][string]$Setup,
  [Parameter(Mandatory)][ValidateSet('x64', 'arm64')][string]$Arch
)
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
function Fail([string]$message) { Write-Host "::error::$message"; exit 1 }

$root = (Resolve-Path "$PSScriptRoot\..\..").Path
$zip = Join-Path $root 'tests\fixtures\thirdparty\7z-deflate.zip'
$setupFile = Get-Item -LiteralPath $Setup
if ($setupFile.Name -notmatch "^BeeZip_(.+)_$Arch-setup\.exe$") { Fail "$($setupFile.Name) isn't named BeeZip_<version>_$Arch-setup.exe" }
$version = $Matches[1]
$dir = Join-Path $env:LOCALAPPDATA 'BeeZip'
$bin = Join-Path $dir 'bin'
$beezip = Join-Path $bin 'beezip.exe'
$programs = 'BeeZip.exe', 'bin\beezip.exe', "beezip_shell_$version.dll", "beezip_preview_$version.dll"
$hkcu = [Microsoft.Win32.Registry]::CurrentUser
# beezip_menu's classic menu class and preview class (beezip_menu::clsid), BeeZip's
# capabilities (hooks.nsh) and Tauri's uninstall key.
$menuClass = '{B788B651-F40D-446D-A601-2D23F9E0C37B}'
$preview = '{E8CB361A-58FE-4DD5-9D4F-524E333B737F}'
$capsKey = 'Software\BeeZip\Capabilities'
$uninstallKey = 'Software\Microsoft\Windows\CurrentVersion\Uninstall\BeeZip'
if (Test-Path -LiteralPath $dir) { Fail "$dir is there before the install" }

# IMAGE_FILE_HEADER.Machine of a PE file: 0x8664 x64, 0xAA64 ARM64.
function MachineOf([string]$path) {
  $s = [IO.File]::OpenRead($path)
  try { $head = [byte[]]::new(4096); [void]$s.Read($head, 0, $head.Length) } finally { $s.Dispose() }
  $pe = [BitConverter]::ToInt32($head, 0x3C)
  if ($pe -lt 0 -or $pe + 6 -gt $head.Length -or [BitConverter]::ToUInt32($head, $pe) -ne 0x4550) { return $null }
  [BitConverter]::ToUInt16($head, $pe + 4)
}
$machine = @{ x64 = 0x8664; arm64 = 0xAA64 }[$Arch]

# The user's PATH, as the installer writes it (unexpanded), split.
function UserPath {
  $k = $hkcu.OpenSubKey('Environment')
  if (-not $k) { return @() }
  @(([string]$k.GetValue('Path', '', 'DoNotExpandEnvironmentNames')).Split(';') | ForEach-Object { $_.TrimEnd('\') })
}

# The package behind Windows 11's menu, through Windows PowerShell's Appx module (as
# shell-modern.ps1), without PowerShell 7's module path.
function SparsePackage {
  $saved = $env:PSModulePath; $env:PSModulePath = $null
  try { powershell.exe -NoProfile -Command '(Get-AppxPackage -Name BeeZip).PackageFullName' } finally { $env:PSModulePath = $saved }
}

Write-Host "installing $($setupFile.Name) silently"
$p = Start-Process $setupFile.FullName -ArgumentList '/S' -Wait -PassThru
if ($p.ExitCode) { Fail "the installer exited with $($p.ExitCode)" }

foreach ($f in $programs) {
  $path = Join-Path $dir $f
  if (-not (Test-Path -LiteralPath $path)) { Fail "the install has no $f" }
  $m = MachineOf $path
  if ($m -ne $machine) { Fail ('{0} is built for machine 0x{1:X4}, not {2} (0x{3:X4})' -f $f, $m, $Arch, $machine) }
}
Write-Host "the install's programs are built for $Arch`: $($programs -join ', ')"

$out = & $beezip --version
if ($LASTEXITCODE) { Fail "bin\beezip.exe --version failed (exit $LASTEXITCODE)" }
if ("$out" -notmatch [regex]::Escape($version)) { Fail "bin\beezip.exe --version said '$out', not $version" }
& $beezip test $zip
if ($LASTEXITCODE) { Fail "bin\beezip.exe test failed (exit $LASTEXITCODE)" }
Write-Host "bin\beezip.exe --version: $out"

if ((UserPath) -notcontains $bin) { Fail "the user's PATH has no $bin" }
$uninstall = $hkcu.OpenSubKey($uninstallKey)
if (-not $uninstall) { Fail "Apps & features has no BeeZip (HKCU\$uninstallKey)" }
if ($uninstall.GetValue('DisplayVersion') -ne $version) { Fail "Apps & features has BeeZip $($uninstall.GetValue('DisplayVersion')), not $version" }
$caps = $hkcu.OpenSubKey($capsKey)
if (-not $caps -or $caps.GetValue('ApplicationName') -ne 'BeeZip') { Fail "the install has no BeeZip capabilities under HKCU\$capsKey" }
$registered = $hkcu.OpenSubKey('Software\RegisteredApplications')
if (-not $registered -or $registered.GetValue('BeeZip') -ne $capsKey) { Fail "RegisteredApplications doesn't name $capsKey for BeeZip" }
Write-Host "PATH has $bin; Apps & features has BeeZip $version; RegisteredApplications names its capabilities"

$status = & $beezip --output json shell status | ConvertFrom-Json
if ($LASTEXITCODE) { Fail "shell status failed: exit $LASTEXITCODE" }
& $beezip shell status
if ($status.problems.Count) { Fail "shell status has problems: $($status.problems -join '; ')" }
$menuDll = Join-Path $dir "beezip_shell_$version.dll"
switch ($status.mode) {
  'modern' {
    if ($status.package.development) { Fail 'the installer registered a development package, not the signed one' }
    if (-not $status.package.dll -or (Split-Path -Leaf $status.package.dll) -ne (Split-Path -Leaf $menuDll) -or -not $status.package.dll_exists) {
      Fail "the package serves $($status.package.dll), not this version's $(Split-Path -Leaf $menuDll)"
    }
    if ($status.classic) { Fail 'the classic keys are there beside the package' }
    $full = SparsePackage
    if (-not $full) { Fail 'Windows lists no BeeZip package' }
    Write-Host "Windows 11's menu: the package $full, serving $($status.package.dll)"
  }
  'classic' {
    if ($status.classic.dll -ne $menuDll -or -not $status.classic.dll_exists) { Fail "the classic keys name $($status.classic.dll), not $menuDll" }
    if (-not $status.classic.verbs.Count) { Fail 'the classic menu has no verbs' }
    $server = $hkcu.OpenSubKey("Software\Classes\CLSID\$menuClass\InprocServer32")
    if (-not $server -or $server.GetValue('') -ne $menuDll) { Fail "HKCU\Software\Classes\CLSID\$menuClass doesn't serve $menuDll" }
    Write-Host "the classic menu: $($status.classic.verbs -join ', '), served by $menuDll"
    # Windows 11's menu needs a package signed by a certificate Windows trusts, as a release's is.
    $signature = Get-AuthenticodeSignature -LiteralPath $setupFile.FullName
    if ($signature.Status -eq 'Valid') {
      Write-Host "::warning::the installer is signed by $($signature.SignerCertificate.Subject), which Windows trusts, yet it registered the classic menu, not Windows 11's"
    }
  }
  default { Fail "shell status reports the menu as '$($status.mode)', not registered" }
}
$previewDll = Join-Path $dir "beezip_preview_$version.dll"
if (-not $status.preview -or -not $status.preview.on -or $status.preview.dll -ne $previewDll -or -not $status.preview.dll_exists) {
  Fail "shell status reports the preview pane as $($status.preview | ConvertTo-Json -Compress)"
}
if ($status.preview.covered.Count -lt 40) { Fail "the preview pane covers $($status.preview.covered.Count) file types" }
$server = $hkcu.OpenSubKey("Software\Classes\CLSID\$preview\InprocServer32")
if (-not $server -or $server.GetValue('') -ne $previewDll) { Fail "HKCU\Software\Classes\CLSID\$preview doesn't serve $previewDll" }
if ($hkcu.OpenSubKey("Software\Classes\CLSID\$preview").GetValue('AutomaticallyPreviewUntrustedFiles') -ne 1) { Fail "HKCU\Software\Classes\CLSID\$preview doesn't let Explorer preview downloaded archives" }
Write-Host "the preview pane: $($status.preview.covered.Count) file types, served by $previewDll"

Write-Host 'uninstalling silently'
$p = Start-Process (Join-Path $dir 'uninstall.exe') -ArgumentList '/S' -Wait -PassThru
if ($p.ExitCode) { Fail "the uninstaller exited with $($p.ExitCode)" }
# NSIS's uninstaller runs again from %TEMP%; wait for it to finish.
foreach ($i in 1..120) {
  if (-not ($programs | Where-Object { Test-Path -LiteralPath (Join-Path $dir $_) })) { break }
  Start-Sleep -Milliseconds 500
}
$left = @($programs | Where-Object { Test-Path -LiteralPath (Join-Path $dir $_) })
if ($left) { Fail "the uninstaller left $($left -join ', ')" }
$left = SparsePackage
if ($left) { Fail "the uninstaller left the package $left" }
$keys = 'Software\Classes\*\shell\BeeZip', 'Software\Classes\Directory\shell\BeeZip', "Software\Classes\CLSID\$menuClass",
  "Software\Classes\CLSID\$preview", 'Software\Classes\BeeZip.7z', 'Software\Classes\BeeZip.bhive', 'Software\BeeZip', $uninstallKey
foreach ($key in $keys) {
  if ($hkcu.OpenSubKey($key)) { Fail "the uninstaller left HKCU\$key" }
}
$registered = $hkcu.OpenSubKey('Software\RegisteredApplications')
if ($registered -and $null -ne $registered.GetValue('BeeZip')) { Fail 'the uninstaller left BeeZip under RegisteredApplications' }
if ((UserPath) -contains $bin) { Fail "the uninstaller left $bin on the user's PATH" }
Write-Host 'the uninstaller removed the programs, the menu, the preview pane, the keys and the PATH entry'
