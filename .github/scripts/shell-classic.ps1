# Explorer's classic menu end to end on the runner (docs/M4.md §10): `beezip shell install` with
# the debug DLL and the stub app, the shell's own menu for a fixture zip (menu_dump, which builds
# it as Explorer does), a click on "Test archive", and `beezip shell uninstall` leaving nothing.
# "Close" on a folder an archive is open as (docs/M18.md §4): in the folder's menu and on its
# background, where a click sends the folder, and on no other folder. The debug DLL takes its
# folder root from BEEZIP_OPEN_ROOT, so plain folders stand in for open ones.
# The preview pane's handler (docs/M16.md §4.1) is installed beside it: Windows' association
# lookup (AssocQueryString) must find its class for .zip and .bhive, and after uninstalling
# nothing of it may be left.
# Needs `cargo build -p beezip-cli -p beezip-shell -p beezip-preview --examples` first (CI runs
# it).
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)   # menu_dump writes UTF-8
function Fail([string]$message) { Write-Host "::error::$message"; exit 1 }

$root = (Resolve-Path "$PSScriptRoot\..\..").Path
$debug = Join-Path $root 'target\debug'
$beezip = Join-Path $debug 'beezip.exe'
$dll = Join-Path $debug 'beezip_shell.dll'
# `cargo test` builds the DLL into deps\ without copying it up, and a later build may find it fresh.
if (-not (Test-Path $dll)) { $dll = Join-Path $debug 'deps\beezip_shell.dll' }
$previewDll = Join-Path $debug 'beezip_preview.dll'
if (-not (Test-Path $previewDll)) { $previewDll = Join-Path $debug 'deps\beezip_preview.dll' }
$stub = Join-Path $debug 'examples\stub_app.exe'
$dump = Join-Path $debug 'examples\menu_dump.exe'
$zip = Join-Path $root 'tests\fixtures\thirdparty\7z-deflate.zip'
foreach ($f in $beezip, $dll, $previewDll, $stub, $dump, $zip) { if (-not (Test-Path $f)) { Fail "$f is missing" } }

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
$env:BEEZIP_STUB_OUT = Join-Path $env:RUNNER_TEMP 'beezip-stub'
New-Item -ItemType Directory -Force $env:BEEZIP_STUB_OUT | Out-Null
$env:BEEZIP_OPEN_ROOT = Join-Path $env:RUNNER_TEMP 'beezip-open'
$openFolder = Join-Path $env:BEEZIP_OPEN_ROOT 'photos'
$plainFolder = Join-Path $env:RUNNER_TEMP 'beezip-plain'
foreach ($d in $openFolder, (Join-Path $env:BEEZIP_OPEN_ROOT '.state'), $plainFolder) { New-Item -ItemType Directory -Force $d | Out-Null }

# The stub's record of the one click since the last, removed once read.
function Click {
  $record = Get-ChildItem $env:BEEZIP_STUB_OUT -Filter 'stub_app-*.json' | Select-Object -First 1
  if (-not $record) { Fail 'the click didn''t start the app' }
  $seen = Get-Content $record.FullName -Raw | ConvertFrom-Json
  Remove-Item $record.FullName
  if ($seen.args[0] -ne '--job') { Fail "the app got $($seen.args -join ' ')" }
  $seen
}

$hkcu = [Microsoft.Win32.Registry]::CurrentUser
& $beezip shell install --mode classic --dll $dll --preview-dll $previewDll --app $stub
if ($LASTEXITCODE) { Fail "shell install failed: exit $LASTEXITCODE" }
& $beezip shell status
if ($LASTEXITCODE) { Fail "shell status failed: exit $LASTEXITCODE" }
foreach ($ext in '.zip', '.bhive') {
  $found = PreviewOf $ext
  if ($found -ne $preview) { Fail "Windows finds '$found' as $ext's preview handler, not BeeZip's $preview" }
}
Write-Host "Windows finds BeeZip's preview for .zip and .bhive"
# Explorer previews a file from the internet only when its handler's class says it may.
$untrusted = $hkcu.OpenSubKey("Software\Classes\CLSID\$preview")
if (-not $untrusted -or $untrusted.GetValueKind('AutomaticallyPreviewUntrustedFiles') -ne 'DWord' -or $untrusted.GetValue('AutomaticallyPreviewUntrustedFiles') -ne 1) {
  Fail "BeeZip's preview class doesn't let Explorer preview downloaded archives (AutomaticallyPreviewUntrustedFiles = 1)"
}

# COM ignores per-user classes in an elevated process (checked on Windows 10), and the runner is
# an administrator. Explorer runs unelevated, so there the HKCU class is used. Here a copy of the
# class key goes into HKLM for menu_dump; the verbs it finds are still the ones in HKCU.
$class = 'Software\Classes\CLSID\{B788B651-F40D-446D-A601-2D23F9E0C37B}'
# "Close" on an open folder's background: the close-folder item's own class.
$closeClass = 'Software\Classes\CLSID\{02077C5F-E3A8-4DE6-8FA4-D701E88BE1CB}'
$closeVerb = 'Software\Classes\Directory\Background\shell\BeeZip.07-close-folder'
$copied = @()
try {
  $menu = @(& $dump $zip)
  if ($LASTEXITCODE) { Fail "menu_dump failed: exit $LASTEXITCODE" }
  if ($menu -notcontains 'BeeZip >') {
    $admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole('Administrators')
    if (-not $admin) { $menu | Write-Host; Fail 'the menu has no "BeeZip >"' }
    Write-Host 'Elevated: the classes go into HKLM for menu_dump, the verbs stay in HKCU.'
    foreach ($c in $class, $closeClass) {
      reg.exe copy "HKCU\$c" "HKLM\$c" /s /f | Out-Null
      if ($LASTEXITCODE) { Fail "copying $c to HKLM failed" }
      $copied += $c
    }
    $menu = @(& $dump $zip)
  }
  $menu | Write-Host
  $want = 'BeeZip >', '    Open with BeeZip', '    Extract here', '    Extract to "7z-deflate\"', '    Test archive',
    '    -----', '    Add to "7z-deflate.zip"', '    Add to "7z-deflate.7z"'
  foreach ($line in $want) { if ($menu -notcontains $line) { Fail "the menu has no line '$line'" } }
  if (-not ($menu -like '    Compress to*')) { Fail 'the menu has no "Compress to"' }

  & $dump --invoke 'Test archive' --wait 5000 $zip | Write-Host
  if ($LASTEXITCODE) { Fail "menu_dump --invoke failed: exit $LASTEXITCODE" }
  $seen = Click
  $request = $seen.request | ConvertFrom-Json
  if ($request.item -ne 'test' -or $request.paths[0] -ne $zip) { Fail "the request was $($seen.request)" }
  Write-Host "the click started the app with $($seen.args -join ' '): $($seen.request)"

  # An open folder's menu has "Close" first, then the add items; a folder that isn't one hasn't.
  $menu = @(& $dump $openFolder)
  if ($LASTEXITCODE) { Fail "menu_dump failed: exit $LASTEXITCODE" }
  $menu | Write-Host
  foreach ($line in 'BeeZip >', '    Close', '    Add to "photos.zip"') { if ($menu -notcontains $line) { Fail "the open folder's menu has no line '$line'" } }
  foreach ($folder in (Join-Path $env:BEEZIP_OPEN_ROOT '.state'), $plainFolder) {
    $other = @(& $dump $folder)
    if ($other -contains '    Close') { Fail "$folder's menu has Close" }
  }
  # On the background: "Close" at the top level, for the open folder only, and a click sends it.
  # The classic menu's background verb gets no selection, only its site: menu_dump gives the menu
  # a stand-in for the folder's view, as a view does, and the DLL asks it for the folder. The
  # DLL's log says what the shell's builder asked it.
  $log = Join-Path ([IO.Path]::GetTempPath()) 'BeeZip\shell.log'
  Remove-Item $log -ErrorAction SilentlyContinue
  $hkcu.CreateSubKey('Software\BeeZip\Shell').SetValue('Log', 1, 'DWord')
  $back = @(& $dump --background $openFolder)
  if ($LASTEXITCODE) { Fail "menu_dump --background failed: exit $LASTEXITCODE" }
  $back | Write-Host
  if (Test-Path $log) { Get-Content $log | Write-Host } else { Write-Host 'the DLL wrote no log: nothing asked it' }
  if ($back -notcontains 'Close') { Fail 'the open folder''s background has no "Close" (the log above says why)' }
  if (@(& $dump --background $plainFolder) -contains 'Close') { Fail 'a folder that isn''t open has "Close" on its background' }
  & $dump --background --invoke 'Close' --wait 5000 $openFolder | Write-Host
  if ($LASTEXITCODE) { Fail "menu_dump --background --invoke failed: exit $LASTEXITCODE" }
  $seen = Click
  $request = $seen.request | ConvertFrom-Json
  if ($request.item -ne 'close-folder' -or $request.paths.Count -ne 1 -or $request.paths[0] -ne $openFolder) { Fail "Close on the background sent $($seen.request)" }
  Write-Host "Close on the open folder's background started the app with $($seen.request)"
  $hkcu.OpenSubKey('Software\BeeZip\Shell', $true).DeleteValue('Log')
} finally {
  foreach ($c in $copied) { reg.exe delete "HKLM\$c" /f | Out-Null }
}

& $beezip shell uninstall
if ($LASTEXITCODE) { Fail "shell uninstall failed: exit $LASTEXITCODE" }
foreach ($key in 'Software\Classes\*\shell\BeeZip', 'Software\Classes\Directory\shell\BeeZip', $closeVerb, $class, $closeClass, 'Software\BeeZip\Shell', "Software\Classes\CLSID\$preview", "Software\Classes\.bhive") {
  if ($hkcu.OpenSubKey($key)) { Fail "shell uninstall left HKCU\$key" }
}
foreach ($ext in '.zip', '.bhive') { if ((PreviewOf $ext) -eq $preview) { Fail "Windows still finds BeeZip's preview for $ext" } }
$list = $hkcu.OpenSubKey('Software\Microsoft\Windows\CurrentVersion\PreviewHandlers')
if ($list -and $null -ne $list.GetValue($preview)) { Fail "shell uninstall left BeeZip in Windows' list of preview handlers" }
Write-Host 'shell uninstall left no keys'
Remove-Item -Recurse -Force $env:BEEZIP_OPEN_ROOT, $plainFolder
