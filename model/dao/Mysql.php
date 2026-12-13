<?php
/* 
- CREA UN ARCHIVO CON EL NOMBRE Y EXTENSION INDICADA.
- RUTA: proyect/model/dao/Mysql.php
*/
class Mysql
{
    private $conn;
    private $last_id;
    public function query($sql)
    {
        $this->conectar();
        $resultado = mysqli_query($this->conn, $sql);
        $this->last_id = mysqli_insert_id($this->conn);
        $this->desconectar();
        return $resultado;
    }
    public function conectar()
    {
        try {
            $this->conn = mysqli_connect("127.0.0.1", "root", "root", "facturacion", 3306);
        } catch (mysqli_sql_exception $e) {
            throw new RuntimeException(
                'No se pudo conectar a la base de datos "facturacion": ' . $e->getMessage(),
                0,
                $e
            );
        }
        mysqli_set_charset($this->conn, "utf8mb4");
        return $this->conn;
    }
    private function desconectar()
    {
        mysqli_close($this->conn);
    }
    public function getLastId()
    {
        return $this->last_id;
    }
}
