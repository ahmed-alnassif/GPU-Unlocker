#!/system/bin/sh

MODDIR=${0%/*}
STATE_FILE="$MODDIR/state"
THERMAL="/sys/class/thermal/cooling_device2/cur_state"
DEVFREQ="/sys/devices/platform/soc/13000000.mali/devfreq/13000000.mali/max_freq"
AVAILABLE_FREQUENCIES="/sys/devices/platform/soc/13000000.mali/devfreq/13000000.mali/available_frequencies"
TARGET="$MODDIR/max_freq"
DEFAULT_FREQ="1400000000"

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

get_max_freq(){
    [ ! -f "$TARGET" ] && echo "$DEFAULT_FREQ" > "$TARGET"

    local max_freq_hz=$(cat "$TARGET" 2>/dev/null)
    local max_freq_mhz=$((max_freq_hz / 1000000))

    echo "$max_freq_mhz"
}

if [ ! -f "$STATE_FILE" ]; then
    echo "1" > "$STATE_FILE"
fi

STATE=$(cat "$STATE_FILE")

if [ "$STATE" = "0" ]; then
    echo "1" > "$STATE_FILE"
    echo 0 > "$THERMAL" 2>/dev/null
    set_max_freq
    echo "✅ GPU Unlocked to $(get_max_freq) MHz"
else
    echo "0" > "$STATE_FILE"
    echo "❄️ GPU Locked (System Managed)"
fi

sh $MODDIR/update-desc.sh &
