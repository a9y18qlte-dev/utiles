#!/usr/bin/env bash
# Uso: crear_accesos.sh NOMBRE EJECUTABLE ICONO
# Crea el lanzador en el menú de aplicaciones y en el escritorio.
set -euo pipefail
if [ $# -lt 3 ]; then echo "Uso: $0 NOMBRE EJECUTABLE ICONO"; exit 1; fi
NOMBRE=$1; EXE=$2; ICONO=$3
APPS="$HOME/.local/share/applications"
DESK="$(xdg-user-dir DESKTOP 2>/dev/null || echo "$HOME/Desktop")"
mkdir -p "$APPS" "$DESK"
cat > "$APPS/$NOMBRE.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=$NOMBRE
Exec="$EXE"
Icon=$ICONO
Terminal=false
Categories=Utility;
EOF
cp "$APPS/$NOMBRE.desktop" "$DESK/$NOMBRE.desktop"
chmod +x "$APPS/$NOMBRE.desktop" "$DESK/$NOMBRE.desktop"
echo "Creados: $APPS/$NOMBRE.desktop y $DESK/$NOMBRE.desktop"
