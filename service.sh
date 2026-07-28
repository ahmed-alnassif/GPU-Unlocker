#!/system/bin/sh

MODDIR=${0%/*}
STATE_FILE="$MODDIR/state"
THERMAL="/sys/class/thermal/cooling_device2/cur_state"
DEVFREQ="/sys/devices/platform/soc/13000000.mali/devfreq/13000000.mali/max_freq"
TARGET="1400000000"

wait_until_login() {
    while [ "$(getprop sys.boot_completed)" != "1" ]; do
        sleep 1
    done
}

wait_until_login

[ ! -f "$STATE_FILE" ] && echo "1" > "$STATE_FILE"

STATE=$(cat "$STATE_FILE" 2>/dev/null)
if [ "$STATE" = "1" ]; then
    THERMAL_STATE=$(cat "$THERMAL" 2>/dev/null)
    if [ -n "$THERMAL_STATE" ] && [ "$THERMAL_STATE" != "0" ]; then
        echo 0 > "$THERMAL" 2>/dev/null
        echo "$TARGET" > "$DEVFREQ" 2>/dev/null
    fi
fi

sh $MODDIR/update-desc.sh &

while true; do
    STATE=$(cat "$STATE_FILE" 2>/dev/null)

    if [ "$STATE" = "1" ]; then
        THERMAL_STATE=$(cat "$THERMAL" 2>/dev/null)
        if [ -n "$THERMAL_STATE" ] && [ "$THERMAL_STATE" != "0" ]; then
            echo 0 > "$THERMAL" 2>/dev/null
            echo "$TARGET" > "$DEVFREQ" 2>/dev/null
            sh $MODDIR/update-desc.sh &
        fi
    fi

    sleep 5
done &
