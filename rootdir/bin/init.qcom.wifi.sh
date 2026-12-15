#!/vendor/bin/sh

for i in $(seq 1 35); do
    [ -e /sys/class/net/wlan0 ] && break
    if [ -e /dev/wlan ]; then
        echo -n ON > /dev/wlan 2>/dev/null
    fi
    sleep 1
done
