# Sam's account gets wrong passwords, as an attacker would try them, and is opened again.
said=$(on windows "$(cat <<'END'
win "$(cat <<'PS'
Add-Type -AssemblyName System.DirectoryServices.Protocols
function signin($password) {
	$to = New-Object DirectoryServices.Protocols.LdapConnection 'localhost'
	$to.AuthType = 'Ntlm'; $to.Credential = New-Object Net.NetworkCredential 'sam', $password, 'CORNER'
	try { $to.Bind(); $true } catch { $false } finally { $to.Dispose() }
}
Unlock-ADAccount sam
if (signin 'Welcome-to-Corner-26') { 'right' }
if (-not (signin 'tea') -and -not (signin 'cake') -and (signin 'Welcome-to-Corner-26')) { 'typo' }
Unlock-ADAccount sam
foreach ($n in 1..10) { signin "guess-$n" | Out-Null }
if ((Get-ADUser sam -Properties LockedOut).LockedOut) { 'locked' }
Unlock-ADAccount sam
if ((Get-ADDefaultDomainPasswordPolicy).LockoutDuration.TotalMinutes -gt 0) { 'ends' }
PS
)"
END
)" 2>/dev/null)
has() { echo "$said" | grep -qx "$1"; }
want "The right password opens an account" has right
want "An account locks before ten wrong passwords" has locked
want "Two typing mistakes lock nobody out" has typo
want "A locked account opens again by itself" has ends
