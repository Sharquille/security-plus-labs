# Three people go to the share over the network, each with their own name.
said=$(on windows "$(cat <<'END'
win "$(cat <<'PS'
$password = ConvertTo-SecureString 'Welcome-to-Corner-26' -AsPlainText -Force
foreach ($who in 'eva', 'sam', 'ana') {
	try {
		New-PSDrive P FileSystem '\\127.0.0.1\Prices' -Credential (New-Object pscredential "CORNER\$who", $password) | Out-Null
		$file = '\\127.0.0.1\Prices\price list.txt'
		try { [IO.File]::ReadAllText($file) | Out-Null; "$who opens" } catch {}
		try { [IO.File]::Open($file, 'Open', 'Write').Close(); "$who saves" } catch {}
	} catch {}
	Remove-PSDrive P -Force -ErrorAction SilentlyContinue
	cmd /c 'net use \\127.0.0.1\Prices /delete /y >nul 2>&1'
}
'end'
PS
)"
END
)" 2>/dev/null)
has() { echo "$said" | grep -qx "$1"; }
hasnt() { has end && ! has "$1"; }
want "Eva can save the price list" has "eva saves"
want "Sam from the shop floor can open it" has "sam opens"
want "Sam still can't change the prices" hasnt "sam saves"
want "Ana from finance still can't open it" hasnt "ana opens"
