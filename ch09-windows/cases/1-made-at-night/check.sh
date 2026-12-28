said=$(on windows "$(cat <<'END'
win "$(cat <<'PS'
$here = @{}; foreach ($one in Get-ADUser -Filter *) { $here[$one.SamAccountName] = $one.Enabled }
if (-not $here['helpdesk'] -and -not $here['svc-print']) { 'made' }
if (-not $here['tom-admin']) { 'maker' }
$log = @(Get-WinEvent -FilterHashtable @{ LogName = 'Security'; Id = 4720 } -ErrorAction SilentlyContinue | Where-Object { $_.Properties[4].Value -eq 'tom-admin' })
if ($here.ContainsKey('helpdesk') -and $here.ContainsKey('svc-print') -and $here.ContainsKey('tom-admin') -and $log.Count -ge 2) { 'kept' }
if ($here['tom'] -and $here['ana'] -and $here['ben'] -and $here['eva'] -and $here['mia'] -and $here['sam']) { 'others' }
PS
)"
END
)" 2>/dev/null)
has() { echo "$said" | grep -qx "$1"; }
want "Every account that was made that night is off" has made
want "The account that made them is off too" has maker
want "The accounts and the log are still there, for whoever investigates" has kept
want "Everybody can still do their daily work" has others
