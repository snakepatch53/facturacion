<?php
/*
 * Crea la base SQLite (esquema + datos iniciales).
 *
 * Uso:
 *   php a_DOC/setup_sqlite.php            # crea solo si no existe
 *   php a_DOC/setup_sqlite.php --fresh    # borra y recrea
 */

if (PHP_SAPI !== 'cli') {
    http_response_code(403);
    exit("Este script solo se puede ejecutar por consola (CLI).\n");
}

require __DIR__ . '/sqlite_utils.php';

$root = dirname(__DIR__);
$dbDir = $root . DIRECTORY_SEPARATOR . 'database';
$dbPath = $dbDir . DIRECTORY_SEPARATOR . 'facturacion.sqlite';
$fresh = in_array('--fresh', $argv, true);

if (!is_dir($dbDir)) {
    mkdir($dbDir, 0777, true);
}

if ($fresh) {
    foreach (array($dbPath, $dbPath . '-wal', $dbPath . '-shm') as $file) {
        if (file_exists($file)) {
            unlink($file);
        }
    }
}

$pdo = new PDO('sqlite:' . $dbPath);
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

if (sqlite_table_exists($pdo, 'informacion')) {
    echo "La base SQLite ya existe: $dbPath\n";
    echo "Usa --fresh para recrearla desde cero.\n";
    exit(0);
}

$pdo->exec('PRAGMA foreign_keys = OFF');
sqlite_create_schema($pdo, $root);
sqlite_load_seed($pdo, $root);
$pdo->exec('PRAGMA foreign_keys = ON');

echo "Base SQLite creada en: $dbPath\n";

$tables = array(
    'informacion',
    'privilegio',
    'usuario',
    'bodega',
    'proveedor',
    'cliente',
    'producto',
    'producto_compra',
    'producto_entrada',
    'producto_venta',
    'producto_salida',
);

foreach ($tables as $table) {
    $count = (int) $pdo->query("SELECT COUNT(*) FROM $table")->fetchColumn();
    echo str_pad($table, 20) . $count . " filas\n";
}
