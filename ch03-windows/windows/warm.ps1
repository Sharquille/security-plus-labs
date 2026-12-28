# Opens what the case needs once, and closes it again. After that it opens at once.
Start-Process "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe" 'about:blank'
Start-Process "$env:windir\System32\inetsrv\InetMgr.exe"
Start-Process "$env:windir\System32\mmc.exe" "$env:windir\System32\certlm.msc"
foreach ($tool in 'dsa.msc', 'gpmc.msc', 'eventvwr.msc') { Start-Process "$env:windir\System32\mmc.exe" "$env:windir\System32\$tool" }
Start-Sleep 25
Get-Process msedge, InetMgr, mmc -ErrorAction SilentlyContinue | ForEach-Object { $_.CloseMainWindow() | Out-Null }
Start-Sleep 3
'done' | Out-File C:\lab\warm.log
