#!/system/bin/sh

MODDIR=${0%/*}

# Set permissions
set_perm_recursive $MODPATH 0 0 0755 0644

ui_print "- GPU Unlocker installed!"
ui_print "- Use action button to toggle"
