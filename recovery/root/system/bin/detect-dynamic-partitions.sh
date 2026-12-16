#!/system/bin/sh

SYS_DEV="/dev/block/bootdevice/by-name/system"
[ -e "$SYS_DEV" ] || SYS_DEV="/dev/block/by-name/system"

if [ -e "$SYS_DEV" ] && dd if="$SYS_DEV" bs=256k count=1 2>/dev/null | strings | grep -q xiaomi_dynamic_partitions; then
    # Dynamic partitions
    if ! grep -q "wait,logical" /system/etc/recovery.fstab 2>/dev/null; then
        cat /system/etc/recovery.fstab.dynamic >> /system/etc/recovery.fstab
    fi
else
    # Normal non-dynamic partitions
    if ! grep -q "^/system_root" /system/etc/twrp.flags 2>/dev/null; then
        cat /system/etc/twrp.flags.normal >> /system/etc/twrp.flags
    fi
fi
