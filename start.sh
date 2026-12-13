#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

HOST="${HOST:-127.0.0.1}"
PORT="${PORT:-8000}"

if ! command -v php >/dev/null 2>&1; then
  echo "Error: PHP no está instalado o no está en el PATH." >&2
  exit 1
fi

if ! php -r 'exit(extension_loaded("pdo_sqlite") ? 0 : 1);'; then
  echo "Error: la extensión pdo_sqlite no está habilitada en PHP." >&2
  echo "Habilita extension=pdo_sqlite en tu php.ini." >&2
  exit 1
fi

for ext in mbstring gd; do
  if ! php -r "exit(extension_loaded('$ext') ? 0 : 1);"; then
    echo "Aviso: la extensión $ext no está habilitada; los PDFs podrían fallar." >&2
  fi
done

if [ ! -f router.php ]; then
  echo "Error: no se encontró router.php en $(pwd)." >&2
  exit 1
fi

if [ ! -f database/facturacion.sqlite ]; then
  echo "No existe la base SQLite. Creándola..."
  php a_DOC/setup_sqlite.php
fi

echo "Iniciando Facturación en http://$HOST:$PORT"
echo "Usuario: admin / admin"
echo "Presiona Ctrl+C para detener el servidor."
echo

exec php -S "$HOST:$PORT" router.php
