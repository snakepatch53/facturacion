-- Datos iniciales para SQLite.
-- Equivalente a a_DOC/db_data.sql (MySQL).

INSERT INTO informacion (
    informacion_id,
    informacion_nombre,
    informacion_sigla,
    informacion_logo,
    informacion_icon,
    informacion_ciudad,
    informacion_direccion,
    informacion_telefono,
    informacion_celular,
    informacion_email,
    informacion_iva,
    informacion_primary_background,
    informacion_primary_background_hover,
    informacion_primary_color,
    informacion_primary_color_hover,
    informacion_secondary_background,
    informacion_secondary_background_hover,
    informacion_secondary_color,
    informacion_secondary_color_hover,
    informacion_tertiary_background,
    informacion_tertiary_background_hover,
    informacion_tertiary_color,
    informacion_tertiary_color_hover,
    informacion_success,
    informacion_info,
    informacion_warnning,
    informacion_error
) VALUES (
    1,
    'Maria Auxiliadora',
    'M.A.',
    NULL,
    NULL,
    'Sucua',
    '24 de mayo',
    '0980199937',
    '0700500601',
    'empresa@email.com',
    12,
    '#7BB12C',
    '#669224',
    '#ffffff',
    '#f0f0f0',
    '#292D3E',
    '#242736',
    '#ffffff',
    '#f0f0f0',
    '#FFFFFF',
    '#d5d5d5',
    '#1b1b1b',
    '#000000',
    '#19A15F',
    '#427ad5',
    '#FFCD42',
    '#DD5145'
);

INSERT INTO privilegio (
    privilegio_id,
    privilegio_nombre,
    privilegio_informacion,
    privilegio_privilegio,
    privilegio_usuario,
    privilegio_bodega,
    privilegio_proveedor,
    privilegio_cliente,
    privilegio_producto,
    privilegio_compra,
    privilegio_venta
) VALUES (
    1,
    'Administrador',
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1,
    1
);

INSERT INTO usuario (
    usuario_id,
    usuario_nombre,
    usuario_user,
    usuario_pass,
    usuario_foto,
    privilegio_id
) VALUES (
    1,
    'Administrador',
    'admin',
    '21232f297a57a5a743894a0e4a801fc3',
    NULL,
    1
);
