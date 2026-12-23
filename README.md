# LineageOS 18.1 Bundle — Samsung Galaxy J2 Prime (`grandppltedx`)

Árbol completo de dispositivo, vendor, kernel y parches obligatorios para compilar **LineageOS 18.1** funcional en el **Samsung Galaxy J2 Prime (`grandppltedx` / MT6737T)**.

## Contenido del bundle

* `device/samsung/grandppltedx/` — Device tree completo (incluye `prebuilt/dt.img` y `configs/manifest.xml` limpio de GNSS para evitar bloqueos de Watchdog en `system_server`).
* `vendor/` y `kernel/` — Blobs propietarios y fuentes del kernel.
* `patches/` — Parches obligatorios del árbol de LineageOS:
  * `bionic.patch`: fix de `libc/bionic/ndk_cruft.cpp`.
  * `build_soong.patch`: ajustes de `ui/build/{config,ninja,rbe}.go`.
  * `frameworks_native.patch`: `OMX_IVCommon.h`, fallback de `GLESRenderEngine.cpp` para Mali-T720 y sobrecarga de 4 argumentos en `GraphicBufferMapper.{h,cpp}` (`libui`) para `gralloc.mt6735.so`.
  * `test_vts-testcase_vndk.patch`: limpieza de módulos VTS en `Android.bp`.
  * `apply_patches.sh`: aplica los parches de forma automática e idempotente.
* `install_into_tree.sh` — Copia `device/`, `vendor/`, `kernel/` al árbol y ejecuta `patches/apply_patches.sh`.

---

## 1. Sincronizar LineageOS 18.1

~~bash
mkdir -p ~/lineage18_grandppltedx
cd ~/lineage18_grandppltedx

repo init -u https://github.com/LineageOS/android.git -b lineage-18.1 --git-lfs
repo sync -c -j$(nproc --all) --force-sync --no-clone-bundle --no-tags
~~

## 2. Clonar e instalar este bundle en el árbol

~~bash
git clone https://github.com/2490Isma/Ultimo_Funciona_android_device_samsung_grandppltedx_bundle.git /tmp/grandppltedx_bundle
/tmp/grandppltedx_bundle/install_into_tree.sh ~/lineage18_grandppltedx
~~

> Si necesitas volver a aplicar solo los parches más adelante:
> ~~~bash
> /tmp/grandppltedx_bundle/patches/apply_patches.sh ~/lineage18_grandppltedx
> ~~~

## 3. Compilar la ROM

Se recomienda compilar dentro de `tmux` para no perder la sesión si se corta el SSH:

~~bash
cd ~/lineage18_grandppltedx
ulimit -n 65536
source build/envsetup.sh
lunch lineage_grandppltedx-userdebug
SKIP_ABI_CHECKS=true mka bacon -j$(nproc)
~~

* Si la RAM es justa durante el empaquetado final, reduce los hilos con `-j4` (`SKIP_ABI_CHECKS=true mka bacon -j4`).
* El ZIP final se genera en: `out/target/product/grandppltedx/lineage-18.1-*-UNOFFICIAL-grandppltedx.zip`

## 4. Instalación (TWRP)

1. Copiar el ZIP generado al dispositivo o tarjeta SD.
2. En TWRP: hacer **Wipe Data / Cache / Dalvik** (instalación limpia) o **Wipe Cache / Dalvik** (actualización).
3. Flashear el ZIP y reiniciar a sistema.
