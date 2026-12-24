# Installs Tidelet, does what a user would, and takes a picture after each step.
$ErrorActionPreference = 'Stop'
$out = New-Item -ItemType Directory -Force look
$bad = @()
function Check($what, $ok) { "{0}: {1}" -f $(if ($ok) { 'ok' } else { 'BAD' }), $what; if (-not $ok) { $script:bad += $what } }

$sum = (Get-FileHash files/Tidelet-setup.exe -Algorithm SHA256).Hash.ToLower()
Check 'checksum' ((Get-Content files/SHA256SUMS -Raw) -match "$sum\s+\*?Tidelet-setup.exe")
Start-Process -Wait files/Tidelet-setup.exe /S
$dir = (Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\Tidelet').InstallLocation
if (-not $dir) { $dir = Join-Path $env:LOCALAPPDATA 'Programs\Tidelet' }
$t = Join-Path $dir 'tidelet.exe'
Check "installed in $dir" (Test-Path $t)
& $t --version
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
Set-Content $file ("welcomed = true`n" + ($text -replace '(?m)^welcomed.*$', ''))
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
$app.Refresh()
"memory {0:n1} MB, processor {1:n2} s" -f ($app.WorkingSet64 / 1MB), $app.TotalProcessorTime.TotalSeconds
& $t quit; Start-Sleep 1
Check 'it quits' $app.HasExited
$log = Join-Path $env:TIDELET_HOME 'cache/tidelet.log'
if (Test-Path $log) { Get-Content $log }
$env:TIDELET_HOME = $null
Start-Process -Wait (Join-Path $dir 'uninstall.exe') '/S'
Start-Sleep 3
Check 'nothing is left after removing it' (-not (Test-Path $t))
Remove-Item -Recurse -Force (Join-Path $out 'home')
if ($bad) { throw "not as it should be: $($bad -join ', ')" }
