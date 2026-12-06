#!/system/bin/sh
# The CHSC6540 driver starts a 3 s ESD work item that issues three DSI reads,
# each able to block ~1 s and stall the UI. Clear the control node once the
# driver has probed (the module itself is loaded by TWRP at startup).
LOG=/tmp/k901_esd.log
{
	i=0
	while [ $i -lt 40 ]; do
		P=$(find /sys/devices -name tlsc_esd_ctl 2>/dev/null | head -n 1)
		[ -n "$P" ] && break
		i=$((i + 1))
		sleep 0.25 2>/dev/null || sleep 1
	done
	for P in $(find /sys/devices -name tlsc_esd_ctl 2>/dev/null); do
		echo 0 > "$P" 2>/dev/null
		echo "$P=[$(cat $P 2>/dev/null)]"
	done
	echo "esd done, waited=$i"
} >> $LOG 2>&1
