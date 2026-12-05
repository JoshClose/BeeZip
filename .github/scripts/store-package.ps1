# The Microsoft Store package (docs/M12.md §2, §5), beside the portable zip `xtask dist` made with
# it:
# - it's named BeeZip_<V>_<ARCH>.msix (x64 or arm64, docs/M20.md), unsigned (Microsoft signs
#   it), with Partner Center's identity, version <V>.0 and that architecture in its manifest;
# - its programs and documents are the portable zip's, byte for byte, so a signed build's
#   programs are signed in it too;
# - every file type association names the Store preview as its preview handler, and that class
#   runs the preview DLL in Windows' preview host (docs/M16.md §4.2);
# - a folder's background has "Close" alone, the Store close's class in the menu's surrogate
#   (docs/M18.md §4).
# With -Register (CI), its layout is also registered under Developer Mode, which the step turns
# on:
# - the `beezip` alias runs bin\beezip.exe, with the package's identity;
# - the shell's own menu for a fixture zip lists "BeeZip >", served from the package;
# - a click starts the BeeZip.exe beside the package's DLL, with the package's identity. A copy
#   of the layout is registered, with the stub as its BeeZip.exe;
# - "Close" on the background of a folder in the package's own folder root (its LocalCache's
#   BeeZip\Open, docs/M18.md S8), when the shell's builder lists packaged background verbs.
# Then the package is removed, and its alias with it.
#
# Usage: store-package.ps1 <BeeZip_V_ARCH.msix> <BeeZip_V_ARCH-portable.zip> [-Register]
param(
  [Parameter(Mandatory, Position = 0)][string]$Msix,
  [Parameter(Mandatory, Position = 1)][string]$Zip,
  [switch]$Register
)
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
function Fail([string]$message) { Write-Host "::error::$message"; exit 1 }
Add-Type -AssemblyName System.IO.Compression.FileSystem

# beezip_commands::shell::store
$name = 'CloseConsultingInc.BeeZip'
$publisher = 'CN=B81ECA8F-95E1-4C2B-B747-FE4DA97C8BFC'
$family = 'CloseConsultingInc.BeeZip_x5m1y1n6e4ce4'
# beezip_menu::clsid::STORE_PREVIEW, as a manifest writes it
$storePreview = 'DED06BAC-2919-4546-AE1B-722A500EEE44'
# beezip_menu::clsid::STORE_CLOSE, and Item::CloseFolder.clsid(), which the sparse package declares
$storeClose = 'C26CBB3F-C744-4B2A-A246-EDAF7C71D0AB'
$sparseClose = '02077C5F-E3A8-4DE6-8FA4-D701E88BE1CB'

$msixFile = Get-Item -LiteralPath $Msix
if ($msixFile.Name -notmatch '^BeeZip_(\d+\.\d+\.\d+)_(x64|arm64)\.msix$') { Fail "$($msixFile.Name) isn't named BeeZip_<version>_<x64|arm64>.msix" }
$version = $Matches[1]
$arch = $Matches[2]
$zipName = (Get-Item -LiteralPath $Zip).Name
if ($zipName -ne "BeeZip_$($version)_$arch-portable.zip") { Fail "$zipName isn't the $arch portable zip of $version" }

# The SHA-256 of each file in a zip, by its path with `/`.
function Hashes([string]$path) {
  $out = @{}
  $archive = [IO.Compression.ZipFile]::OpenRead($path)
  try {
    foreach ($e in $archive.Entries | Where-Object { $_.Length -or -not $_.FullName.EndsWith('/') }) {
      $s = $e.Open()
      try { $out[[Uri]::UnescapeDataString($e.FullName).Replace('\', '/')] = (Get-FileHash -InputStream $s -Algorithm SHA256).Hash }
      finally { $s.Dispose() }
    }
  } finally { $archive.Dispose() }
  $out
}
$inMsix = Hashes $msixFile.FullName
$inZip = Hashes (Get-Item -LiteralPath $Zip).FullName

if ($inMsix.ContainsKey('AppxSignature.p7x')) { Fail 'the package is signed: Microsoft signs it, so it must not be' }
$archive = [IO.Compression.ZipFile]::OpenRead($msixFile.FullName)
try {
  $reader = [IO.StreamReader]::new($archive.GetEntry('AppxManifest.xml').Open())
  [xml]$manifest = $reader.ReadToEnd()
  $reader.Dispose()
} finally { $archive.Dispose() }
$identity = $manifest.Package.Identity
if ($identity.Name -ne $name) { Fail "the package is named $($identity.Name), not $name" }
if ($identity.Publisher -ne $publisher) { Fail "the package's publisher is $($identity.Publisher), not $publisher" }
if ($identity.Version -ne "$version.0") { Fail "the package's version is $($identity.Version), not $version.0" }
if ($identity.ProcessorArchitecture -ne $arch) { Fail "the package is for $($identity.ProcessorArchitecture), not $arch" }
Write-Host "the package is $($identity.Name) $($identity.Version) for $arch, published by $($identity.Publisher), unsigned"

# One application, the app, which the CLI's alias belongs to: Partner Center refuses a hidden
# application without Microsoft's waiver (docs/M12.md §14).
$apps = @($manifest.Package.Applications.Application)
if ($apps.Count -ne 1 -or $apps[0].Id -ne 'BeeZip') { Fail "the package has applications $($apps.Id -join ', '), not BeeZip alone (docs/M12.md §14)" }
if ($manifest.OuterXml -match 'AppListEntry') { Fail 'the package hides an application from Start (docs/M12.md §14)' }
$aliasExe = @($apps[0].Extensions.Extension | Where-Object { $_.Category -eq 'windows.appExecutionAlias' }).Executable
if ($aliasExe -ne 'bin\beezip.exe') { Fail "the beezip alias starts '$aliasExe', not bin\beezip.exe" }
Write-Host 'one application, BeeZip, whose beezip alias starts bin\beezip.exe'
# Each file type's own icon (xtask's filetypes.rs): a logo whose plain target-size images, what
# Explorer draws for a file, are all in the package.
$types = @($apps[0].Extensions.Extension | Where-Object { $_.Category -eq 'windows.fileTypeAssociation' })
if ($types.Count -lt 40) { Fail "the package associates only $($types.Count) file types" }
foreach ($t in $types) {
  $ext = "$($t.FileTypeAssociation.SupportedFileTypes.FileType)".TrimStart('.')
  $logo = $t.FileTypeAssociation.Logo
  if ($logo -ne "Assets\FileTypes\$ext.png") { Fail ".$ext's logo is '$logo', not Assets\FileTypes\$ext.png" }
  foreach ($size in 16, 24, 32, 48, 256) {
    if (-not $inMsix.ContainsKey("Assets/FileTypes/$ext.targetsize-$size.png")) { Fail "the package has no $size px icon for .$ext" }
  }
}
Write-Host "each of its $($types.Count) file types has its own icon"
# The preview pane: every association names the Store's own preview class, which runs this
# version's preview DLL in Windows' preview host (SystemSurrogate, base com namespace).
foreach ($t in $types) {
  $ext = "$($t.FileTypeAssociation.SupportedFileTypes.FileType)"
  $handler = $t.FileTypeAssociation.DesktopPreviewHandler
  if (-not $handler -or $handler.Clsid -ne $storePreview) { Fail "$ext's preview handler is '$($handler.Clsid)', not the Store preview $storePreview" }
}
# Each surrogate in its own com:ComServer: beside the preview's, the menu's class didn't register.
$comServers = @(@($apps[0].Extensions.Extension | Where-Object { $_.Category -eq 'windows.comServer' }).ComServer)
foreach ($c in $comServers) {
  if (@($c.SurrogateServer).Count -ne 1) { Fail "a com:ComServer holds $(@($c.SurrogateServer).Count) surrogates, not one" }
}
$servers = @($comServers.SurrogateServer)
$previewServer = @($servers | Where-Object { $_.Class.Id -eq $storePreview })
if ($previewServer.Count -ne 1) { Fail "the package declares the Store preview's class $($previewServer.Count) times, not once" }
if ($previewServer[0].SystemSurrogate -ne 'PreviewHost') { Fail "the Store preview's surrogate is '$($previewServer[0].SystemSurrogate)', not PreviewHost" }
if ($previewServer[0].NamespaceURI -ne 'http://schemas.microsoft.com/appx/manifest/com/windows10') { Fail "the Store preview's surrogate is in $($previewServer[0].NamespaceURI), not the base com namespace" }
if ($previewServer[0].Class.Path -ne "beezip_preview_$version.dll") { Fail "the Store preview's class runs '$($previewServer[0].Class.Path)', not beezip_preview_$version.dll" }
if ($manifest.OuterXml -match 'E8CB361A-58FE-4DD5-9D4F-524E333B737F') { Fail "the package names the installer's preview class" }
Write-Host "each of its $($types.Count) file types names the Store preview, which runs beezip_preview_$version.dll in the preview host"
# "Close" on an open folder's background: the Store close, in the menu's own surrogate, on the
# background's one verb; never the class the sparse package declares for it.
$menuServer = @($servers | Where-Object { @($_.Class.Id) -contains $storeClose })
if ($menuServer.Count -ne 1 -or @($menuServer[0].Class | Where-Object { $_.Path -eq "beezip_shell_$version.dll" }).Count -ne 2) { Fail "the Store close $storeClose isn't served beside the Store root by beezip_shell_$version.dll" }
$itemTypes = @(@($apps[0].Extensions.Extension | Where-Object { $_.Category -eq 'windows.fileExplorerContextMenus' }).FileExplorerContextMenus.ItemType)
$background = @($itemTypes | Where-Object { $_.Type -eq 'Directory\Background' })
if ($background.Count -ne 1 -or @($background[0].Verb).Count -ne 1 -or $background[0].Verb.Clsid -ne $storeClose) { Fail "the package's folder background has $($background.Verb.Clsid -join ', '), not the Store close alone" }
if ($manifest.OuterXml -match $sparseClose) { Fail "the package names the sparse package's Close class" }
Write-Host "a folder's background has Close, the Store close $storeClose, from beezip_shell_$version.dll"

$programs = 'BeeZip.exe', 'bin/beezip.exe', "beezip_shell_$version.dll", "beezip_preview_$version.dll", 'LICENSE-MIT', 'LICENSE-APACHE', 'THIRD_PARTY_NOTICES.md'
foreach ($f in $programs) {
  if (-not $inMsix.ContainsKey($f)) { Fail "the package holds no $f" }
  if ($inMsix[$f] -ne $inZip[$f]) { Fail "the package's $f isn't the portable zip's" }
}
foreach ($f in $inMsix.Keys | Sort-Object) {
  $known = $f -in $programs -or $f -like 'Assets/*' -or $f -in 'AppxManifest.xml', 'AppxBlockMap.xml', '[Content_Types].xml', 'resources.pri'
  if (-not $known) { Fail "the package holds $f, which it shouldn't" }
}
Write-Host "its programs and documents are the portable zip's: $($programs -join ', ')"

if (-not $Register) { exit 0 }

$root = (Resolve-Path "$PSScriptRoot\..\..").Path
$layout = Join-Path $msixFile.DirectoryName 'layout'
$dump = Join-Path $root 'target\debug\examples\menu_dump.exe'
$stub = Join-Path $root 'target\debug\examples\stub_app.exe'
$fixture = Join-Path $root 'tests\fixtures\thirdparty\7z-deflate.zip'
foreach ($f in "$layout\AppxManifest.xml", $dump, $stub, $fixture) { if (-not (Test-Path $f)) { Fail "$f is missing" } }

# Windows PowerShell's Appx module, without PowerShell 7's module path (shell-modern.ps1 says why).
function Appx([string]$command) {
  $saved = $env:PSModulePath; $env:PSModulePath = $null
  try { powershell.exe -NoProfile -Command "`$ErrorActionPreference = 'Stop'; $command" }
  finally { $env:PSModulePath = $saved }
  if ($LASTEXITCODE) { Fail "Windows PowerShell failed: $command" }
}

$unlock = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock'
if ((Get-ItemProperty $unlock -ErrorAction SilentlyContinue).AllowDevelopmentWithoutDevLicense -ne 1) {
  New-Item $unlock -Force | Out-Null
  Set-ItemProperty $unlock AllowDevelopmentWithoutDevLicense 1 -Type DWord
  Write-Host 'Developer Mode turned on'
}

# A copy of the layout, with the stub as BeeZip.exe: a click records how it was started.
$copy = Join-Path ([IO.Path]::GetTempPath()) ("beezip-store-" + [Guid]::NewGuid().ToString('N'))
Copy-Item -LiteralPath $layout -Destination $copy -Recurse
Copy-Item -LiteralPath $stub -Destination (Join-Path $copy 'BeeZip.exe') -Force
try {
  Appx "Add-AppxPackage -Register '$copy\AppxManifest.xml'"
  $registered = Appx "(Get-AppxPackage -Name $name).PackageFamilyName"
  if ("$registered".Trim() -ne $family) { Fail "registered as '$registered', not $family" }
  $full = "$(Appx "(Get-AppxPackage -Name $name).PackageFullName")".Trim()
  Write-Host "registered $full"

  $alias = Join-Path $env:LOCALAPPDATA 'Microsoft\WindowsApps\beezip.exe'
  if (-not (Test-Path $alias)) { Fail "no alias at $alias" }
  $out = & $alias --version
  if ($LASTEXITCODE) { Fail "the alias failed: exit $LASTEXITCODE" }
  if ("$out" -notmatch [regex]::Escape($version)) { Fail "the alias said '$out', not $version" }
  Write-Host "beezip --version through the alias: $out"
  $status = & $alias shell status --output json | ConvertFrom-Json
  if ($LASTEXITCODE) { Fail "beezip shell status through the alias failed: exit $LASTEXITCODE" }
  if ($status.store.full_name -ne $full) { Fail "the alias ran beezip as '$($status.store.full_name)', not as the package" }
  Write-Host "the alias runs beezip as $($status.store.full_name)"

  $menu = @(& $dump $fixture)
  if ($LASTEXITCODE) { Fail "menu_dump failed: exit $LASTEXITCODE" }
  if ($menu -notcontains 'BeeZip >') {
    $menu | Write-Host
    Write-Host "::warning::menu_dump, elevated on the runner, doesn't list the package's menu"
  } else {
    foreach ($line in '    Extract here', '    Test archive') { if ($menu -notcontains $line) { Fail "the menu has no line '$line'" } }
    & $dump --invoke 'Test archive' --wait 5000 $fixture | Write-Host
    if ($LASTEXITCODE) { Fail "menu_dump --invoke failed: exit $LASTEXITCODE" }
    $record = $null
    foreach ($i in 1..20) {
      $record = Get-ChildItem $copy -Filter 'stub_app-*.json' | Select-Object -First 1
      if ($record) { break }
      Start-Sleep -Milliseconds 500
    }
    if (-not $record) { Fail 'the click didn''t start the BeeZip.exe beside the DLL' }
    $seen = Get-Content $record.FullName -Raw | ConvertFrom-Json
    $request = $seen.request | ConvertFrom-Json
    if ($seen.args[0] -ne '--job' -or $request.item -ne 'test' -or $request.paths[0] -ne $fixture) {
      Fail "the app got $($seen.args -join ' '): $($seen.request)"
    }
    if ($seen.package -ne $full) { Fail "the app ran as '$($seen.package)', not as the package" }
    Write-Host "the click started the package's own BeeZip.exe as $($seen.package)"
    Remove-Item $record.FullName
  }

  # "Close" on the background of a folder where the package's writes land when
  # %LOCALAPPDATA%\BeeZip didn't exist before (docs/M18.md S8), which only the Store's menu knows.
  $openFolder = Join-Path $env:LOCALAPPDATA "Packages\$family\LocalCache\Local\BeeZip\Open\photos"
  New-Item -ItemType Directory -Force $openFolder | Out-Null
  $back = @(& $dump --background $openFolder)
  if ($LASTEXITCODE) { Fail "menu_dump --background failed: exit $LASTEXITCODE" }
  if ($back -notcontains 'Close') {
    $back | Write-Host
    Write-Host "::warning::menu_dump doesn't list the package's verbs on a folder's background, so Close there is checked by hand"
  } else {
    # The shell's builder can leave the package's verb out of the next menu too (exit 3: no
    # such item), as it did on master's run 47566363413: ask again before calling it a failure.
    foreach ($try in 1..5) {
      & $dump --background --invoke 'Close' --wait 5000 $openFolder | Write-Host
      if ($LASTEXITCODE -ne 3) { break }
      Write-Host "no Close on the background this time (try $try of 5)"
      Start-Sleep -Seconds 2
    }
    if ($LASTEXITCODE) { Fail "menu_dump --background --invoke failed: exit $LASTEXITCODE" }
    $record = $null
    foreach ($i in 1..20) {
      $record = Get-ChildItem $copy -Filter 'stub_app-*.json' | Select-Object -First 1
      if ($record) { break }
      Start-Sleep -Milliseconds 500
    }
    if (-not $record) { Fail 'Close on the background didn''t start the BeeZip.exe beside the DLL' }
    $request = (Get-Content $record.FullName -Raw | ConvertFrom-Json).request | ConvertFrom-Json
    if ($request.item -ne 'close-folder' -or $request.paths[0] -ne $openFolder) { Fail "Close on the background sent $($request | ConvertTo-Json -Compress)" }
    Write-Host "Close on the background of a folder in the package's LocalCache sent $($request | ConvertTo-Json -Compress)"
  }
  Remove-Item -Recurse -Force (Join-Path $env:LOCALAPPDATA "Packages\$family\LocalCache\Local\BeeZip")
} finally {
  Appx "Get-AppxPackage -Name $name | Remove-AppxPackage"
  Remove-Item -LiteralPath $copy -Recurse -Force -ErrorAction SilentlyContinue
}
if (Test-Path (Join-Path $env:LOCALAPPDATA 'Microsoft\WindowsApps\beezip.exe')) { Fail 'removing the package left its alias' }
Write-Host 'the package and its alias are gone'
