# Installs Tidelet, does what a user would, and takes a picture after each step.
$ErrorActionPreference = 'Stop'
$out = New-Item -ItemType Directory -Force look
$bad = @()
# This machine shows the first-run screen of Windows over everything, which takes every click.
$covered = $env:RUNNER_ARCH -eq 'ARM64'
function Hand($what, $ok) { if ($covered) { "not tried here, as the first-run screen of Windows lies over it: $what" } else { Check $what $ok } }
function Check($what, $ok) { "{0}: {1}" -f $(if ($ok) { 'ok' } else { 'BAD' }), $what; if (-not $ok) { $script:bad += $what } }

$sum = (Get-FileHash files/Tidelet-setup.exe -Algorithm SHA256).Hash.ToLower()
Check 'checksum' ((Get-Content files/SHA256SUMS -Raw) -match "$sum\s+\*?Tidelet-setup.exe")
# First the version before, which runs while the new one is put over it.
gh release download v1.1.0 -R $env:GITHUB_REPOSITORY -p Tidelet-setup.exe -D old
Start-Process -Wait old/Tidelet-setup.exe /S
$was = Join-Path $env:LOCALAPPDATA 'Programs\Tidelet'
$app = Start-Process (Join-Path $was 'tideletw.exe') -PassThru; Start-Sleep 3
"it was: $(& (Join-Path $was 'tidelet.exe') --version)"
Start-Process -Wait files/Tidelet-setup.exe /S
Check 'the old one ended' $app.HasExited
$dir = (Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\Tidelet').InstallLocation
if (-not $dir) { $dir = Join-Path $env:LOCALAPPDATA 'Programs\Tidelet' }
$t = Join-Path $dir 'tidelet.exe'
Check "installed in $dir" (Test-Path $t)
& $t --version
Check 'the new version took its place' ("$(& $t --version)" -match [regex]::Escape($env:TAG.TrimStart('v')))
Check 'in both programs' ((Get-Item (Join-Path $dir 'tideletw.exe')).LastWriteTime -eq (Get-Item $t).LastWriteTime -or (Get-Item (Join-Path $dir 'tideletw.exe')).VersionInfo.ProductVersion -match $env:TAG.TrimStart('v'))
& $t quit; Start-Sleep 1

Add-Type -AssemblyName System.Windows.Forms, System.Drawing
Add-Type @'
using System; using System.Runtime.InteropServices;
public static class In {
  [DllImport("user32.dll")] public static extern bool SetCursorPos(int x, int y);
  [DllImport("user32.dll")] public static extern void mouse_event(uint f, uint x, uint y, uint d, IntPtr e);
  [DllImport("user32.dll")] public static extern void keybd_event(byte k, byte s, uint f, IntPtr e);
}
'@
function Shot($name) {
  $b = [System.Windows.Forms.SystemInformation]::VirtualScreen
  $p = New-Object System.Drawing.Bitmap $b.Width, $b.Height
  $g = [System.Drawing.Graphics]::FromImage($p)
  $g.CopyFromScreen($b.Location, [System.Drawing.Point]::Empty, $b.Size)
  $p.Save((Join-Path $out "$name.png"))
}
function To($x, $y) { [void][In]::SetCursorPos($x, $y); [In]::mouse_event(1, 1, 0, 0, 0); Start-Sleep -Milliseconds 30 }
function Button($f) { [In]::mouse_event($f, 0, 0, 0, 0); Start-Sleep -Milliseconds 60 }
$w = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds.Width
$h = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds.Height
$m = [int]($w / 2)
"screen $w x $h, $([Environment]::OSVersion.VersionString)"

# Its files go into the pictures' folder, and it starts as if it had been used before.
$env:TIDELET_HOME = Join-Path $out 'home'
New-Item -ItemType Directory -Force (Join-Path $env:TIDELET_HOME 'config') | Out-Null
$app = Start-Process (Join-Path $dir 'tideletw.exe') -PassThru
Start-Sleep 3; Shot '0-welcome'
To $m 24; Start-Sleep 1; Shot '1-first'
& $t quit; Start-Sleep 1
Add-Content (Join-Path $env:TIDELET_HOME 'config/settings.toml') "" 
$file = Join-Path $env:TIDELET_HOME 'config/settings.toml'
$text = Get-Content $file -Raw
$plain = @"
welcomed = true
[content]
cards = ["music", "ai", "shelf", "clipboard"]
[daily]
clipboard = true
"@
Set-Content $file $plain
# A session of Claude Code, as its list would have it.
$env:CLAUDE_CONFIG_DIR = Join-Path $env:TIDELET_HOME 'claude'
New-Item -ItemType Directory -Force "$env:CLAUDE_CONFIG_DIR/sessions" | Out-Null
$ms = [DateTimeOffset]::Now.ToUnixTimeMilliseconds()
@{ pid = $PID; sessionId = 'a'; cwd = 'C:\work\shop'; startedAt = $ms; status = 'busy'; statusUpdatedAt = $ms; name = 'Fix the cart' } | ConvertTo-Json | Set-Content "$env:CLAUDE_CONFIG_DIR/sessions/$PID.json"
@{ pid = 999999; sessionId = 'b'; cwd = 'C:\work\old'; startedAt = $ms; status = 'busy'; statusUpdatedAt = $ms; name = 'Long gone' } | ConvertTo-Json | Set-Content "$env:CLAUDE_CONFIG_DIR/sessions/999999.json"
To 60 ($h - 200)
$app = Start-Process (Join-Path $dir 'tideletw.exe') -PassThru
Start-Sleep 3; Shot '2-rest'
To $m 24; Start-Sleep 1; Shot '3-hover'
To 60 ($h - 200); Start-Sleep 1
To $m 24; Button 2
for ($i = 1; $i -le 12; $i++) { To ($m + 25 * $i) (24 + 20 * $i) }
Shot '4-carried'
To ($w - 6) 300; To ($w - 5) 302; Button 4; Start-Sleep 1; Shot '5-right-edge'
foreach ($k in 0x11, 0x12, 0x54) { [In]::keybd_event($k, 0, 0, 0) }
foreach ($k in 0x54, 0x12, 0x11) { [In]::keybd_event($k, 0, 2, 0) }
Start-Sleep 1; Shot '6-shortcut'
[In]::keybd_event(0x1b, 0, 0, 0); [In]::keybd_event(0x1b, 0, 2, 0); Start-Sleep 1
& $t push 'Tests passed' --detail '142 in 9.4 s' --tone good; Check 'push' ($LASTEXITCODE -eq 0)
Start-Sleep 1; Shot '7-push'
& $t run --name Seven cmd /C exit 7; Check 'run gives the exit code on' ($LASTEXITCODE -eq 7)
& $t settings; Start-Sleep 2; Shot '8-settings'

# The settings window would lie in the way, and the island is at the right edge.
& $t quit; Start-Sleep 1; Set-Content $file $plain; To 60 ($h - 100)
$app = Start-Process (Join-Path $dir 'tideletw.exe') -PassThru; Start-Sleep 3
$said = & $t sessions; $said
Check 'the open session is listed, and the dead one is not' ("$said" -match 'working.*Fix the cart' -and "$said" -notmatch 'gone')

function Peer { powershell -NoProfile -ExecutionPolicy Bypass -STA -File tests/peer.ps1 @args }
Set-Clipboard 'first'; Start-Sleep 2
Check 'a slow copy' ((Peer hold second 2500) -eq 'True'); Start-Sleep 2
Peer secret hunter2; Start-Sleep 2
Set-Clipboard "third`r`nline"; Start-Sleep 2
& $t open clipboard; Start-Sleep 1; Shot '9-clipboard'
To $m 139; Start-Sleep -Milliseconds 300; Button 2; Button 4; Start-Sleep 1
Hand 'the oldest copy comes back, so three were kept and no secret' ((Get-Clipboard -Raw) -eq 'first')
& $t close; To 60 ($h - 100); Start-Sleep 1

$give = Join-Path $env:TIDELET_HOME 'given file.txt'; Set-Content $give 'x'
$log = Join-Path $env:TIDELET_HOME 'drag.log'; Set-Content $log ''
$peer = Start-Process powershell -ArgumentList '-NoProfile', '-ExecutionPolicy', 'Bypass', '-STA', '-File', 'tests/peer.ps1', 'window', "`"$give`"", "`"$log`"" -PassThru
Start-Sleep 6; Shot '10-peer'
function Carry($x, $y, $tx, $ty) {
  To $x $y; Start-Sleep -Milliseconds 300; Button 2
  for ($i = 1; $i -le 20; $i++) { To ([int]($x + ($tx - $x) * $i / 20)) ([int]($y + ($ty - $y) * $i / 20)) }
  for ($i = 0; $i -lt 20; $i++) { To ($tx + $i % 2) $ty }
}
Carry 130 450 $m 24; Shot '11-over'; To $m 100; To ($m + 1) 100; Start-Sleep -Milliseconds 300; Button 4; Start-Sleep 1; Shot '12-shelved'
& $t close; To 60 ($h - 100); Start-Sleep 1; & $t open shelf; Start-Sleep 1; Shot '13-shelf'
Carry ($m - 140) 100 340 450; Button 4; Start-Sleep 1; Shot '14-out'
$said = Get-Content $log -Raw; $said
Hand 'a file dragged onto the island' ($said -match 'taken: Copy')
Hand 'and out of it again' ($said -match 'got: .*given file.txt')
Check 'it is still where it was' (Test-Path $give)
Stop-Process $peer -ErrorAction SilentlyContinue
& $t close; To 60 ($h - 100); Start-Sleep 2

# Much use in a short time, and what is left of it.
$app.Refresh(); $before = $app.PrivateMemorySize64 / 1MB; $handles = $app.HandleCount
for ($i = 1; $i -le 60; $i++) {
  & $t push "Round $i" --id r --detail "$i of 60" --progress ($i * 1.6); & $t open @('music', 'ai', 'shelf', 'clipboard')[$i % 4]; & $t close
}
& $t done r; Start-Sleep 5; $app.Refresh()
"after 60 rounds: {0:n1} MB, was {1:n1}; handles {2}, was {3}" -f ($app.PrivateMemorySize64 / 1MB), $before, $app.HandleCount, $handles
Check 'memory does not grow with use' (($app.PrivateMemorySize64 / 1MB) -lt $before + 12)
Check 'nor do handles' ($app.HandleCount -lt $handles + 30)
$busy = $app.TotalProcessorTime.TotalSeconds; Start-Sleep 20; $app.Refresh()
"at rest, with a session at work: {0:n2} % of a processor" -f (($app.TotalProcessorTime.TotalSeconds - $busy) * 5)
$app.Refresh()
"memory {0:n1} MB, processor {1:n2} s" -f ($app.WorkingSet64 / 1MB), $app.TotalProcessorTime.TotalSeconds
& $t quit; Start-Sleep 1
Check 'it quits' $app.HasExited
$log = Join-Path $env:TIDELET_HOME 'cache/tidelet.log'
if (Test-Path $log) { Get-Content $log }
$env:TIDELET_HOME = $null
# A command that still runs through it holds the program, which cannot be deleted then.
$held = Start-Process $t -ArgumentList 'run', 'ping', '-n', '40', '127.0.0.1' -PassThru -WindowStyle Hidden; Start-Sleep 1
"held: $(-not $held.HasExited)"
Start-Process -Wait (Join-Path $dir 'uninstall.exe') '/S'
# It goes on by itself after it started, and may have to wait for a file.
for ($i = 0; $i -lt 20 -and (Test-Path $dir); $i++) { Start-Sleep 1 }
"gone after $i s"; if (Test-Path $dir) { Get-ChildItem $dir; Get-Process tidelet* }
Get-ChildItem $env:TEMP -Filter *.tmp -File | Where-Object Length -gt 3MB | ForEach-Object { "moved out of the way: $($_.Name)" }
Check 'nothing is left after removing it' (-not (Test-Path $dir))
Remove-Item -Recurse -Force (Join-Path $out 'home')
if ($bad) { throw "not as it should be: $($bad -join ', ')" }
