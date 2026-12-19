#!/system/bin/sh
# Restore access needed by the Bluetooth HAL without changing calibration bytes.
for attempt in 1 2 3 4 5 6 7 8 9 10; do
    if [ -f /data/nvram/APCFG/APRDEB/BT_Addr ]; then
        chown 1002:3008 /data/nvram/APCFG/APRDEB/BT_Addr
        chmod 0660 /data/nvram/APCFG/APRDEB/BT_Addr
        break
    fi
    sleep 1
done
