#!/system/bin/sh
# Give the system sensor HAL access only to its own input nodes.
for d in /sys/class/input/input*; do
    [ -r "$d/name" ] || continue
    case "$(cat "$d/name")" in
        accelerometer_sensor|proximity_sensor|meta_event)
            for e in "$d"/event*; do
                [ -d "$e" ] || continue
                chown 1000:1004 "/dev/input/${e##*/}"
                chmod 0660 "/dev/input/${e##*/}"
            done
            for f in enable poll_delay; do
                [ -f "$d/$f" ] || continue
                chown 1000:1004 "$d/$f"
                chmod 0660 "$d/$f"
            done
            ;;
    esac
done
if [ -f /sys/class/sensors/sensor_dev/flush ]; then
    chown 1000:1004 /sys/class/sensors/sensor_dev/flush
    chmod 0660 /sys/class/sensors/sensor_dev/flush
fi

# The stock BT HAL expects this EFS path, which is absent on this ROM. Use the
# factory address from NVRAM via Android's documented persistent fallback.
BT_FILE=/data/nvram/APCFG/APRDEB/BT_Addr
for attempt in 1 2 3 4 5 6 7 8 9 10; do
    [ -r "$BT_FILE" ] && break
    sleep 1
done
if [ -r "$BT_FILE" ]; then
    set -- $(od -An -N6 -tu1 "$BT_FILE" 2>/dev/null)
    if [ "$#" -eq 6 ]; then
        BT_ADDR=$(printf '%02x:%02x:%02x:%02x:%02x:%02x' "$1" "$2" "$3" "$4" "$5" "$6")
        case "$BT_ADDR" in
            00:00:00:00:00:00|ff:ff:ff:ff:ff:ff) ;;
            *) setprop persist.service.bdroid.bdaddr "$BT_ADDR" ;;
        esac
        unset BT_ADDR
    fi
fi
