PRODUCT_PROPERTY_OVERRIDES += \
    persist.sys.usb.config=mtp,adb

PRODUCT_COPY_FILES += \
    device/samsung/grandppltedx/j2_fixes/syslib/libbluetooth.so:$(TARGET_COPY_OUT_SYSTEM)/lib/libbluetooth.so \
    device/samsung/grandppltedx/j2_fixes/bin/android.hardware.audio.service:$(TARGET_COPY_OUT_VENDOR)/bin/hw/android.hardware.audio.service \
    device/samsung/grandppltedx/j2_fixes/bin/j2-audio-service-real:$(TARGET_COPY_OUT_VENDOR)/bin/hw/j2-audio-service-real \
    device/samsung/grandppltedx/j2_fixes/bin/j2-camera-provider:$(TARGET_COPY_OUT_VENDOR)/bin/hw/j2-camera-provider \
    device/samsung/grandppltedx/j2_fixes/bin/j2_post_fs_data.sh:$(TARGET_COPY_OUT_VENDOR)/bin/j2_post_fs_data.sh \
    device/samsung/grandppltedx/j2_fixes/bin/j2_service_bluetooth.sh:$(TARGET_COPY_OUT_VENDOR)/bin/j2_service_bluetooth.sh \
    device/samsung/grandppltedx/j2_fixes/bin/j2_service_apncompat.sh:$(TARGET_COPY_OUT_VENDOR)/bin/j2_service_apncompat.sh \
    device/samsung/grandppltedx/j2_fixes/bin/j2_service_camera.sh:$(TARGET_COPY_OUT_VENDOR)/bin/j2_service_camera.sh \
    device/samsung/grandppltedx/j2_fixes/bin/j2_service_radio.sh:$(TARGET_COPY_OUT_VENDOR)/bin/j2_service_radio.sh \
    device/samsung/grandppltedx/j2_fixes/etc/apncompat.jar:$(TARGET_COPY_OUT_VENDOR)/etc/j2_fixes/apncompat.jar \
    device/samsung/grandppltedx/j2_fixes/etc/audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_configuration.xml \
    device/samsung/grandppltedx/j2_fixes/etc/fstab.mt6735:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.mt6735 \
    device/samsung/grandppltedx/j2_fixes/etc/wpa_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/wpa_supplicant_overlay.conf \
    device/samsung/grandppltedx/j2_fixes/etc/init.j2_fixes.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.j2_fixes.rc \
    device/samsung/grandppltedx/j2_fixes/lib/libfeatureio.so:$(TARGET_COPY_OUT_VENDOR)/lib/libfeatureio.so \
    device/samsung/grandppltedx/j2_fixes/lib/libj2_audio_port.so:$(TARGET_COPY_OUT_VENDOR)/lib/libj2_audio_port.so \
    device/samsung/grandppltedx/j2_fixes/lib/libshim_camera.so:$(TARGET_COPY_OUT_VENDOR)/lib/libshim_camera.so
