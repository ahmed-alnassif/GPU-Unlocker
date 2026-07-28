#!/system/bin/sh

MODDIR=${0%/*}
STATE_FILE="$MODDIR/state"
THERMAL_PATH="/sys/class/thermal/cooling_device2/cur_state"

get_mode() {
    STATE=$(cat "$STATE_FILE" 2>/dev/null || echo "0")

    if [ "$STATE" = "1" ]; then
        echo "1"
    else
        echo "0"
    fi
}

get_mode_name() {
    case "$1" in
        0) echo "[🔒 Locked - System managed]" ;;
        1) echo "[🔥 Unlocked - Full 1.4 GHz]" ;;
        *) echo "❓ Unknown" ;;
    esac
}

DESC="Unlock Mali-G615 GPU to full 1.4 GHz on POCO X6 Pro HyperOS"

if [ -f "$THERMAL_PATH" ]; then
    CURRENT=$(get_mode)
    MODE_NAME=$(get_mode_name "$CURRENT")
    string="description=${MODE_NAME} ${DESC}"
else
    string="description=[❌ GPU interface not found] ${DESC}"
fi

if [ -f "$MODDIR/module.prop" ]; then
    sed "s/^description=.*/${string}/g" "$MODDIR/module.prop" > "$MODDIR/module.prop.tmp"
    grep -q "^description=" "$MODDIR/module.prop.tmp" && cat "$MODDIR/module.prop.tmp" > "$MODDIR/module.prop"
    rm -f "$MODDIR/module.prop.tmp"
    echo "$string"
else
    echo "module.prop not found"
fi
