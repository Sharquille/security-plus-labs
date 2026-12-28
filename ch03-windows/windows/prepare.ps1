# Turns the copy into the lab's server: the shop's website, and an account that signs in by itself.
# That account only exists in this copy, which has no way in or out, so its password is no secret.
$name = 'lab'; $password = 'Tea-and-biscuits-7'
tzutil /s UTC
if ($env:COMPUTERNAME -ne 'SHOP') { Rename-Computer SHOP -WarningAction SilentlyContinue }
if (-not (Get-LocalUser $name -ErrorAction SilentlyContinue)) {
	New-LocalUser $name -Password (ConvertTo-SecureString $password -AsPlainText -Force) -PasswordNeverExpires | Out-Null
	Add-LocalGroupMember Administrators $name
}

function put($key, $values) {
	if (-not (Test-Path $key)) { New-Item $key -Force | Out-Null }
	foreach ($one in $values.Keys) { Set-ItemProperty $key $one $values[$one] }
}
put 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon' @{ AutoAdminLogon = '1'; ForceAutoLogon = '1'; DefaultUserName = $name; DefaultPassword = $password; DefaultDomainName = '.' }
# No questions that have nothing to do with the case: no lock, no "are you sure", no welcome screens.
put 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System' @{ ConsentPromptBehaviorAdmin = 0; PromptOnSecureDesktop = 0; InactivityTimeoutSecs = 0; DisableLockWorkstation = 1 }
put 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization' @{ NoLockScreen = 1 }
put 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\OOBE' @{ DisablePrivacyExperience = 1 }
put 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Server\ServerManager' @{ DoNotOpenAtLogon = 1 }
put 'HKLM:\SOFTWARE\Microsoft\ServerManager' @{ DoNotOpenServerManagerAtLogon = 1 }
put 'HKLM:\SYSTEM\CurrentControlSet\Control\Network\NewNetworkWindowOff' @{}
put 'HKLM:\SOFTWARE\Policies\Microsoft\Edge' @{ HideFirstRunExperience = 1; BackgroundModeEnabled = 0; StartupBoostEnabled = 0; BrowserSignin = 0; SyncDisabled = 1; HubsSidebarEnabled = 0; DefaultBrowserSettingEnabled = 0; NewTabPageContentEnabled = 0; PersonalizationReportingEnabled = 0; MetricsReportingEnabled = 0; ShowRecommendationsEnabled = 0; HideRestoreDialogEnabled = 1; NewTabPageLocation = 'about:blank' }
powercfg /change monitor-timeout-ac 0; powercfg /change standby-timeout-ac 0; powercfg /hibernate off
# It has no internet, so nothing can be updated. Edge must also stay as the steps describe it.
foreach ($service in 'wuauserv', 'UsoSvc', 'edgeupdate', 'edgeupdatem', 'DiagTrack', 'MapsBroker', 'Spooler') {
	if (Get-Service $service -ErrorAction SilentlyContinue) { Stop-Service $service -Force -ErrorAction SilentlyContinue; Set-Service $service -StartupType Disabled }
}
Get-ScheduledTask -TaskName 'MicrosoftEdgeUpdate*', 'ServerManager' -ErrorAction SilentlyContinue | Disable-ScheduledTask | Out-Null

# The website.
Install-WindowsFeature Web-Server -IncludeManagementTools | Out-Null
Import-Module WebAdministration
New-Item C:\shop -ItemType Directory -Force | Out-Null
Copy-Item C:\lab\index.html C:\shop\index.html
Get-Website | Where-Object Name -ne 'Shop' | Remove-Website
if (-not (Get-Website 'Shop')) { New-Website 'Shop' -PhysicalPath C:\shop -Port 443 -Ssl | Out-Null }
$hosts = "$env:windir\System32\drivers\etc\hosts"
if (-not (Select-String -Quiet '\bshop$' $hosts)) { Add-Content $hosts "`r`n127.0.0.1 shop" }
Set-Content C:\Users\Public\Desktop\Shop.url "[InternetShortcut]`r`nURL=https://shop/"

# The screen, in the size that fits a browser tab. Windows does it at each sign-in.
put 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run' @{ LabScreen = 'powershell.exe -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File C:\lab\screen.ps1' }
Get-WindowsFeature Web-Server, Web-Mgmt-Console | Format-Table Name, InstallState -HideTableHeaders
