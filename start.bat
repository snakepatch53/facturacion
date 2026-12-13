@echo off
setlocal
cd /d "%~dp0"

if "%HOST%"=="" set HOST=127.0.0.1
if "%PORT%"=="" set PORT=8000

where php >nul 2>nul
if errorlevel 1 (
  echo Error: PHP no esta instalado o no esta en el PATH.
  echo Instala PHP y agrega su carpeta al PATH, o edita este archivo con la ruta a php.exe.
  pause
  exit /b 1
)

if not exist router.php (
  echo Error: no se encontro router.php en %CD%.
  pause
  exit /b 1
)

echo Iniciando Facturacion en http://%HOST%:%PORT%
echo Usuario: admin / admin
echo Presiona Ctrl+C para detener el servidor.
echo.

php -S %HOST%:%PORT% router.php
pause
