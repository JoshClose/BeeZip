# Windows 11's menu end to end on the runner (docs/M4.md §10): the debug installer, built by
# `cargo xtask dist --debug --sign-dev` with a throwaway certificate trusted in
# LocalMachine\TrustedPeople, installed silently. Its `shell install` (auto) must register the
# signed package; the shell's own menu for a fixture zip (menu_dump) must list the packaged
# "BeeZip >", served from the COM surrogate; a click on "Test archive" must start the app with the
# package's identity; and the uninstaller must leave no package, key or file behind.
# "Close" on a folder an archive is open as (docs/M18.md §4): the package must declare it on a
# folder's background, served by the close-folder item's class. The shell's builder leaves out
# packaged folder verbs (docs/M4.md §16, PR 4 item 7), so menu_dump's background of a folder in
# %LOCALAPPDATA%\BeeZip\Open shows "Close" only if this Windows lists them there; it is tried,
# and a warning says when it isn't listed.
# The preview pane's handler too (docs/M16.md §4.1): once installed, Windows' own association
# lookup (AssocQueryString) must find BeeZip's preview class for .zip, .7z and .bhive, whose
# default apps are Windows' folders or BeeZip, and its DLL must be there; once uninstalled, no
# class, type key, list entry or DLL of it may be left.
# BeeZip's capabilities too (pre-1.0 item 9): once installed, they and RegisteredApplications
# name BeeZip's types, and `associations status` gives BeeZip's own page in Settings; once
# uninstalled, neither is left.
#
# The runner is Windows Server, whose build (26100) is Windows 11's. If it can't register the
# package at all, the step says why and stops there, as a warning (§16 records what CI showed).
# Needs the installer and `cargo build -p beezip-shell --examples` first (CI runs both).
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
function Fail([string]$message) { Write-Host "::error::$message"; exit 1 }

$root = (Resolve-Path "$PSScriptRoot\..\..").Path
$setup = Get-ChildItem (Join-Path $root 'target\dist\debug\bundle\nsis') -Filter '*-setup.exe' | Select-Object -First 1
$stub = Join-Path $root 'target\debug\examples\stub_app.exe'
$dump = Join-Path $root 'target\debug\examples\menu_dump.exe'
$zip = Join-Path $root 'tests\fixtures\thirdparty\7z-deflate.zip'
foreach ($f in $setup.FullName, $stub, $dump, $zip) { if (-not $f -or -not (Test-Path $f)) { Fail "$f is missing" } }
$dir = Join-Path $env:LOCALAPPDATA 'BeeZip'
$beezip = Join-Path $dir 'bin\beezip.exe'

# beezip_menu::clsid::PREVIEW, and IPreviewHandler's key under a type's ShellEx.
$preview = '{E8CB361A-58FE-4DD5-9D4F-524E333B737F}'
$previewKey = '{8895b1c6-b41f-4c1c-a562-0d564250836f}'
Add-Type -Namespace BeeZipCi -Name Assoc -MemberDefinition @'
[DllImport("shlwapi.dll", CharSet = CharSet.Unicode)]
public static extern int AssocQueryString(int flags, int str, string assoc, string extra, System.Text.StringBuilder outBuffer, ref uint size);
'@
# The preview handler Windows finds for `$ext` (ASSOCF_NONE, ASSOCSTR_SHELLEXTENSION), or ''.
function PreviewOf([string]$ext) {
  $out = [Text.StringBuilder]::new(256)
  [uint32]$size = $out.Capacity
  $hr = [BeeZipCi.Assoc]::AssocQueryString(0, 16, $ext, $previewKey, $out, [ref]$size)
  if ($hr -ne 0) { return '' }
  $out.ToString()
}

Write-Host "installing $($setup.Name) silently"
$p = Start-Process $setup.FullName -ArgumentList '/S' -Wait -PassThru
if ($p.ExitCode) { Fail "the installer exited with $($p.ExitCode)" }
foreach ($f in 'beezip-sparse.msix', 'sparse\AppxManifest.xml', 'BeeZip.exe', 'bin\beezip.exe') {
  if (-not (Test-Path (Join-Path $dir $f))) { Fail "the install has no $f" }
}
# Each file type's own icon (xtask's filetypes.rs): its class points at filetypes\<ext>.ico, which
# holds the five sizes, in place of BeeZip.exe's icon that Tauri gives every type.
$hkcu = [Microsoft.Win32.Registry]::CurrentUser
$types = '7z', 'bhive', 'tar', '001'
foreach ($ext in $types) {
  $key = $hkcu.OpenSubKey("Software\Classes\BeeZip.$ext\DefaultIcon")
  $icon = if ($key) { $key.GetValue('') }
  $file = Join-Path $dir "filetypes\$ext.ico"
  if ($icon -ne "`"$file`",0") { Fail ".$ext's icon is '$icon', not `"$file`",0" }
  $count = [BitConverter]::ToUInt16([IO.File]::ReadAllBytes($file), 4)
  if ($count -ne 5) { Fail "$file has $count images, not 5" }
}
Write-Host "each file type has its own icon: $($types -join ', ') checked"

# BeeZip's capabilities, which give it its own page in Windows' Settings (pre-1.0 item 9): its
# name and icon, each type's class, and its entry under RegisteredApplications. Then what
# `associations status` makes of them: that page, and .bhive, which no other app takes, opening
# with this copy by Windows' own lookup.
$capsKey = 'Software\BeeZip\Capabilities'
$caps = $hkcu.OpenSubKey($capsKey)
if (-not $caps) { Fail "the install has no HKCU\$capsKey" }
if ($caps.GetValue('ApplicationName') -ne 'BeeZip') { Fail "the capabilities' name is '$($caps.GetValue('ApplicationName'))'" }
$appIcon = "`"$(Join-Path $dir 'BeeZip.exe')`",0"
if ($caps.GetValue('ApplicationIcon') -ne $appIcon) { Fail "the capabilities' icon is '$($caps.GetValue('ApplicationIcon'))', not $appIcon" }
$fileAssociations = $caps.OpenSubKey('FileAssociations')
if (-not $fileAssociations -or $fileAssociations.ValueCount -lt 40) { Fail "the capabilities list $(if ($fileAssociations) { $fileAssociations.ValueCount } else { 'no' }) file types" }
foreach ($ext in $types) {
  if ($fileAssociations.GetValue(".$ext") -ne "BeeZip.$ext") { Fail "the capabilities give .$ext '$($fileAssociations.GetValue(".$ext"))', not BeeZip.$ext" }
}
$registered = $hkcu.OpenSubKey('Software\RegisteredApplications')
if (-not $registered -or $registered.GetValue('BeeZip') -ne $capsKey) { Fail "RegisteredApplications doesn't name $capsKey for BeeZip" }
$assoc = & $beezip --output json associations status | ConvertFrom-Json
if ($LASTEXITCODE) { Fail "associations status failed: exit $LASTEXITCODE" }
& $beezip associations status
if ($assoc.page -ne 'ms-settings:defaultapps?registeredAppUser=BeeZip') { Fail "associations status opens '$($assoc.page)', not BeeZip's own page" }
$bhive = @($assoc.types | Where-Object { $_.ext -eq 'bhive' })
if ($bhive.Count -ne 1 -or $bhive[0].opener -ne 'beezip') { Fail ".bhive opens with $($bhive | ConvertTo-Json -Compress), not this BeeZip" }
Write-Host "BeeZip's capabilities list $($fileAssociations.ValueCount) types; Settings has its page, and .bhive opens with it"

$status = & $beezip --output json shell status | ConvertFrom-Json
if ($LASTEXITCODE) { Fail "shell status failed: exit $LASTEXITCODE" }
& $beezip shell status

# The preview pane, which doesn't depend on which menu Windows 11 got.
foreach ($ext in '.zip', '.7z', '.bhive') {
  $found = PreviewOf $ext
  if ($found -ne $preview) { Fail "Windows finds '$found' as $ext's preview handler, not BeeZip's $preview" }
}
$server = $hkcu.OpenSubKey("Software\Classes\CLSID\$preview\InprocServer32")
$previewDll = if ($server) { $server.GetValue('') }
if (-not $previewDll -or -not (Test-Path -LiteralPath $previewDll)) { Fail "the preview's class names '$previewDll', which isn't there" }
if ((Split-Path -Leaf $previewDll) -notlike 'beezip_preview_*.dll' -or (Split-Path $previewDll) -ne $dir) { Fail "the preview's DLL is $previewDll, not the install's beezip_preview_<version>.dll" }
if ($server.GetValue('ThreadingModel') -ne 'Apartment') { Fail "the preview's ThreadingModel is '$($server.GetValue('ThreadingModel'))'" }
if ($hkcu.OpenSubKey("Software\Classes\CLSID\$preview").GetValue('AppID') -ne '{6d2b5079-2f0b-48dd-ab7f-97cec514d30b}') { Fail "the preview's class doesn't run in Windows' preview host" }
if (-not $status.preview -or -not $status.preview.on -or $status.preview.covered.Count -lt 40) { Fail "shell status reports the preview as $($status.preview | ConvertTo-Json -Compress)" }
Write-Host "Windows finds BeeZip's preview for .zip, .7z and .bhive; shell status counts $($status.preview.covered.Count) types, served from $previewDll"
if ($status.mode -ne 'modern') {
  # Ask again by hand, which says why.
  $why = & { $ErrorActionPreference = 'Continue'; & $beezip --output json shell install --mode modern 2>&1 } | Out-String
  Write-Host "::warning::the runner didn't register Windows 11's menu; shell install --mode modern says: $why"
  & (Join-Path $dir 'uninstall.exe') /S
  exit 0
}
# The package's "Close" on an open folder's background: the item's class in the menu's surrogate,
# and the background's one verb (beezip_menu's Item::CloseFolder.clsid()).
$closeClass = '02077C5F-E3A8-4DE6-8FA4-D701E88BE1CB'
[xml]$sparse = Get-Content -Raw (Join-Path $dir 'sparse\AppxManifest.xml')
$sparseExt = @($sparse.Package.Applications.Application.Extensions.Extension)
$classes = @($sparseExt | Where-Object { $_.Category -eq 'windows.comServer' }).ComServer.SurrogateServer.Class
if (-not ($classes | Where-Object { $_.Id -eq $closeClass -and $_.Path -like 'beezip_shell_*.dll' })) { Fail "the package's surrogate doesn't serve Close's class $closeClass" }
$itemTypes = @(@($sparseExt | Where-Object { $_.Category -eq 'windows.fileExplorerContextMenus' }).FileExplorerContextMenus.ItemType)
$background = @($itemTypes | Where-Object { $_.Type -eq 'Directory\Background' })
if ($background.Count -ne 1 -or @($background[0].Verb).Count -ne 1 -or $background[0].Verb.Clsid -ne $closeClass) { Fail "the package's folder background has $($background.Verb.Clsid -join ', '), not Close's class alone" }
Write-Host "the package has Close on a folder's background, class $closeClass"
if ($status.package.development) { Fail 'the installer registered a development package, not the signed one' }
if (-not $status.package.dll_exists) { Fail "the package's DLL isn't there: $($status.package.dll)" }
if ($status.classic) { Fail 'the classic keys are there beside the package' }
if ($status.problems.Count) { Fail "shell status has problems: $($status.problems -join '; ')" }
Write-Host "the installer registered $($status.package.full_name), serving $($status.package.dll)"

# A click starts the stub instead of the debug BeeZip.exe. The surrogate gives the package's
# identity only to programs in the package's external location, the install folder, where
# BeeZip.exe is (docs/M4.md §16, PR 4 item 8), so the stub runs from a copy there. It doesn't get
# this environment either, so it writes its record beside itself.
$stub = Join-Path $dir 'stub_app.exe'
Copy-Item (Join-Path $root 'target\debug\examples\stub_app.exe') $stub
& $beezip shell install --mode modern --app $stub
if ($LASTEXITCODE) { Fail "shell install --app failed: exit $LASTEXITCODE" }

$menu = @(& $dump $zip)
if ($LASTEXITCODE) { Fail "menu_dump failed: exit $LASTEXITCODE" }
$menu | Write-Host
if ($menu -notcontains 'BeeZip >') {
  Write-Host "::warning::menu_dump, elevated on the runner, doesn't list the packaged menu"
} else {
  $want = '    Open with BeeZip', '    Extract here', '    Test archive', '    Add to "7z-deflate.zip"'
  foreach ($line in $want) { if ($menu -notcontains $line) { Fail "the menu has no line '$line'" } }
  & $dump --invoke 'Test archive' --wait 5000 $zip | Write-Host
  if ($LASTEXITCODE) { Fail "menu_dump --invoke failed: exit $LASTEXITCODE" }
  $record = $null
  foreach ($i in 1..20) {
    $record = Get-ChildItem (Split-Path $stub) -Filter 'stub_app-*.json' | Select-Object -First 1
    if ($record) { break }
    Start-Sleep -Milliseconds 500
  }
  if (-not $record) { Fail 'the click didn''t start the app' }
  $seen = Get-Content $record.FullName -Raw | ConvertFrom-Json
  $request = $seen.request | ConvertFrom-Json
  if ($seen.args[0] -ne '--job' -or $request.item -ne 'test' -or $request.paths[0] -ne $zip) {
    Fail "the app got $($seen.args -join ' '): $($seen.request)"
  }
  if ($seen.package -ne $status.package.full_name) { Fail "the app ran as '$($seen.package)', not as the package" }
  Write-Host "the click started the app as $($seen.package) with $($seen.request)"
  Remove-Item $record.FullName
}
# A folder in the real folder root, where the surrogate's DLL looks (%LOCALAPPDATA%\BeeZip\Open).
$open = Join-Path $dir 'Open'
$openFolder = Join-Path $open 'photos'
New-Item -ItemType Directory -Force $openFolder | Out-Null
$log = Join-Path ([IO.Path]::GetTempPath()) 'BeeZip\shell.log'
Remove-Item $log -ErrorAction SilentlyContinue
$hkcu.CreateSubKey('Software\BeeZip\Shell').SetValue('Log', 1, 'DWord')
$back = @(& $dump --background $openFolder)
if ($LASTEXITCODE) { Fail "menu_dump --background failed: exit $LASTEXITCODE" }
$hkcu.OpenSubKey('Software\BeeZip\Shell', $true).DeleteValue('Log')
if (Test-Path $log) { Get-Content $log | Write-Host } else { Write-Host 'the DLL wrote no log: nothing asked it' }
if ($back -notcontains 'Close') {
  $back | Write-Host
  Write-Host "::warning::menu_dump doesn't list the package's verbs on a folder's background, so Close there is checked by hand"
} else {
  # The shell's builder can leave the package's verb out of the next menu too (exit 3: no such
  # item), as it did in the Store package's check on master's run 47566363413: ask again first.
  foreach ($try in 1..5) {
    & $dump --background --invoke 'Close' --wait 5000 $openFolder | Write-Host
    if ($LASTEXITCODE -ne 3) { break }
    Write-Host "no Close on the background this time (try $try of 5)"
    Start-Sleep -Seconds 2
  }
  if ($LASTEXITCODE) { Fail "menu_dump --background --invoke failed: exit $LASTEXITCODE" }
  $record = $null
  foreach ($i in 1..20) {
    $record = Get-ChildItem (Split-Path $stub) -Filter 'stub_app-*.json' | Select-Object -First 1
    if ($record) { break }
    Start-Sleep -Milliseconds 500
  }
  if (-not $record) { Fail 'Close on the background didn''t start the app' }
  $request = (Get-Content $record.FullName -Raw | ConvertFrom-Json).request | ConvertFrom-Json
  if ($request.item -ne 'close-folder' -or $request.paths[0] -ne $openFolder) { Fail "Close on the background sent $($request | ConvertTo-Json -Compress)" }
  Write-Host "Close on the open folder's background, from the package, sent $($request | ConvertTo-Json -Compress)"
}
Remove-Item -Recurse -Force $open
# The stub and its records aren't the installer's, so they go first; the uninstaller then has
# the folder to itself.
Get-ChildItem $dir -Filter 'stub_app*' | Remove-Item -Force

Write-Host 'uninstalling silently'
$p = Start-Process (Join-Path $dir 'uninstall.exe') -ArgumentList '/S' -Wait -PassThru
if ($p.ExitCode) { Fail "the uninstaller exited with $($p.ExitCode)" }
# NSIS's uninstaller runs again from %TEMP%; wait for it to finish.
foreach ($i in 1..60) { if (-not (Test-Path $beezip)) { break }; Start-Sleep -Milliseconds 500 }
# Windows PowerShell's Appx module; PowerShell 7's isn't reliable on every runner image. Without
# PowerShell 7's module path, which would make it load 7's modules.
$saved = $env:PSModulePath; $env:PSModulePath = $null
try { $left = powershell.exe -NoProfile -Command '(Get-AppxPackage -Name BeeZip).PackageFullName' } finally { $env:PSModulePath = $saved }
if ($left) { Fail "the uninstaller left the package $left" }
foreach ($key in @('Software\Classes\*\shell\BeeZip', 'Software\Classes\Directory\shell\BeeZip', 'Software\Classes\Directory\Background\shell\BeeZip.07-close-folder', 'Software\BeeZip\Shell', $capsKey, 'Software\BeeZip', "Software\Classes\CLSID\$preview", "Software\Classes\CLSID\{$closeClass}") + ($types | ForEach-Object { "Software\Classes\BeeZip.$_" })) {
  if ($hkcu.OpenSubKey($key)) { Fail "the uninstaller left HKCU\$key" }
}
$registered = $hkcu.OpenSubKey('Software\RegisteredApplications')
if ($registered -and $null -ne $registered.GetValue('BeeZip')) { Fail 'the uninstaller left BeeZip under RegisteredApplications' }
# No type keeps BeeZip's preview, nor its own key once BeeZip's association has gone with it.
$classes = $hkcu.OpenSubKey('Software\Classes')
$ours = @($classes.GetSubKeyNames() | Where-Object { $_.StartsWith('.') } | Where-Object {
  $k = $classes.OpenSubKey("$_\ShellEx\$previewKey")
  $k -and $k.GetValue('') -eq $preview
})
if ($ours) { Fail "the uninstaller left BeeZip's preview on $($ours -join ', ')" }
foreach ($ext in $types) {
  if ($hkcu.OpenSubKey("Software\Classes\.$ext")) { Fail "the uninstaller left HKCU\Software\Classes\.$ext" }
}
$list = $hkcu.OpenSubKey('Software\Microsoft\Windows\CurrentVersion\PreviewHandlers')
if ($list -and $null -ne $list.GetValue($preview)) { Fail "the uninstaller left BeeZip in Windows' list of preview handlers" }
foreach ($ext in '.zip', '.7z', '.bhive') { if ((PreviewOf $ext) -eq $preview) { Fail "Windows still finds BeeZip's preview for $ext" } }
if (Get-ChildItem $dir -Filter 'beezip_shell_*.dll' -ErrorAction SilentlyContinue) { Fail 'the uninstaller left the DLL' }
if (Get-ChildItem $dir -Filter 'beezip_preview_*.dll' -ErrorAction SilentlyContinue) { Fail "the uninstaller left the preview's DLL" }
Write-Host "the uninstaller removed the package, the keys, the file types, the preview and the DLLs"
