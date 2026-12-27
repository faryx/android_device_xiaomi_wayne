#!/system/bin/sh

LOGFILE="/tmp/recovery.log"
SYS_DEV="/dev/block/bootdevice/by-name/system"
[ -e "$SYS_DEV" ] || SYS_DEV="/dev/block/by-name/system"

is_dynamic_super() {
    [ -e "$SYS_DEV" ] || return 1

    # Primary/backup liblp LpMetadataGeometry magic is 0x616c4467 (little-endian bytes 67 44 6c 61)
    # located at offset 4096 (primary) and 8192 (backup) on the super metadata device.
    MAGIC_PRI=$(dd if="$SYS_DEV" bs=4096 skip=1 count=1 2>/dev/null | od -An -tx1 -N4 2>/dev/null | tr -d ' \t\r\n')
    MAGIC_BAK=$(dd if="$SYS_DEV" bs=4096 skip=2 count=1 2>/dev/null | od -An -tx1 -N4 2>/dev/null | tr -d ' \t\r\n')
    if [ "$MAGIC_PRI" = "67446c61" ] || [ "$MAGIC_BAK" = "67446c61" ]; then
        return 0
    fi

    # Fallback check for retrofit dynamic partition group strings
    if dd if="$SYS_DEV" bs=256k count=1 2>/dev/null | strings | grep -qE "xiaomi_dynamic_partitions|qti_dynamic_partitions|sdm660_dynamic_partitions"; then
        return 0
    fi

    return 1
}

if is_dynamic_super; then
    echo "I:detect-dynamic-partitions: Detected retrofit dynamic partitions on $SYS_DEV" >> "$LOGFILE"
    setprop twrp.wayne.partition_mode dynamic
    if ! grep -q "wait,logical" /system/etc/recovery.fstab 2>/dev/null; then
        printf "\n" >> /system/etc/recovery.fstab
        cat /system/etc/recovery.fstab.dynamic >> /system/etc/recovery.fstab
    fi
else
    echo "I:detect-dynamic-partitions: Detected standard non-dynamic partitions on $SYS_DEV" >> "$LOGFILE"
    setprop twrp.wayne.partition_mode normal
    if ! grep -q "^/dev/block/bootdevice/by-name/system" /system/etc/recovery.fstab 2>/dev/null; then
        printf "\n" >> /system/etc/recovery.fstab
        cat /system/etc/recovery.fstab.normal >> /system/etc/recovery.fstab
    fi
    if ! grep -q "^/system_root" /system/etc/twrp.flags 2>/dev/null; then
        printf "\n" >> /system/etc/twrp.flags
        cat /system/etc/twrp.flags.normal >> /system/etc/twrp.flags
    fi
    # Only expose /cust mountable entry if cust holds a valid filesystem (avoid invalid-argument mount errors after switching from dynamic ROMs)
    CUST_DEV="/dev/block/bootdevice/by-name/cust"
    if [ -e "$CUST_DEV" ] && blkid "$CUST_DEV" 2>/dev/null | grep -qE 'TYPE="(ext4|erofs|f2fs)"'; then
        if ! grep -q "^/cust" /system/etc/twrp.flags 2>/dev/null; then
            echo '/cust           ext4    /dev/block/bootdevice/by-name/cust                                                          flags=display="Cust";backup=0;wipeingui' >> /system/etc/twrp.flags
        fi
    fi
fi
