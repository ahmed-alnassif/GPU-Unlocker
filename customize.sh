#!/system/bin/sh

MODDIR=${0%/*}

# Set permissions
set_perm_recursive $MODPATH 0 0 0755 0644

ln -s "/sys/devices/platform/soc/13000000.mali/devfreq/13000000.mali/available_frequencies" "$MODPATH/available_frequencies"

ui_print "- GPU Unlocker installed!"
ui_print "- Use action button to toggle"
