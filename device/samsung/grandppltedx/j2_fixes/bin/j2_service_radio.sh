#!/system/bin/sh
# Keep the previously observed working dual-SIM mode combination, then recover
# Android's subscription map only when it is demonstrably invalid. Never reset
# the modem/CCCI stack; restart com.android.phone at most twice per boot.

LOG=/data/local/tmp/j2prime_radio_guard.log
log_msg() {
    echo "$(date '+%F %T' 2>/dev/null) $*" >> "$LOG"
}

wait_count=0
while [ "$(getprop sys.boot_completed)" != "1" ] && [ "$wait_count" -lt 120 ]; do
    sleep 2
    wait_count=$((wait_count + 1))
done

# Values seen on this handset when both SIMs registered: SIM/subId 1 = GSM,
# SIM/subId 2 = LTE auto. Retain the latter for the LTE capable/data SIM.
settings put global preferred_network_mode1 1
settings put global preferred_network_mode2 9
settings put global preferred_network_mode 1,9
settings put secure doze_enabled 0
settings put secure doze_always_on 0

sleep 45
recovery_count=0
invalid_streak=0
while [ "$recovery_count" -lt 2 ]; do
    sim_state=$(getprop gsm.sim.state)
    modem_state=$(getprop mtk.md1.status)
    isub_dump=$(dumpsys isub 2>/dev/null)
    registry_dump=$(dumpsys telephony.registry 2>/dev/null)
    default_phone=$(echo "$isub_dump" | sed -n 's/.*defaultDataPhoneId=\([0-9]*\).*/\1/p' | head -n 1)
    has_slot_map=$(echo "$isub_dump" | grep -c 'sSlotIndexToSubId\[')
    voice_in_count=$(echo "$registry_dump" | grep -c 'mVoiceRegState=0(IN_SERVICE)')
    voice_out_count=$(echo "$registry_dump" | grep -c 'mVoiceRegState=1(OUT_OF_SERVICE)')
    sim_operators=$(getprop gsm.sim.operator.numeric)
    sim_operator1=${sim_operators%%,*}
    sim_operator2=${sim_operators#*,}
    recovery_reason=

    case "$sim_state" in
        *LOADED*)
            case "$modem_state" in
                ready|init_done) modem_ok=1 ;;
                *) modem_ok=0 ;;
            esac
            if [ "$modem_ok" -eq 1 ] && [ "$default_phone" = "2147483647" ] && [ "$has_slot_map" -eq 0 ]; then
                recovery_reason="subscription map invalid"
            elif [ "$modem_ok" -eq 1 ] && [ "$sim_state" = "LOADED,LOADED" ] && [ "$has_slot_map" -ge 2 ] && [ -n "$sim_operator1" ] && [ "$sim_operator1" = "$sim_operator2" ] && [ "$voice_in_count" -eq 1 ] && [ "$voice_out_count" -eq 1 ]; then
                recovery_reason="one same-operator SIM lost voice registration"
            fi

            if [ -n "$recovery_reason" ]; then
                invalid_streak=$((invalid_streak + 1))
                if [ "$invalid_streak" -lt 2 ]; then
                    sleep 45
                    continue
                fi
                phone_pid=$(pidof com.android.phone 2>/dev/null)
                if [ -n "$phone_pid" ]; then
                    recovery_count=$((recovery_count + 1))
                    log_msg "$recovery_reason; restarting com.android.phone ($recovery_count/2)"
                    kill -9 $phone_pid 2>/dev/null
                    invalid_streak=0
                    sleep 90
                else
                    sleep 30
                fi
            else
                invalid_streak=0
                sleep 45
            fi
            ;;
        *)
            invalid_streak=0
            sleep 45
            ;;
    esac
done
log_msg "guard finished after $recovery_count recovery action(s)"
