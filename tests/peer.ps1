# Run with the PowerShell that is part of Windows: powershell -STA -File peer.ps1 ...
param($what, $a, $b)
$ErrorActionPreference = 'Stop'
Add-Type -Path "$PSScriptRoot/peer.cs" -ReferencedAssemblies System.Windows.Forms, System.Drawing
switch ($what) {
  'hold' { [Peer]::Hold($a, [int]$b) }
  'secret' { [Peer]::Secret($a) }
  'window' { [Peer]::Window($a, $b) }
}
