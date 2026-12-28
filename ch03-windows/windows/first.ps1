# Runs once, when the copy of Windows starts for the first time. It installs the drivers and the
# agent from QEMU's own disc. From then on, files/win.py can do the rest.
Start-Transcript C:\lab\first.log
$disc = (Get-Volume | Where-Object { $_.DriveType -eq 'CD-ROM' -and (Test-Path "$($_.DriveLetter):\guest-agent") }).DriveLetter + ':'
foreach ($driver in 'vioserial\2k22\amd64\vioser.inf', 'viostor\2k22\amd64\viostor.inf') { pnputil /add-driver "$disc\$driver" /install }
Start-Process msiexec -Wait -ArgumentList "/i $disc\guest-agent\qemu-ga-x86_64.msi /qn /norestart /l* C:\lab\agent.log"
sc.exe delete LabFirst
Get-Service QEMU-GA
Stop-Transcript
