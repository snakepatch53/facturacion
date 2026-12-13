-- Esquema SQLite del sistema de facturación.
-- Equivalente a a_DOC/db_creation.sql (MySQL).

CREATE TABLE informacion (
    informacion_id INTEGER PRIMARY KEY AUTOINCREMENT,
    informacion_nombre TEXT,
    informacion_sigla TEXT,
    informacion_logo TEXT,
    informacion_icon TEXT,
    informacion_ciudad TEXT,
    informacion_direccion TEXT,
    informacion_telefono TEXT,
    informacion_celular TEXT,
    informacion_email TEXT,
    informacion_iva REAL,
    informacion_primary_background TEXT,
    informacion_primary_background_hover TEXT,
    informacion_primary_color TEXT,
    informacion_primary_color_hover TEXT,
    informacion_secondary_background TEXT,
    informacion_secondary_background_hover TEXT,
    informacion_secondary_color TEXT,
    informacion_secondary_color_hover TEXT,
    informacion_tertiary_background TEXT,
    informacion_tertiary_background_hover TEXT,
    informacion_tertiary_color TEXT,
    informacion_tertiary_color_hover TEXT,
    informacion_success TEXT,
    informacion_info TEXT,
    informacion_warnning TEXT,
    informacion_error TEXT
);

CREATE TABLE privilegio (
    privilegio_id INTEGER PRIMARY KEY AUTOINCREMENT,
    privilegio_nombre TEXT,
    privilegio_informacion INTEGER,
    privilegio_privilegio INTEGER,
    privilegio_usuario INTEGER,
    privilegio_bodega INTEGER,
    privilegio_proveedor INTEGER,
    privilegio_cliente INTEGER,
    privilegio_producto INTEGER,
    privilegio_compra INTEGER,
    privilegio_venta INTEGER
);

CREATE TABLE usuario (
    usuario_id INTEGER PRIMARY KEY AUTOINCREMENT,
    usuario_nombre TEXT,
    usuario_user TEXT,
    usuario_pass TEXT,
    usuario_foto TEXT,
    usuario_last TEXT,
    privilegio_id INTEGER,
    FOREIGN KEY (privilegio_id) REFERENCES privilegio (privilegio_id)
);

CREATE TABLE bodega (
    bodega_id INTEGER PRIMARY KEY AUTOINCREMENT,
    bodega_nombre TEXT,
    bodega_descripcion TEXT
);

CREATE TABLE proveedor (
    proveedor_id INTEGER PRIMARY KEY AUTOINCREMENT,
    proveedor_nombre TEXT,
    proveedor_provicia TEXT,
    proveedor_ciudad TEXT,
    proveedor_direccion TEXT,
    proveedor_telefono TEXT,
    proveedor_celular TEXT,
    proveedor_email TEXT,
    proveedor_ruc TEXT
);

CREATE TABLE cliente (
    cliente_id INTEGER PRIMARY KEY AUTOINCREMENT,
    cliente_nombre1 TEXT,
    cliente_nombre2 TEXT,
    cliente_apellido1 TEXT,
    cliente_apellido2 TEXT,
    cliente_cedula TEXT,
    cliente_ruc TEXT,
    cliente_ciudad TEXT,
    cliente_direccion TEXT,
    cliente_telefono TEXT,
    cliente_celular TEXT,
    cliente_email TEXT
);

CREATE TABLE producto (
    producto_id INTEGER PRIMARY KEY AUTOINCREMENT,
    producto_nombre TEXT,
    producto_codigo TEXT,
    producto_marca TEXT,
    producto_modelo TEXT,
    producto_elaboracion TEXT,
    producto_vencimiento TEXT,
    producto_descripcion TEXT,
    producto_foto TEXT,
    bodega_id INTEGER,
    FOREIGN KEY (bodega_id) REFERENCES bodega (bodega_id)
);

CREATE TABLE producto_compra (
    producto_compra_id INTEGER PRIMARY KEY AUTOINCREMENT,
    producto_compra_fecha TEXT,
    producto_compra_iva REAL,
    proveedor_id INTEGER,
    usuario_id INTEGER,
    FOREIGN KEY (proveedor_id) REFERENCES proveedor (proveedor_id),
    FOREIGN KEY (usuario_id) REFERENCES usuario (usuario_id)
);

CREATE TABLE producto_entrada (
    producto_entrada_id INTEGER PRIMARY KEY AUTOINCREMENT,
    producto_entrada_fecha TEXT,
    producto_entrada_cantidad INTEGER,
    producto_entrada_precio REAL,
    producto_entrada_comision REAL,
    producto_id INTEGER,
    producto_compra_id INTEGER,
    FOREIGN KEY (producto_id) REFERENCES producto (producto_id),
    FOREIGN KEY (producto_compra_id) REFERENCES producto_compra (producto_compra_id) ON DELETE CASCADE
);

CREATE TABLE producto_venta (
    producto_venta_id INTEGER PRIMARY KEY AUTOINCREMENT,
    producto_venta_fecha TEXT,
    producto_venta_iva REAL,
    cliente_id INTEGER,
    usuario_id INTEGER,
    FOREIGN KEY (usuario_id) REFERENCES usuario (usuario_id)
);

CREATE TABLE producto_salida (
    producto_salida_id INTEGER PRIMARY KEY AUTOINCREMENT,
    producto_salida_fecha TEXT,
    producto_salida_cantidad INTEGER,
    producto_salida_precio REAL,
    producto_salida_comision REAL,
    producto_id INTEGER,
    producto_venta_id INTEGER,
    FOREIGN KEY (producto_id) REFERENCES producto (producto_id),
    FOREIGN KEY (producto_venta_id) REFERENCES producto_venta (producto_venta_id) ON DELETE CASCADE
);
