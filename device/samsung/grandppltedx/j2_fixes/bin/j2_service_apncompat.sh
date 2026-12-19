#!/system/bin/sh
DB=/data/user_de/0/com.android.providers.telephony/databases/telephony.db
LOG=/data/local/tmp/apncompat.log
for attempt in $(seq 1 60); do
    [ -s "$DB" ] && break
    sleep 2
done
[ -s "$DB" ] || exit 0
for try in 1 2 3 4 5; do
    CLASSPATH="/vendor/etc/j2_fixes/apncompat.jar" app_process /system/bin ApnCompat "$DB" >> "$LOG" 2>&1 && exit 0
    p=$(pidof com.android.phone 2>/dev/null); [ -n "$p" ] && kill -9 $p 2>/dev/null
    sleep 2
done
