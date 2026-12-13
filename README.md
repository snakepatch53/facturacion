# Sistema de Facturación

Aplicación web de facturación para farmacia: gestión de usuarios, clientes,
proveedores, bodegas, productos, compras y ventas, con reportes en PDF, Excel y
CSV.

Proyecto original de 2021, actualizado para funcionar con **PHP 8** y
**SQLite**, sin necesidad de MySQL.

## Características

- Inicio de sesión con usuarios y privilegios por módulo.
- Panel de inicio con gráficas de compras, ventas y productos.
- Gestión de:
  - Información de la empresa.
  - Privilegios y usuarios.
  - Clientes y proveedores.
  - Bodegas / estanterías.
  - Productos con foto.
  - Compras y ventas con detalle, IVA y totales.
- Reportes PDF, Excel y CSV.
- Facturas de compra y venta en PDF.

## Tecnologías

- **PHP 8.x** con PDO SQLite.
- **SQLite 3** como base de datos.
- **mPDF 8.3** para generación de PDFs.
- JavaScript vanilla, Plotly para las gráficas.
- HTML y CSS.

## Requisitos

- PHP 8.x.
- Extensión **`pdo_sqlite`** habilitada (obligatoria).
- Para generar PDFs: **`mbstring`** y **`gd`** (normalmente ya vienen con PHP).

No se necesita MySQL. Tampoco es necesario ejecutar Composer: las dependencias
de mPDF ya están incluidas en `model/vendor`.

En Windows, si PHP no tiene `pdo_sqlite` habilitada, abre `php.ini` y
descomenta:

```ini
extension=pdo_sqlite
extension=mbstring
extension=gd
```

## Inicio rápido

**Ubuntu / Linux:**

```bash
./start.sh
```

**Windows:**

```bat
start.bat
```

En la primera ejecución se crea automáticamente la base
`database/facturacion.sqlite` con el esquema y el usuario administrador.

- URL: <http://127.0.0.1:8000>
- Usuario: `admin`
- Contraseña: `admin`

Se puede cambiar el host o el puerto:

```bash
PORT=8080 ./start.sh
```

En Windows:

```bat
set PORT=8080
start.bat
```

## Base de datos

- Archivo: `database/facturacion.sqlite` (se genera al iniciar).
- Esquema: `a_DOC/db_creation.sql`.
- Datos iniciales: `a_DOC/db_data.sql`.
- Crear o recrear manualmente:

```bash
php a_DOC/setup_sqlite.php --fresh
```

## Estructura del proyecto

```text
.
├── a_DOC/                  Documentación, esquema y datos iniciales
├── control/                JavaScript del cliente
│   ├── dao/fetch.js        Capa de peticiones AJAX
│   ├── library/            Librerías JS (Plotly, validaciones)
│   └── script/             Lógica de cada módulo
├── database/               Base SQLite generada en ejecución
├── model/
│   ├── dao/                Acceso a datos (PDO SQLite)
│   ├── library/            Router y funciones auxiliares
│   ├── script/             Endpoints AJAX (JSON, PDF, Excel, CSV)
│   └── vendor/             Dependencias (mPDF)
├── view/
│   ├── component/          Header, footer y menú
│   ├── css/                Estilos
│   ├── page/               Vistas principales
│   └── src/                Imágenes, íconos y archivos subidos
├── index.php               Front controller y rutas
├── router.php              Router para el servidor embebido de PHP
├── start.sh                Arranque en Linux
├── start.bat               Arranque en Windows
└── config.json             Configuración de rutas
```

## Notas

- El archivo `model/dao/Mysql.php` conserva ese nombre por compatibilidad, pero
  internamente usa SQLite mediante PDO. No requiere MySQL ni `mysqli`.
- La base SQLite está ignorada por Git (`database/.gitignore`), por lo que se
  genera sola al ejecutar el arranque en otra PC.
- Proyecto de carácter académico/legado: el SQL se arma por interpolación de
  cadenas y las contraseñas usan MD5. Para un entorno real conviene migrar a
  consultas preparadas y `password_hash()`.
