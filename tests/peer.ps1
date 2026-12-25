param($file, $log)
Add-Type -AssemblyName System.Windows.Forms, System.Drawing
Add-Type -Path "$PSScriptRoot/peer.cs" -ReferencedAssemblies System.Windows.Forms, System.Drawing
[Peer]::Window($file, $log)
