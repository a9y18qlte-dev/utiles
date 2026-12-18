#!/usr/bin/env bash
# gh_vigia.sh - vigila GitHub Actions: reporte cada 5 min, log de fallos y reintentos
# Uso: ./gh_vigia.sh [--repo OWNER/REPO] [--workflow build.yml] [--retry N] [--intervalo SEG]
set -uo pipefail

INTERVALO=300
REINTENTOS=3
REPO=""
WORKFLOW="build.yml"

while [ $# -gt 0 ]; do
  case "$1" in
    --repo) REPO="$2"; shift 2 ;;
    --workflow) WORKFLOW="$2"; shift 2 ;;
    --retry) REINTENTOS="$2"; shift 2 ;;
    --intervalo) INTERVALO="$2"; shift 2 ;;
    *) shift ;;
  esac
done

command -v git >/dev/null || { echo "Falta git: sudo pacman -S git"; exit 1; }
command -v gh  >/dev/null || { echo "Falta gh:  sudo pacman -S github-cli"; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "Primero autentícate: gh auth login"; exit 1; }
[ -z "$REPO" ] && REPO="$(gh repo view --json nameWithOwner -q .nameWithOwner)"
DIR="$(cd "$(dirname "$0")" && pwd)/reportes_actions"
mkdir -p "$DIR"

echo "Vigilando $REPO (workflow $WORKFLOW). Reporte cada $INTERVALO s. Ctrl+C para salir."
reintentos=0
while true; do
  INFO=$(gh run list -R "$REPO" -L 1 --json databaseId,status,conclusion,workflowName,headBranch,displayTitle 2>/dev/null)
  ID=$(printf '%s' "$INFO" | python3 -c 'import json,sys; d=json.load(sys.stdin); print(d[0]["databaseId"] if d else "")')
  ESTADO=$(printf '%s' "$INFO" | python3 -c 'import json,sys; d=json.load(sys.stdin); print((d[0]["status"] + " / " + (d[0]["conclusion"] or "-")) if d else "sin runs")')
  ID_MOSTRAR="$ID"; [ -z "$ID_MOSTRAR" ] && ID_MOSTRAR="?"
  echo "[$(date '+%F %T')] run $ID_MOSTRAR: $ESTADO"

  if printf '%s' "$ESTADO" | grep -q "completed / failure"; then
    LOG="$DIR/fallo_$ID.log"
    gh run view "$ID" -R "$REPO" --log-failed > "$LOG" 2>&1
    echo "  fallo guardado en $LOG"
    if [ "$reintentos" -lt "$REINTENTOS" ]; then
      reintentos=$((reintentos + 1))
      echo "  reintentando trabajos fallidos ($reintentos/$REINTENTOS)..."
      gh run rerun "$ID" -R "$REPO" --failed
    else
      echo "  sin más reintentos: pasa el log a la sesión de OpenCode para que se repare."
      exit 2
    fi
  elif printf '%s' "$ESTADO" | grep -q "completed / success"; then
    echo "  build correcto. Descarga el artefacto: gh run download $ID -R $REPO"
    exit 0
  fi
  sleep "$INTERVALO"
done
