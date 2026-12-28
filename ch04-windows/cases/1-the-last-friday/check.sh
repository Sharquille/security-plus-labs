said=$(on windows "$(cat <<'END'
win "$(cat <<'PS'
$all = Get-ADUser -Filter *
$here = @{}; foreach ($one in $all) { $here[$one.SamAccountName] = $one.Enabled }
if ($here['mia'] -eq $false) { 'own' }
if ($here['mia-admin'] -eq $false) { 'admin' }
if ($here.ContainsKey('mia') -and $here.ContainsKey('mia-admin')) { 'kept' }
$admins = (Get-ADGroupMember 'Domain Admins').SamAccountName
if ($here['tom'] -and $here['tom-admin'] -and $admins -contains 'tom-admin' -and $here['ana'] -and $here['ben'] -and $here['eva'] -and $here['sam']) { 'others' }
PS
)"
END
)" 2>/dev/null)
has() { echo "$said" | grep -qx "$1"; }
want "Mia's own account is off" has own
want "No other account of hers gets in either" has admin
want "Nothing was deleted" has kept
want "Everybody else can still work, and Tom is still an administrator" has others
