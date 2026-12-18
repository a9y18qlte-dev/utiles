# Guía rápida

## Android
```bash
./scripts/backup_boot_twrp.sh backup          # guarda boot.img del teléfono
./scripts/backup_boot_twrp.sh restore boot.img
```

## Escritorio y memoria
```bash
./scripts/crear_accesos.sh mi-app /usr/bin/mi-app /ruta/icono.png
./scripts/zram.sh
```

## GitHub Actions
Copia la plantilla que quieras a `.github/workflows/` de tu repo y ajústala.
El vigía de runs:
```bash
./scripts/gh_vigia.sh --repo OWNER/REPO --retry 3
```
