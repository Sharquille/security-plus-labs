# The folder lets Support change files, but its share, the door from the network, only lets them read.
on windows "$(cat <<'END'
win "$(cat <<'PS'
$folder = 'C:\Prices'; $file = "$folder\price list.txt"
New-Item $folder -ItemType Directory | Out-Null
Set-Content $file 'Tea      3.20', 'Coffee   4.10', 'Biscuits 1.75'
icacls $folder /inheritance:r /grant 'SYSTEM:(OI)(CI)F' 'Administrators:(OI)(CI)F' 'CORNER\lab:(OI)(CI)F' 'CORNER\Support:(OI)(CI)M' 'CORNER\Shop floor:(OI)(CI)RX' | Out-Null
New-SmbShare Prices -Path $folder -FullAccess Administrators -ReadAccess 'CORNER\Support', 'CORNER\Shop floor' | Out-Null
# Two shortcuts that do what a colleague does on another computer: through the network, with their name.
Set-Content C:\lab\try.ps1 -Encoding UTF8 @'
param($who)
Add-Type -AssemblyName System.Windows.Forms
$file = '\\127.0.0.1\Prices\price list.txt'
net use \\127.0.0.1\Prices /delete /y 2>&1 | Out-Null
$said = net use \\127.0.0.1\Prices Welcome-to-Corner-26 "/user:CORNER\$who" /persistent:no 2>&1 | Out-String
if ($LASTEXITCODE) { $open = $save = 'No, access denied' }
else {
	try { $text = [IO.File]::ReadAllText($file); $open = 'Yes' } catch { $open = 'No, access denied' }
	try { [IO.File]::Open($file, 'Open', 'Write').Close(); $save = 'Yes' } catch { $save = 'No, access denied' }
}
net use \\127.0.0.1\Prices /delete /y 2>&1 | Out-Null
$window = New-Object Windows.Forms.Form -Property @{ TopMost = $true }
[Windows.Forms.MessageBox]::Show($window, ("$who works on another computer, and goes to \\shop\Prices.", '', "Open the price list:  $open", "Save the price list:   $save" -join "$([char]10)"), "Try as $who") | Out-Null
'@
$shell = New-Object -ComObject WScript.Shell
foreach ($who in 'Eva', 'Sam') {
	$link = $shell.CreateShortcut("C:\Users\Public\Desktop\Try as $who.lnk")
	$link.TargetPath = 'powershell.exe'; $link.Arguments = "-NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File C:\lab\try.ps1 $who"
	$link.IconLocation = 'imageres.dll,74'; $link.WindowStyle = 7; $link.Save()
}
Remove-Item C:\Users\Public\Desktop\Shop.url
PS
)"
END
)"
