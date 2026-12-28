#!/bin/sh
# Makes the Windows of this lab, once. Run it on the server, which needs Docker, /dev/kvm,
# guestfish and virt-win-reg:
#
#   windows/make.sh <disk with your Windows Server, .qcow2> <QEMU's disc with drivers, .iso>
#
# It copies that disk, and only reads the original. It needs no password. It takes about ten
# minutes and 15 GB, in ~/windows-labs. Do it again when the trial of Windows has ended.
set -eu
[ -f "${1:-}" ] && [ -f "${2:-}" ] || { sed -n '2,/^set/s/^# \{0,1\}//p' "$0"; exit 1; }
original=$(realpath "$1") drivers=$(realpath "$2") home=$HOME/windows-labs lab=$(dirname "$(realpath "$0")")/..
docker ps >/dev/null 2>&1 || export DOCKER_HOST=tcp://127.0.0.1:4243 # where EVE-NG has it
[ -z "$(docker ps -q --filter name=-windows-windows 2>/dev/null)" ] || { echo "Stop the lab with Windows first." >&2; exit 1; }
name=ch03-windows-prepare
say() { echo "$(date +%H:%M:%S) $*"; }
inside() { docker exec "$name" "$@"; }
trap 'docker rm -f $name >/dev/null 2>&1 || :' EXIT
trap 'exit 1' HUP INT TERM

run() { # run <words for start.sh> starts the copy
	docker rm -f "$name" >/dev/null 2>&1 || :
	docker run -d --name "$name" --label chapter-lab=ch03-windows --device /dev/kvm --memory 5000m --cpus 6 \
		-e LAB_PREPARE="$1" -e LAB_SECONDS=1800 -v "$home:/windows" -v "$home/screen:/screen" -v "$drivers:/drivers.iso:ro" \
		ch03-windows-windows:1 >/dev/null
}
answers() { # waits for the agent in Windows
	for try in $(seq 150); do ! inside win --agent guest-ping >/dev/null 2>&1 || return 0; sleep 1; done
	echo "Windows doesn't answer." >&2; return 1
}
off() { # shuts it down as its power button does, and waits
	for try in $(seq 150); do
		[ -n "$(docker ps -q --filter "name=^$name\$")" ] || return 0
		[ $((try % 15)) != 1 ] || inside win --qemu system_powerdown >/dev/null 2>&1 || :
		sleep 1
	done
	echo "Windows doesn't shut down." >&2; return 1
}

mkdir -p "$home/screen"
chmod 711 "$home/screen"
say "Building the machine that Windows runs on"
"$lab/lab.sh" build >/dev/null
say "Copying the disk"
cp --sparse=always "$original" "$home/work.qcow2"
chmod 600 "$home/work.qcow2"
say "Starting the copy once, so that it closes properly"
run ide
sleep 20
off
say "Adding the script for its next start"
guestfish --rw -a "$home/work.qcow2" -i mkdir-p /lab : copy-in "$lab"/windows/*.ps1 "$lab/windows/index.html" /lab 2>/dev/null
virt-win-reg --merge "$home/work.qcow2" "$lab/windows/first.reg" 2>/dev/null
say "Installing the drivers and the agent"
run "ide disc"
answers
inside win 'while (Get-Service LabFirst -ErrorAction SilentlyContinue) { Start-Sleep 1 }'
say "Setting up the website and the account"
inside win '& C:\lab\prepare.ps1; cscript //nologo C:\Windows\System32\slmgr.vbs /rearm'
off
say "Registering the new trial, the only time that it is on the internet"
run online
answers
inside win 'foreach ($try in 1..24) { # Windows may be busy with it by itself already
		$trial = Get-CimInstance SoftwareLicensingProduct -Filter "PartialProductKey IS NOT NULL" | Where-Object Name -like "Windows*"
		if ($trial.LicenseStatus -eq 1) { break }
		cscript //nologo C:\Windows\System32\slmgr.vbs /ato | Out-Null; Start-Sleep 5
	}
	if ($trial.LicenseStatus -ne 1) { throw "Windows could not register its trial. Is the server on the internet?" }
	"Windows works until " + $(if ($trial.GracePeriodRemaining) { (Get-Date).AddMinutes($trial.GracePeriodRemaining).ToString("d MMMM yyyy") } else { "you stop using it" })'
off
say "Making the company's domain"
run offline
answers
inside win '& C:\lab\domain.ps1'
off
run offline
answers
inside win '& C:\lab\domain.ps1'
off
say "Starting it as the lab will"
run offline
answers
inside win 'while (-not (Test-Path C:\lab\screen.log) -or -not (Get-Process explorer -ErrorAction SilentlyContinue)) { Start-Sleep 1 }; Start-Sleep 15
	$as = New-ScheduledTaskPrincipal -UserId lab -LogonType Interactive -RunLevel Highest
	$what = New-ScheduledTaskAction powershell.exe "-NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File C:\lab\warm.ps1"
	Register-ScheduledTask LabWarm -Action $what -Principal $as | Out-Null; Start-ScheduledTask LabWarm
	while (-not (Test-Path C:\lab\warm.log)) { Start-Sleep 1 }
	Unregister-ScheduledTask LabWarm -Confirm:$false; Get-Content C:\lab\screen.log; Start-Sleep 20'
say "Saving it, signed in and ready"
inside win --qemu stop >/dev/null
inside win --qemu migrate '{"uri": "exec:zstd -q -T4 -3 -f -o /windows/work.state"}' >/dev/null
until inside win --qemu query-migrate | grep -q '"status": "completed"'; do
	! inside win --qemu query-migrate | grep -q '"status": "failed"' || { echo "Saving failed." >&2; exit 1; }
	sleep 1
done
inside win --qemu quit >/dev/null 2>&1 || :
sleep 2
mv "$home/work.qcow2" "$home/server.qcow2"
mv "$home/work.state" "$home/server.state"
say "Ready. $(du -ch "$home"/server.* | tail -1 | cut -f1) in $home"
