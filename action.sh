#!/system/bin/sh

MODDIR=${0%/*}
STATE_FILE="$MODDIR/state"
THERMAL="/sys/class/thermal/cooling_device2/cur_state"
DEVFREQ="/sys/devices/platform/soc/13000000.mali/devfreq/13000000.mali/max_freq"
TARGET="1400000000"

if [ ! -f "$STATE_FILE" ]; then
    echo "1" > "$STATE_FILE"
fi

STATE=$(cat "$STATE_FILE")

if [ "$STATE" = "0" ]; then
    echo "1" > "$STATE_FILE"
    echo 0 > "$THERMAL" 2>/dev/null
    echo "$TARGET" > "$DEVFREQ" 2>/dev/null
    echo "✅ GPU Unlocked to 1.4 GHz"
else
    echo "0" > "$STATE_FILE"
    echo "❄️ GPU Locked (System Managed)"
fi

sh $MODDIR/update-desc.sh &
