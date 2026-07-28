#!/system/bin/sh

MODDIR=${0%/*}
STATE_FILE="$MODDIR/state"
THERMAL="/sys/class/thermal/cooling_device2/cur_state"
DEVFREQ="/sys/devices/platform/soc/13000000.mali/devfreq/13000000.mali/max_freq"
AVAILABLE_FREQUENCIES="/sys/devices/platform/soc/13000000.mali/devfreq/13000000.mali/available_frequencies"
TARGET="$MODDIR/max_freq"
DEFAULT_FREQ="1400000000"

wait_until_login() {
    while [ "$(getprop sys.boot_completed)" != "1" ]; do
        sleep 1
    done
}

wait_until_login

set_max_freq(){
    [ ! -f "$TARGET" ] && echo "$DEFAULT_FREQ" > "$TARGET"

    local current_target=$(cat "$TARGET" 2>/dev/null)
    [ -z "$current_target" ] && return 1

    if [ -f "$AVAILABLE_FREQUENCIES" ]; then
        local available=$(cat "$AVAILABLE_FREQUENCIES" 2>/dev/null)

        if ! echo "$available" | grep -q -w "$current_target"; then
            echo "$DEFAULT_FREQ" > "$TARGET"
            echo "Warning: Target frequency not available. Reset to default: $DEFAULT_FREQ"
        else
            echo "Target frequency $current_target is valid"
        fi
    else
        echo "Warning: Available frequencies file not found"
        return 1
    fi

    cat "$TARGET" > "$DEVFREQ" 2>/dev/null
}

[ ! -f "$STATE_FILE" ] && echo "1" > "$STATE_FILE"

STATE=$(cat "$STATE_FILE" 2>/dev/null)
if [ "$STATE" = "1" ]; then
    THERMAL_STATE=$(cat "$THERMAL" 2>/dev/null)
    if [ -n "$THERMAL_STATE" ] && [ "$THERMAL_STATE" != "0" ]; then
        echo 0 > "$THERMAL" 2>/dev/null
        set_max_freq
    fi
fi

sh $MODDIR/update-desc.sh &

while true; do
    STATE=$(cat "$STATE_FILE" 2>/dev/null)

    if [ "$STATE" = "1" ]; then
        THERMAL_STATE=$(cat "$THERMAL" 2>/dev/null)
        CURRENT_DEVFREQ=$(cat "$DEVFREQ" 2>/dev/null)
        TARGET_FREQ=$(cat "$TARGET" 2>/dev/null)

        if [ "$THERMAL_STATE" != "0" ] || [ "$CURRENT_DEVFREQ" != "$TARGET_FREQ" ]; then
            echo 0 > "$THERMAL" 2>/dev/null
            set_max_freq
            sh $MODDIR/update-desc.sh &
        fi
    fi

    sleep 5
done &
