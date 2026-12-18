#!/usr/bin/env bash
# Backup/restore de la partición boot desde el recovery (TWRP/OrangeFox con adb).
# Uso: backup_boot_twrp.sh backup | backup_boot_twrp.sh restore boot-XXXX.img
set -euo pipefail
if [ $# -eq 0 ]; then echo "Uso: $0 backup | restore <boot.img>"; exit 1; fi
case "$1" in
  backup)
    adb shell 'dd if=/dev/block/bootdevice/by-name/boot of=/tmp/boot.img'
    adb pull /tmp/boot.img "./boot-$(date +%Y%m%d-%H%M).img"
    echo "Backup guardado en el directorio actual"
    ;;
  restore)
    if [ $# -lt 2 ]; then echo "Falta la imagen: $0 restore boot.img"; exit 1; fi
    adb push "$2" /tmp/boot.img
    adb shell 'dd if=/tmp/boot.img of=/dev/block/bootdevice/by-name/boot'
    echo "Partición boot restaurada"
    ;;
  *) echo "Uso: $0 backup | restore <boot.img>";;
esac
