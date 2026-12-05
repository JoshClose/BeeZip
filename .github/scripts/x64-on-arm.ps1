# The x64 installer on a PC with an ARM processor (docs/M20.md §3.3, packaging/windows/hooks.nsh):
# - started as a person would, it asks before its first page whether to install the x64 version
#   anyway, in the runner's language (English), with Yes and No;
# - No, clicked with a window message to the question (no synthetic input), closes it with NSIS's
#   exit code for a cancelled install, and nothing is installed;
# - a silent install (/S) doesn't ask: it installs the x64 programs, and the silent uninstall
#   removes them.
# Run on an ARM64 machine only. Stops only the installer it started, by its id.
#
# Usage: x64-on-arm.ps1 <BeeZip_V_x64-setup.exe>
param([Parameter(Mandatory, Position = 0)][string]$Setup)
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
function Fail([string]$message) { Write-Host "::error::$message"; exit 1 }

$os = "$([Runtime.InteropServices.RuntimeInformation]::OSArchitecture)"
if ($os -ne 'Arm64') { Fail "this machine is $os; the x64 installer asks only on ARM64" }
$setupFile = Get-Item -LiteralPath $Setup
if ($setupFile.Name -notmatch '^BeeZip_.+_x64-setup\.exe$') { Fail "$($setupFile.Name) isn't BeeZip's x64 installer" }
$dir = Join-Path $env:LOCALAPPDATA 'BeeZip'
$uninstallKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\BeeZip'
function Installed { (Test-Path (Join-Path $dir 'BeeZip.exe')) -or (Test-Path $uninstallKey) }
if (Installed) { Fail 'BeeZip is installed already' }

Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
using System.Text;
public static class Question {
  delegate bool EnumProc(IntPtr hwnd, IntPtr lParam);
  [DllImport("user32.dll")] static extern bool EnumWindows(EnumProc proc, IntPtr lParam);
  [DllImport("user32.dll")] static extern uint GetWindowThreadProcessId(IntPtr hwnd, out uint pid);
  [DllImport("user32.dll")] static extern bool IsWindowVisible(IntPtr hwnd);
  [DllImport("user32.dll", CharSet = CharSet.Unicode)] static extern int GetClassName(IntPtr hwnd, StringBuilder name, int max);
  [DllImport("user32.dll")] public static extern IntPtr GetDlgItem(IntPtr hwnd, int id);
  [DllImport("user32.dll", CharSet = CharSet.Unicode)] static extern IntPtr SendMessage(IntPtr hwnd, uint msg, IntPtr w, StringBuilder l);
  [DllImport("user32.dll")] static extern IntPtr SendMessage(IntPtr hwnd, uint msg, IntPtr w, IntPtr l);
  [DllImport("user32.dll")] static extern bool PostMessage(IntPtr hwnd, uint msg, IntPtr w, IntPtr l);

  // A control's text, read with WM_GETTEXT, which works across processes.
  public static string Text(IntPtr control) {
    int length = (int)SendMessage(control, 0x000E, IntPtr.Zero, IntPtr.Zero);
    var text = new StringBuilder(length + 1);
    SendMessage(control, 0x000D, (IntPtr)(length + 1), text);
    return text.ToString();
  }

  // A visible dialog of process `pid` whose message text (a message box's static 0xFFFF)
  // holds `marker`, or zero.
  public static IntPtr Find(uint pid, string marker) {
    IntPtr found = IntPtr.Zero;
    EnumWindows((hwnd, _) => {
      uint owner;
      GetWindowThreadProcessId(hwnd, out owner);
      if (owner != pid || !IsWindowVisible(hwnd)) return true;
      var name = new StringBuilder(64);
      GetClassName(hwnd, name, name.Capacity);
      if (name.ToString() != "#32770") return true;
      IntPtr label = GetDlgItem(hwnd, 0xFFFF);
      if (label != IntPtr.Zero && Text(label).Contains(marker)) { found = hwnd; return false; }
      return true;
    }, IntPtr.Zero);
    return found;
  }

  // Presses the dialog's button `id` as a click would: WM_COMMAND with BN_CLICKED.
  public static bool Press(IntPtr dialog, int id) {
    return PostMessage(dialog, 0x0111, (IntPtr)id, GetDlgItem(dialog, id));
  }
}
'@

$expected = "This PC has an ARM processor. For BeeZip's items in Explorer's right-click menu and its preview pane, use BeeZip's ARM64 installer instead.`n`nInstall the x64 version anyway?"
$IDYES = 6
$IDNO = 7

Write-Host "starting $($setupFile.Name) as a person would"
$p = Start-Process $setupFile.FullName -PassThru
try {
  $dialog = [IntPtr]::Zero
  foreach ($i in 1..120) {
    $dialog = [Question]::Find([uint32]$p.Id, 'ARM')
    if ($dialog -ne [IntPtr]::Zero -or $p.HasExited) { break }
    Start-Sleep -Milliseconds 500
  }
  if ($dialog -eq [IntPtr]::Zero) {
    if ($p.HasExited) { Fail "the installer exited ($($p.ExitCode)) without asking" }
    Fail 'the installer asked nothing within a minute'
  }
  $text = [Question]::Text([Question]::GetDlgItem($dialog, 0xFFFF))
  Write-Host "it asks: $($text -replace "`r?`n", ' / ')"
  if ($text.Replace("`r`n", "`n") -ne $expected) { Fail "the question isn't setup.ftl's setup-x64-on-arm: '$text'" }
  foreach ($button in $IDYES, $IDNO) {
    if ([Question]::GetDlgItem($dialog, $button) -eq [IntPtr]::Zero) { Fail "the question has no button $button (Yes is 6, No is 7)" }
  }
  Write-Host 'with Yes and No; pressing No'
  if (-not [Question]::Press($dialog, $IDNO)) { Fail 'the No click could not be posted' }
  if (-not $p.WaitForExit(30000)) { Fail 'the installer is still running 30 s after No' }
  if ($p.ExitCode -ne 1) { Fail "after No the installer exited with $($p.ExitCode), not 1 (cancelled)" }
  if (Installed) { Fail 'after No, BeeZip is installed' }
  Write-Host 'No closed the installer (exit 1), and nothing was installed'
} finally {
  if (-not $p.HasExited) { Stop-Process -Id $p.Id -Force }
}

Write-Host "installing $($setupFile.Name) silently: no question"
$p = Start-Process $setupFile.FullName -ArgumentList '/S' -PassThru
try {
  if (-not $p.WaitForExit(300000)) { Fail 'the silent install is still running after 5 minutes: did it ask?' }
} finally {
  if (-not $p.HasExited) { Stop-Process -Id $p.Id -Force }
}
if ($p.ExitCode) { Fail "the silent install exited with $($p.ExitCode)" }
$app = Join-Path $dir 'BeeZip.exe'
if (-not (Test-Path $app)) { Fail "the silent install left no $app" }
$bytes = [IO.File]::ReadAllBytes($app)
$machine = [BitConverter]::ToUInt16($bytes, [BitConverter]::ToInt32($bytes, 0x3c) + 4)
if ($machine -ne 0x8664) { Fail ('the installed BeeZip.exe is for machine 0x{0:X4}, not x64' -f $machine) }
$version = & (Join-Path $dir 'bin\beezip.exe') --version
if ($LASTEXITCODE) { Fail "the installed CLI, emulated, failed: $LASTEXITCODE" }
Write-Host "installed the x64 programs; the CLI runs emulated: $version"

Write-Host 'uninstalling silently'
$p = Start-Process (Join-Path $dir 'uninstall.exe') -ArgumentList '/S' -Wait -PassThru
if ($p.ExitCode) { Fail "the uninstaller exited with $($p.ExitCode)" }
# NSIS's uninstaller runs again from %TEMP%; wait for it to finish.
foreach ($i in 1..60) { if (-not (Test-Path $dir)) { break }; Start-Sleep -Milliseconds 500 }
if (Test-Path $dir) { Fail "the uninstaller left $dir" }
if (Test-Path $uninstallKey) { Fail "the uninstaller left $uninstallKey" }
Write-Host 'the uninstaller removed it'
