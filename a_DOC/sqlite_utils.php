<?php
/*
 * Utilidades compartidas para crear/migrar la base SQLite.
 * Solo se usan desde scripts CLI de a_DOC.
 */

function sqlite_run_file(PDO $pdo, $file)
{
    if (!is_file($file)) {
        throw new RuntimeException('No se encontró el archivo SQL: ' . $file);
    }

    $sql = file_get_contents($file);
    $sql = preg_replace('/^\xEF\xBB\xBF/', '', $sql);      // quitar BOM
    $sql = preg_replace('/^\s*--.*$/m', '', $sql);         // quitar comentarios

    foreach (explode(';', $sql) as $statement) {
        $statement = trim($statement);
        if ($statement !== '') {
            $pdo->exec($statement);
        }
    }
}

function sqlite_create_schema(PDO $pdo, $root)
{
    sqlite_run_file($pdo, $root . '/a_DOC/db_creation.sql');
}

function sqlite_load_seed(PDO $pdo, $root)
{
    sqlite_run_file($pdo, $root . '/a_DOC/db_data.sql');
}

function sqlite_table_exists(PDO $pdo, $table)
{
    $stmt = $pdo->prepare("SELECT name FROM sqlite_master WHERE type = 'table' AND name = ?");
    $stmt->execute(array($table));
    return (bool) $stmt->fetchColumn();
}
