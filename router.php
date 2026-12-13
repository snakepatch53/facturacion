<?php
/*
 * Router para el servidor embebido de PHP.
 * Emula la regla de .htaccess:
 *   - Los archivos existentes (assets y endpoints .php) se sirven tal cual.
 *   - El resto se envia a index.php para que lo resuelva el Router de la app.
 *
 * Uso:
 *   php -S 127.0.0.1:8000 router.php
 */

$path = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
$file = __DIR__ . $path;

if ($path !== '/' && is_file($file)) {
    return false;
}

require __DIR__ . '/index.php';
