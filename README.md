# LineageOS 18.1 Bundle — Samsung Galaxy J2 Prime (`grandppltedx`)

Bundle consolidado para compilar **LineageOS 18.1 (Android 11)** en el **Samsung Galaxy J2 Prime (`grandppltedx`, MediaTek MT6737T)** con árbol de dispositivo, vendor, kernel y correcciones integradas.

- **Repo:** https://github.com/2490Isma/Ultimo_Funciona_android_device_samsung_grandppltedx_bundle
- **Commit base:** `eba932ca23ff31e15fecc4ef327a97514f0d3d5e` (`main`)
- **Mantenedor:** `2490Isma` (`Ism@.R` / `Isma.R`)

## Contenido
- `device/samsung/grandppltedx/` (`device.mk`, `j2_fixes/`, `light/` HAL nativo)
- `vendor/samsung/grandppltedx/` (blobs MT6737T)
- `kernel/samsung/grandppltedx/` (rama `lineage-18.1-isma`, deep sleep y `ktd3102_bl`)
- `install_into_tree.sh` (sincroniza con `rsync -a --delete`)

## Fixes principales
1. **Brillo:** HAL nativo `android.hardware.light@2.0-service.grandppltedx` -> `/sys/class/backlight/panel/brightness`.
2. **Wi-Fi:** `force_connect_cmd=1` en `device/samsung/grandppltedx/configs/wifi/wpa_supplicant_overlay.conf`.
3. **APN:** `apncompat.jar` + `j2_service_apncompat.sh` con `pidof com.android.phone`.
4. **Wake / Estabilidad:** bypass `GnssLocationProvider.java`, Doze desactivado en arranque y `seclabel` en `init`.

## Compilar
```bash
/serverhive3/isma2490/grandppltedx_bundle/install_into_tree.sh /serverhive3/isma2490/lineage18_grandppltedx_ayuso
cd /serverhive3/isma2490/lineage18_grandppltedx_ayuso
ulimit -n 65536 && source build/envsetup.sh && lunch lineage_grandppltedx-userdebug && mka bacon -j$(nproc)
```
