#!/system/bin/sh
MODDIR=${0%/*}
for attempt in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30; do
    [ "$(getprop sys.boot_completed)" = "1" ] && break
    sleep 2
done
for attempt in 1 2 3; do
    /system/bin/log -t J2CameraSupervisor "Starting camera provider, attempt $attempt"
    LD_PRELOAD="/vendor/lib/libshim_camera.so" LD_LIBRARY_PATH="/vendor/lib:/system/lib" "/vendor/bin/hw/j2-camera-provider" >/dev/null 2>&1
    result=$?
    /system/bin/log -t J2CameraSupervisor "Camera provider exited with status $result"
    sleep 3
done
