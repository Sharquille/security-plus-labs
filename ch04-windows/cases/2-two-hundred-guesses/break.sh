# The rule exists, but it hangs on the folder Staff. For the accounts of a domain, Windows only
# uses password and lockout rules that hang on the domain itself.
on windows "$(cat <<'END'
win "$(cat <<'PS'
Import-Module GroupPolicy
$rule = New-GPO 'Lock after five mistakes'
$place = "$env:windir\SYSVOL\domain\Policies\{$($rule.Id)}"
$edit = "$place\Machine\Microsoft\Windows NT\SecEdit"
New-Item $edit -ItemType Directory -Force | Out-Null
Set-Content "$edit\GptTmpl.inf" -Encoding Unicode '[Unicode]', 'Unicode=yes', '[System Access]', 'LockoutBadCount = 5', 'ResetLockoutCount = 30', 'LockoutDuration = 30', '[Version]', 'signature="$CHICAGO$"', 'Revision=1'
Set-Content "$place\GPT.INI" -Encoding Ascii '[General]', 'Version=1', 'displayName=New Group Policy Object'
Set-ADObject $rule.Path -Replace @{ versionNumber = 1; gPCMachineExtensionNames = '[{827D319E-6EAC-11D2-A4EA-00C04F79F83A}{803E14A0-B4FB-11D0-A0D0-00A0C90F574B}]' }
$rule | New-GPLink -Target 'OU=Staff,DC=corner,DC=lan' | Out-Null
PS
)"
END
)"
