<?php
/*
- CAPA DE ACCESO A DATOS.
- RUTA: proyect/model/dao/Mysql.php
-
- El proyecto usa únicamente SQLite mediante PDO. No requiere MySQL ni la
- extensión mysqli. Se conserva el nombre del archivo y de la clase (Mysql)
- para no tener que modificar los includes existentes.
*/

if (!class_exists('DbResult', false)) {
    /**
     * Resultado bufferizado de una consulta SELECT.
     * Mantiene la API de resultados usada por la aplicación (fetch, num_rows, data_seek).
     */
    class DbResult
    {
        private $rows = array();
        private $position = 0;

        public function __construct(PDOStatement $statement)
        {
            $this->rows = $statement->fetchAll(PDO::FETCH_ASSOC);
        }

        public function fetchAssoc()
        {
            if (!array_key_exists($this->position, $this->rows)) {
                return null;
            }
            return $this->rows[$this->position++];
        }

        public function numRows()
        {
            return count($this->rows);
        }

        public function dataSeek($offset)
        {
            $offset = (int) $offset;
            $this->position = $offset < 0 ? 0 : $offset;
            return true;
        }
    }
}

if (!class_exists('Mysql', false)) {
    class Mysql
    {
        /** @var PDO|null Conexión compartida */
        private static $pdo = null;

        /** @var int Último id insertado */
        private $last_id = 0;

        public function query($sql)
        {
            $pdo = $this->conectar();

            // SELECT (y variantes) devuelven un resultado bufferizado.
            if (preg_match('/^\s*(SELECT|WITH|PRAGMA|EXPLAIN)\b/i', $sql)) {
                return new DbResult($pdo->query($sql));
            }

            // INSERT / UPDATE / DELETE devuelven true, igual que el acceso anterior.
            $pdo->exec($sql);
            $this->last_id = (int) $pdo->lastInsertId();
            return true;
        }

        public function conectar()
        {
            if (self::$pdo instanceof PDO) {
                return self::$pdo;
            }

            $database = dirname(__DIR__, 2) . DIRECTORY_SEPARATOR . 'database'
                . DIRECTORY_SEPARATOR . 'facturacion.sqlite';

            if (!is_dir(dirname($database))) {
                mkdir(dirname($database), 0777, true);
            }

            if (!file_exists($database)) {
                throw new RuntimeException(
                    'No existe la base de datos SQLite en "' . $database . '". '
                    . 'Ejecuta: php a_DOC/setup_sqlite.php'
                );
            }

            try {
                self::$pdo = new PDO('sqlite:' . $database);
                self::$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
                self::$pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
                self::$pdo->exec('PRAGMA foreign_keys = ON');
                self::$pdo->exec('PRAGMA journal_mode = WAL');
                self::$pdo->exec('PRAGMA busy_timeout = 5000');
            } catch (PDOException $e) {
                throw new RuntimeException(
                    'No se pudo conectar a la base de datos SQLite: ' . $e->getMessage(),
                    0,
                    $e
                );
            }

            return self::$pdo;
        }

        public function getLastId()
        {
            return $this->last_id;
        }
    }
}

if (!function_exists('db_fetch_assoc')) {
    function db_fetch_assoc($result)
    {
        return $result instanceof DbResult ? $result->fetchAssoc() : null;
    }
}

if (!function_exists('db_num_rows')) {
    function db_num_rows($result)
    {
        return $result instanceof DbResult ? $result->numRows() : 0;
    }
}

if (!function_exists('db_data_seek')) {
    function db_data_seek($result, $offset)
    {
        return $result instanceof DbResult ? $result->dataSeek($offset) : false;
    }
}
