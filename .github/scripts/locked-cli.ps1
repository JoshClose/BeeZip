# A running CLI during a reinstall and an uninstall (docs/M6.md §9.3, §10): a `beezip mcp` server
# holds bin\beezip.exe open, as Claude Desktop's does. hooks.nsh must move it to %TEMP% (with a
# RunOnce value that deletes it at the next sign-in), so a silent reinstall over the top still
# installs the new CLI, and a silent uninstall still removes the install folder; the server keeps
# running throughout. Needs the debug installer (`cargo xtask dist --debug`). Stops only the
# processes it started, by their ids.
#
# Then the same two with BeeZip.exe held open for a few seconds by SYSTEM, as a virus scanner's
# service does: hooks.nsh must wait for it, or Tauri's installer and uninstaller give up. Starting
# a process as SYSTEM needs an administrator, which the runner is; without one that part is skipped.
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
function Fail([string]$message) { Write-Host "::error::$message"; exit 1 }

$root = (Resolve-Path "$PSScriptRoot\..\..").Path
$setup = Get-ChildItem (Join-Path $root 'target\dist\debug\bundle\nsis') -Filter '*-setup.exe' | Select-Object -First 1
if (-not $setup) { Fail 'no installer under target\dist\debug\bundle\nsis' }
$dir = Join-Path $env:LOCALAPPDATA 'BeeZip'
$cli = Join-Path $dir 'bin\beezip.exe'
$runOnce = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\RunOnce'
# Apps & features' entry, and Tauri's own key, named after bundle.publisher (docs/M6.md §9.3, §9.6):
# winget matches the install to its package by this Publisher.
$uninstallKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\BeeZip'
$publisher = (Get-Content -Raw (Join-Path $root 'packaging\windows\tauri.dist.json') | ConvertFrom-Json).bundle.publisher
$tauriKey = "HKCU:\Software\$publisher"
$work = Join-Path ([IO.Path]::GetTempPath()) "beezip-locked-cli-$PID"
New-Item -ItemType Directory -Force $work | Out-Null
$servers = [Collections.Generic.List[Diagnostics.Process]]::new()

function Install([string]$what, [string]$exe) {
  Write-Host $what
  $p = Start-Process $exe -ArgumentList '/S' -Wait -PassThru
  if ($p.ExitCode) { Fail "$what`: exit $($p.ExitCode)" }
}

# `beezip mcp` from the installed CLI, its stdin held open so it waits for a client.
function Start-Server {
  # .Arguments rather than .ArgumentList, which Windows PowerShell 5.1 lacks (the VM runs this too).
  $info = New-Object Diagnostics.ProcessStartInfo $cli, "mcp --root `"$work`""
  $info.RedirectStandardInput = $true
  $info.RedirectStandardOutput = $true
  $info.UseShellExecute = $false
  $info.Environment['BEEZIP_CONFIG'] = Join-Path $work 'config.toml'
  $p = [Diagnostics.Process]::Start($info)
  $servers.Add($p)
  Start-Sleep -Seconds 1
  if ($p.HasExited) { Fail "beezip mcp exited at once: $($p.ExitCode)" }
  Write-Host "beezip mcp runs as process $($p.Id), holding $cli"
  $p
}

# The processes that have a file open, as Restart Manager names them: what Tauri's uninstaller asks
# about BeeZip.exe (CheckIfAppIsRunning) before it deletes anything.
Add-Type -TypeDefinition @'
using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
public static class BeeZipHolders {
  [StructLayout(LayoutKind.Sequential)]
  struct Unique { public int Id; public System.Runtime.InteropServices.ComTypes.FILETIME Start; }
  [StructLayout(LayoutKind.Sequential, CharSet = CharSet.Unicode)]
  struct Info {
    public Unique Process;
    [MarshalAs(UnmanagedType.ByValTStr, SizeConst = 256)] public string App;
    [MarshalAs(UnmanagedType.ByValTStr, SizeConst = 64)] public string Service;
    public int Type; public uint Status; public uint Session;
    [MarshalAs(UnmanagedType.Bool)] public bool Restartable;
  }
  [DllImport("rstrtmgr.dll", CharSet = CharSet.Unicode)] static extern int RmStartSession(out uint session, int flags, string key);
  [DllImport("rstrtmgr.dll")] static extern int RmEndSession(uint session);
  [DllImport("rstrtmgr.dll", CharSet = CharSet.Unicode)] static extern int RmRegisterResources(uint session, uint files, string[] names, uint apps, IntPtr appList, uint services, IntPtr serviceList);
  [DllImport("rstrtmgr.dll")] static extern int RmGetList(uint session, out uint needed, ref uint count, [In, Out] Info[] list, out uint reasons);
  public static string[] Of(string path) {
    uint session;
    if (RmStartSession(out session, 0, Guid.NewGuid().ToString("N")) != 0) return new string[0];
    try {
      if (RmRegisterResources(session, 1, new[] { path }, 0, IntPtr.Zero, 0, IntPtr.Zero) != 0) return new string[0];
      uint needed, count = 16, reasons; var list = new Info[count];
      if (RmGetList(session, out needed, ref count, list, out reasons) != 0) return new string[0];
      var names = new List<string>();
      for (int i = 0; i < count; i++) names.Add(list[i].App + " (process " + list[i].Process.Id + ", type " + list[i].Type + ")");
      return names.ToArray();
    } finally { RmEndSession(session); }
  }
}
'@
function HeldBy([string]$path) {
  $names = @([BeeZipHolders]::Of($path))
  if ($names.Count) { $names -join ', ' } else { 'no process Restart Manager can name' }
}

# The uninstaller's processes: uninstall.exe, then its copy in %TEMP%\~nsu*.tmp, and what that runs.
function Uninstallers([int]$first) {
  $all = @(Get-CimInstance Win32_Process)
  $ids = [Collections.Generic.HashSet[int]]::new()
  $all | Where-Object { $_.ProcessId -eq $first -or $_.Name -like 'Un_*.exe' -or $_.ExecutablePath -like '*\~nsu*' } | ForEach-Object { $ids.Add([int]$_.ProcessId) | Out-Null }
  do {
    $before = $ids.Count
    $all | Where-Object { $ids.Contains([int]$_.ParentProcessId) } | ForEach-Object { $ids.Add([int]$_.ProcessId) | Out-Null }
  } while ($ids.Count -ne $before)
  @($all | Where-Object { $ids.Contains([int]$_.ProcessId) } | ForEach-Object { "$($_.Name) ($($_.ProcessId))" })
}

# BeeZip.exe held open by SYSTEM for some seconds, through a scheduled task. Returns once it is.
$task = "beezip-locked-cli-$PID"
function Hold([string]$path, [int]$seconds) {
  $code = "`$f = [IO.File]::Open('$path', 'Open', 'Read', 'ReadWrite,Delete'); Start-Sleep $seconds; `$f.Dispose()"
  $encoded = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($code))
  $action = New-ScheduledTaskAction -Execute powershell.exe -Argument "-NoProfile -NonInteractive -EncodedCommand $encoded"
  Register-ScheduledTask $task -Force -User SYSTEM -Action $action | Out-Null
  Start-ScheduledTask $task
  foreach ($i in 1..300) {
    $names = @([BeeZipHolders]::Of($path) | Where-Object { $_ -like '*PowerShell*' })
    if ($names.Count) { Write-Host "BeeZip.exe is held for $seconds s by $($names -join ', ')"; return }
    Start-Sleep -Milliseconds 100
  }
  Fail "the scheduled task never opened $path"
}

# The RunOnce values hooks.nsh wrote, and the files they delete.
function Moved {
  $key = Get-Item $runOnce -ErrorAction SilentlyContinue
  if (-not $key) { return @() }
  @($key.GetValueNames() | Where-Object { $_ -like 'BeeZip-cli-*' } | ForEach-Object {
      $command = $key.GetValue($_)
      if ($command -notmatch '"([^"]+)"') { Fail "RunOnce $_ deletes nothing: $command" }
      [pscustomobject]@{ Name = $_; Command = $command; File = $Matches[1] }
    })
}

# A silent uninstall, to its end, or why it didn't get there.
function Uninstall([string]$what) {
  Write-Host $what
  # NSIS's uninstaller runs again from %TEMP%, so its first process ends early. Watch until the
  # folder and then the Apps & features entry, its last step, are gone. If they don't go, say
  # whether the uninstaller gave up (none of its processes is left, twice in a row) or is stuck,
  # and who held BeeZip.exe meanwhile.
  $app = Join-Path $dir 'BeeZip.exe'
  $clock = [Diagnostics.Stopwatch]::StartNew()
  $p = Start-Process (Join-Path $dir 'uninstall.exe') -ArgumentList '/S' -PassThru
  $seen = [ordered]@{}
  $next = 2.0
  $gone = 0
  while ((Test-Path $dir) -or (Test-Path $uninstallKey)) {
    $at = $clock.Elapsed.TotalSeconds
    foreach ($h in [BeeZipHolders]::Of($app)) { if (-not $seen.Contains($h)) { $seen[$h] = "$h from $([int]($at * 1000)) ms" } }
    if ($at -ge $next) {
      $running = @(Uninstallers $p.Id)
      $held = if ($seen.Count) { $seen.Values -join ', ' } else { 'no process Restart Manager can name' }
      if ($running.Count) { $gone = 0 } else { $gone++ }
      if ($gone -ge 2) {
        $left = @(Get-ChildItem -Recurse -File $dir -ErrorAction SilentlyContinue | Where-Object Extension -ne '.ico' | ForEach-Object Name)
        if (Test-Path $uninstallKey) { $left += $uninstallKey }
        Fail "the uninstaller gave up within $([int]$at) s and left $($left -join ', '); BeeZip.exe was held by $held"
      }
      if ($at -gt 120) { Fail "the uninstaller is stuck after 120 s, running $($running -join ', '); BeeZip.exe was held by $held" }
      $next = $at + 1
    }
    Start-Sleep -Milliseconds 50
  }
  $took = $clock.Elapsed.TotalSeconds
  if ($seen.Count) { Write-Host "BeeZip.exe was held during the uninstall by $($seen.Values -join ', ')" }
  if ($took -gt 30) { Write-Host "::warning::the uninstall took $([int]$took) s" }
  Write-Host ('the uninstall took {0:n1} s' -f $took)
}

try {
  if (Moved) { Fail 'RunOnce already has BeeZip-cli values' }
  Install "installing $($setup.Name) silently" $setup.FullName
  $entry = Get-ItemProperty $uninstallKey -ErrorAction SilentlyContinue
  if (-not $entry) { Fail "no Apps & features entry at $uninstallKey" }
  if ($entry.Publisher -cne $publisher) { Fail "Apps & features names the publisher '$($entry.Publisher)', not '$publisher'" }
  # Compared by what's in it: NSIS may write a folder in its 8.3 form.
  $kept = (Get-ItemProperty "$tauriKey\BeeZip" -ErrorAction SilentlyContinue).'(default)'
  if (-not $kept -or -not (Test-Path (Join-Path $kept 'bin\beezip.exe'))) { Fail "$tauriKey\BeeZip holds '$kept', not the install folder $dir" }
  Write-Host "Apps & features: BeeZip by $($entry.Publisher); the install folder is kept in $tauriKey\BeeZip"
  $first = Start-Server

  Install 'reinstalling over it while beezip mcp holds the CLI' $setup.FullName
  if ($first.HasExited) { Fail 'the reinstall stopped the running server' }
  $moved = @(Moved)
  if ($moved.Count -ne 1) { Fail "expected one RunOnce value for the moved CLI, found $($moved.Count)" }
  $m = $moved[0]
  # NSIS's $TEMP may be the 8.3 form of the folder (C:\Users\RUNNER~1\…), so look for the file
  # by its name in %TEMP% rather than compare paths.
  if (-not (Test-Path $m.File)) { Fail "the moved CLI isn't at $($m.File)" }
  if (-not (Test-Path (Join-Path ([IO.Path]::GetTempPath()) (Split-Path $m.File -Leaf)))) { Fail "the CLI was moved to $($m.File), not into %TEMP%" }
  if ($m.Command -notlike 'cmd.exe /d /c del /f /q "*"') { Fail "RunOnce $($m.Name) is $($m.Command)" }
  Write-Host "the running CLI went to $($m.File), deleted at the next sign-in by RunOnce $($m.Name)"
  # The installed CLI is a new file, not the one running: it can be opened for writing. Something
  # else, a virus scanner say, may be reading it just after it was written, so a lock that goes
  # within 10 s is a warning that names who had it.
  $clock = [Diagnostics.Stopwatch]::StartNew()
  $holder = $null
  while ($true) {
    try { [IO.File]::Open($cli, 'Open', 'ReadWrite', 'None').Dispose(); break } catch {
      if (-not $holder) { $holder = HeldBy $cli }
      if ($clock.Elapsed.TotalSeconds -gt 10) { Fail "the reinstalled CLI is still locked after 10 s, first by $holder, now by $(HeldBy $cli): $_" }
      Start-Sleep -Milliseconds 50
    }
  }
  if ($holder) { Write-Host "::warning::the reinstalled CLI was locked for $($clock.ElapsedMilliseconds) ms by $holder" }
  $version = & $cli version
  if ($LASTEXITCODE) { Fail "the reinstalled CLI doesn't run: exit $LASTEXITCODE" }
  Write-Host "the reinstalled CLI runs: $version"

  # And an uninstall while a server holds the new CLI.
  $second = Start-Server
  Uninstall 'uninstalling silently while beezip mcp holds the CLI'
  if ($second.HasExited -or $first.HasExited) { Fail 'the uninstall stopped a running server' }
  if (@(Moved).Count -ne 2) { Fail "expected a second RunOnce value, for the CLI the uninstall moved: $(@(Moved).Name -join ', ')" }
  # Tauri's own key may stay: /S doesn't tick "Delete the application data".
  Write-Host 'the uninstaller removed the install folder; both servers still run from %TEMP%'

  $me = [Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()
  if ($me.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Install 'installing again' $setup.FullName
    $app = Join-Path $dir 'BeeZip.exe'
    # A file the reinstall must put back shows that it got past the check.
    $notices = Join-Path $dir 'THIRD_PARTY_NOTICES.md'
    Remove-Item $notices
    Hold $app 5
    Install 'reinstalling while SYSTEM holds BeeZip.exe' $setup.FullName
    if (-not (Test-Path $notices)) { Fail 'the reinstall gave up: it copied no files' }
    Write-Host 'the reinstall waited for it, and copied its files'
    foreach ($i in 1..100) { if (-not @([BeeZipHolders]::Of($app)).Count) { break }; Start-Sleep -Milliseconds 100 }
    Hold $app 5
    Uninstall 'uninstalling silently while SYSTEM holds BeeZip.exe'
    Write-Host 'the uninstaller waited for it, and removed the install folder'
  } else {
    Write-Host 'not an administrator: BeeZip.exe held by SYSTEM is not tried'
  }
} finally {
  if (Get-ScheduledTask $task -ErrorAction SilentlyContinue) {
    Stop-ScheduledTask $task -ErrorAction SilentlyContinue
    Unregister-ScheduledTask $task -Confirm:$false
  }
  foreach ($p in $servers) { if (-not $p.HasExited) { $p.Kill(); $p.WaitForExit(5000) | Out-Null } }
  foreach ($m in Moved) {
    Remove-ItemProperty $runOnce -Name $m.Name
    if (Test-Path $m.File) { [IO.File]::Delete($m.File) }
  }
  if (Test-Path (Join-Path $dir 'uninstall.exe')) { Start-Process (Join-Path $dir 'uninstall.exe') -ArgumentList '/S' -Wait }
  Remove-Item -Recurse -Force $work -ErrorAction SilentlyContinue
}
