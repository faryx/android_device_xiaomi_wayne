#!/system/bin/sh

LOGFILE="/tmp/recovery.log"
RAWDUMP="/dev/block/bootdevice/by-name/rawdump"
MODEM="/dev/block/bootdevice/by-name/modem"
[ -e "$RAWDUMP" ] || RAWDUMP="/dev/block/by-name/rawdump"
[ -e "$MODEM" ] || MODEM="/dev/block/by-name/modem"

if [ ! -e "$RAWDUMP" ]; then
    echo "I:formatdata: rawdump block device not found, skipping /metadata format" >> "$LOGFILE"
    exit 0
fi

RAWDUMP_REAL=$(readlink -f "$RAWDUMP")
MODEM_REAL=$(readlink -f "$MODEM" 2>/dev/null)

# Safety guard: never touch modem (mmcblk0p56)
if [ -z "$RAWDUMP_REAL" ] || [ "$RAWDUMP_REAL" = "$MODEM_REAL" ]; then
    echo "E:formatdata: Refusing to format invalid/modem path ($RAWDUMP_REAL)" >> "$LOGFILE"
    exit 1
fi

echo "I:formatdata: Formatting /metadata ($RAWDUMP_REAL) as ext4..." >> "$LOGFILE"
umount /metadata 2>/dev/null || true
umount "$RAWDUMP_REAL" 2>/dev/null || true

if /system/bin/mke2fs -t ext4 -F "$RAWDUMP_REAL" >> "$LOGFILE" 2>&1; then
    echo "I:formatdata: Successfully formatted /metadata ($RAWDUMP_REAL) as ext4" >> "$LOGFILE"
else
    echo "E:formatdata: Failed to format /metadata ($RAWDUMP_REAL) as ext4" >> "$LOGFILE"
fi

exit 0
