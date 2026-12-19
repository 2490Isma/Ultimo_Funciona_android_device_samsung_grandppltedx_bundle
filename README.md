# LineageOS 18.1 Bundle — Samsung Galaxy J2 Prime (`grandppltedx`)

Bundle consolidado para compilar **LineageOS 18.1 (Android 11)** en el **Samsung Galaxy J2 Prime (`grandppltedx`, MediaTek MT6737T)** con árbol de dispositivo, vendor, kernel y correcciones integradas.

- **Repo:** https://github.com/2490Isma/Ultimo_Funciona_android_device_samsung_grandppltedx_bundle
- **Commit actual:** `8e738fc5` (`main`)
- **Mantenedor:** `2490Isma` (`Ism@.R` / `Isma.R`)

## Contenido
- `device/samsung/grandppltedx/` (`device.mk`, `configs/audio/audio_policy_configuration.xml`, `j2_fixes/`, `light/` HAL nativo)
- `vendor/samsung/grandppltedx/` (blobs MT6737T)
- `kernel/samsung/grandppltedx/` (rama `lineage-18.1-isma`, deep sleep y `ktd3102_bl`)
- `install_into_tree.sh` (sincroniza con `rsync -a --delete`)

## Fixes principales
1. **Audio (música y altavoz en llamadas):** `configs/audio/audio_policy_configuration.xml` y `j2_fixes/etc/audio_policy_configuration.xml` alineados sin `deep_buffer` (evita `AudioALSAPlaybackHandlerNormal: write(), mPcm == NULL`), más wrapper `android.hardware.audio.service` con `LD_LIBRARY_PATH=/vendor/lib:/vendor/lib/hw:/system/lib` y `libj2_audio_port.so`.
2. **Brillo:** HAL nativo `android.hardware.light@2.0-service.grandppltedx` -> `/sys/class/backlight/panel/brightness`.
3. **Wi-Fi:** `force_connect_cmd=1` en `device/samsung/grandppltedx/configs/wifi/wpa_supplicant_overlay.conf`.
4. **APN:** `apncompat.jar` + `j2_service_apncompat.sh` con `pidof com.android.phone`.
5. **Wake / Estabilidad:** bypass `GnssLocationProvider.java`, Doze desactivado en arranque y `seclabel` en `init`.

## Compilar
```bash
/serverhive3/isma2490/grandppltedx_bundle/install_into_tree.sh /serverhive3/isma2490/lineage18_grandppltedx_ayuso
cd /serverhive3/isma2490/lineage18_grandppltedx_ayuso
rm -f out/target/product/grandppltedx/vendor.img && find out/target/product/grandppltedx -name "audio_policy_configuration.xml" -exec rm -f {} +
ulimit -n 65536 && source build/envsetup.sh && lunch lineage_grandppltedx-userdebug && mka bacon -j$(nproc)
```

## Notas de compilación
- Tras aplicar `install_into_tree.sh` en un árbol ya compilado, limpia residuos de `audio_policy_configuration.xml` y `vendor.img` en `out/` para que el ZIP incluya la política sin `deep_buffer`.
- Verifica con `git ls-files device/samsung/grandppltedx/j2_fixes/` que el wrapper y las librerías de audio queden trackeados antes de clonar en otro servidor.
