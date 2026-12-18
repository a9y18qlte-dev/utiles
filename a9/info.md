# Galaxy A9 2018 (a9y18qlte) · toda la información que usamos

## El dispositivo
- **Modelo**: Samsung Galaxy A9 2018 (SM-A920F), codename **a9y18qlte**.
- **SoC**: Qualcomm **Snapdragon 660** (SDM660/SDM670-lite), arm64, kernel de Samsung **4.19**.
- **Particiones**: **A-only** (sin slots A/B), Treble con vendor.
- **Esquema**: boot v0 (page size 4096), ramdisk original de Samsung.

## La organización: github.com/a9y18qlte-open
Repos clave (medidos clonando en limpio):
| Repo | Rama ejemplo | Tamaño |
|---|---|---|
| android_device_samsung_a9y18qlte | pixelos-seventeen | 26 MB |
| android_vendor_samsung_a9y18qlte | lineage-24.0 | 516 MB |
| android_kernel_samsung_a9y18qlte (4.19) | lineage-23.2 | 1,4 GB |
| android_kernel_samsung_a9y18qlte-ack (6.18) | android17-6.18 | - |
| android_hardware_samsung | lineage-24.0 | 14 MB |
| local_manifest | main | XMLs por ROM |

## local_manifest (qué ROMs soporta el device tree)
Un XML por ROM: lineage-23.2, lineage-24.0(-mainline), pixelos-sixteen-qpr2,
pixelos-seventeen, crdroid-16.0, crdroid-17.0, evolution-bka, axion-lineage-23.2,
lunaris-16.2, voltage-16.2.

Ejemplo (pixelos-seventeen.xml):
- device/samsung/a9y18qlte → pixelos-seventeen
- vendor/samsung/a9y18qlte → lineage-24.0
- kernel/samsung/a9y18qlte → lineage-23.2
- hardware/samsung → lineage-24.0

## Kernel ACK 6.18 (GSI / Android 17)
- Repo: a9y18qlte-open/android_kernel_samsung_a9y18qlte-ack, rama **android17-6.18**
  (Android Common Kernel, Linux **6.18.39**).
- Defconfig: `gki_defconfig` + fragmento `arch/arm64/configs/a9y18qlte_gki.config`.
- Compilado en Actions con Clang/LLVM: `Image` (37 MB) e `Image.gz` (15 MB).
- Release: github.com/hsbcjhhh-collab/actions-test/releases/tag/a9-ack6.18-20261217 (AnyKernel3 + boot.img).
- **Resultado real**: el zip se instala, pero el kernel 6.18 **no arranca** en el vendor de Samsung
  (se queda en el bootloader). Es un port experimental: el vendor sigue siendo 4.19.

## GSI
- Se puede usar una GSI **arm64 A-only** con GApps (PixelOS/Evolution X GSI, Android 16/17).
- Con vendor de Android 9/10, cuanto más nueva la GSI más fallará: la cámara Samsung
  casi nunca funciona en GSIs. Con Android 16 es más probable que arranque que con 17.
- KernelSU sí es viable sobre el kernel 4.19 del device tree.

## Compilar la ROM (PixelOS seventeen) en tu PC
- Necesita ~150-250 GB de disco y 16-32 GB de RAM: **tu PC (5,7 GB RAM) no puede** hacerla completa.
- Script preparado: `rom/compilar_pixelos.sh` (repo init + local_manifest + lunch + mka bacon).
- En GitHub Actions solo caben builds pequeños (recuperaciones): el runner tiene ~31 GB libres.

## Nuestras herramientas
- `rzip` / `rzip-gui`: 7-Zip en Rust (CLI + GUI egui), en /home/luis/Proyectos/dragon/rzip.
- `utiles`: este repo con scripts y plantillas de workflows.
