#!/bin/zsh
set -eu
export LC_ALL=C

# Let the native startup scan and auto-join finish first.
/bin/sleep 20
boot_seconds=$(/usr/sbin/sysctl -n kern.boottime | /usr/bin/awk '{ gsub(/,/, "", $4); print $4 }')
if [[ "$boot_seconds" == <-> ]]; then
    remaining=$((50 - $(/bin/date +%s) + boot_seconds))
    if ((remaining > 0 && remaining <= 50)); then
        /bin/sleep "$remaining"
    fi
fi

device=$(/usr/sbin/networksetup -listallhardwareports | /usr/bin/awk '
    /^Hardware Port: Wi-Fi$/ { wifi = 1; next }
    wifi && /^Device:/ { print $2; exit }
')
[[ -n "$device" ]] || exit 0

# The radio preference can say On even after the driver failed to start.
# Retry only if the driver recorded STOPPED (e7) after its last READY (e6).
last_event=$(/usr/sbin/ioreg -rc AirportItlwm -d1 -w0 | /usr/bin/awk '
    /"ItlwmWCLTrace" = / {
        split($0, trace, "\"")
        count = split(trace[4], events, /; /)
        for (i = 1; i <= count; i++) {
            split(events[i], event, / +/)
            if (event[2] == "e6" || event[2] == "e7" || event[2] == "e8")
                latest = event[2]
        }
        print latest
        exit
    }
')
[[ "$last_event" == e7 ]] || exit 0
[[ $(/usr/sbin/networksetup -getairportpower "$device") == *': On' ]] || exit 0
[[ $(/sbin/ifconfig "$device" | /usr/bin/awk '/status:/ { print $2 }') == inactive ]] || exit 0

session=$(/usr/sbin/sysctl -n kern.bootsessionuuid)
temp_dir=$(/usr/bin/getconf DARWIN_USER_TEMP_DIR)
[[ -n "$temp_dir" ]] || exit 0
once="$temp_dir/forbiddenitlwm-wifi-recovery-$session"
/bin/mkdir -m 700 "$once" 2>/dev/null || exit 0
/usr/bin/logger -t forbiddenitlwm-wifi-recovery "Driver stopped with Wi-Fi on; retrying startup on $device"
trap '/usr/sbin/networksetup -setairportpower "$device" on' EXIT
trap 'exit 1' HUP INT TERM
/usr/sbin/networksetup -setairportpower "$device" off
/bin/sleep 2
/usr/sbin/networksetup -setairportpower "$device" on
trap - EXIT HUP INT TERM
