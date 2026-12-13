#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

HOST="${HOST:-127.0.0.1}"
PORT="${PORT:-8000}"

if ! command -v php >/dev/null 2>&1; then
  echo "Error: PHP no está instalado o no está en el PATH." >&2
  exit 1
fi

if [ ! -f router.php ]; then
  echo "Error: no se encontró router.php en $(pwd)." >&2
  exit 1
fi

echo "Iniciando Facturación en http://$HOST:$PORT"
echo "Usuario: admin / admin"
echo "Presiona Ctrl+C para detener el servidor."
echo

exec php -S "$HOST:$PORT" router.php
