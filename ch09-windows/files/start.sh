#!/bin/sh
# Starts Windows from the state in which windows/make.sh saved it, signed in and ready. It works on
# a new layer over that disk, so every start is the same, and nothing that you do is kept.
# With LAB_PREPARE, make.sh uses it to prepare the disk itself.
set -eu
disk=/root/disk.qcow2 how=${LAB_PREPARE:-} drive=virtio net=,restrict=on
if [ -n "$how" ]; then disk=/windows/work.qcow2
else
	qemu-img create -q -f qcow2 -b /windows/server.qcow2 -F qcow2 $disk
	set -- -incoming "exec:zstd -dcq /windows/server.state"
fi
case $how in *online*) net="" ;; esac # else Windows has no way out
case $how in *ide*) drive=ide ;; esac # until it has the driver for the faster one
case $how in *disc*)
	qemu-img create -q -f qcow2 /root/small.qcow2 1G
	set -- -drive file=/drivers.iso,media=cdrom,readonly=on -drive file=/root/small.qcow2,if=virtio ;;
esac
rm -f /screen/screen.sock
nginx
qemu-system-x86_64 -name windows -machine pc-i440fx-11.1,accel=kvm -smp 4 -m 4096 -rtc base=utc \
	-cpu host,hv_relaxed,hv_vapic,hv_spinlocks=0x1fff,hv_vpindex,hv_runtime,hv_time,hv_synic,hv_stimer \
	-drive "file=$disk,if=$drive,cache=unsafe" -usb -device usb-tablet \
	-device VGA,edid=on,xres=1280,yres=800 -vnc 127.0.0.1:0,websocket=5700 \
	-netdev "user,id=net,hostfwd=tcp:127.0.0.1:443-:443$net" -device e1000,netdev=net \
	-device virtio-serial -chardev socket,id=agent,path=/run/agent.sock,server=on,wait=off \
	-device virtserialport,chardev=agent,name=org.qemu.guest_agent.0 \
	-qmp unix:/run/qemu.sock,server=on,wait=off "$@" &
trap 'kill $!; exit' TERM
if [ -z "${LAB_PREPARE:-}" ]; then
	# Windows was saved while it stood still, so its clock is behind too.
	until win --qemu query-status 2>/dev/null | grep -q '"paused"'; do sleep 0.1; done
	win --qemu cont >/dev/null
	until win --agent guest-ping >/dev/null 2>&1; do sleep 0.3; done
	win --agent guest-set-time "{\"time\": $(date +%s)000000000}" >/dev/null
	win "$(cat /clock.ps1)"
	rm $disk # Windows keeps it open, and its space is free again as soon as Windows stops
fi
touch /ready
# It stops when Windows is shut down, after LAB_SECONDS, or when its screen was closed for an hour.
(
	end=$(($(date +%s) + ${LAB_SECONDS:-86400})) unseen=0
	while [ "$(date +%s)" -lt $end ] && { [ $unseen -lt 60 ] || [ -n "$how" ]; }; do
		sleep 60
		if netstat -tn | grep -q '127.0.0.1:5700 .*ESTABLISHED'; then unseen=0; else unseen=$((unseen + 1)); fi
	done
) &
wait -n
