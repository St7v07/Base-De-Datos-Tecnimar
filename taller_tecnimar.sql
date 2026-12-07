PRAGMA foreign_keys = OFF;

DROP TABLE IF EXISTS repuestos;
DROP TABLE IF EXISTS ordenes;
DROP TABLE IF EXISTS articulos;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS usuarios;

PRAGMA foreign_keys = ON;

CREATE TABLE usuarios (
  id_usuario INTEGER PRIMARY KEY AUTOINCREMENT,
  nombre TEXT NOT NULL,
  correo TEXT NOT NULL UNIQUE,
  password TEXT NOT NULL,
  telefono TEXT NOT NULL,
  direccion TEXT,
  rol TEXT NOT NULL CHECK(rol IN (
    'Administrador (Gerente)',
    'Recepcionista (Atención al cliente)',
    'Técnico',
    'Encargado de inventario',
    'Cliente'
  )),
  estado_cuenta TEXT NOT NULL DEFAULT 'Activo'
);

CREATE TABLE articulos (
  id_articulo INTEGER PRIMARY KEY AUTOINCREMENT,
  id_cliente INTEGER NOT NULL,
  marca TEXT NOT NULL,
  modelo TEXT,
  tipo_articulo TEXT NOT NULL,
  numero_serie TEXT,
  FOREIGN KEY (id_cliente) REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE ordenes (
  id_orden INTEGER PRIMARY KEY AUTOINCREMENT,
  id_cliente INTEGER NOT NULL,
  id_articulo INTEGER NOT NULL,
  id_recepcionista INTEGER NOT NULL,
  id_tecnico INTEGER NOT NULL,
  fecha_ingreso TEXT NOT NULL,
  fecha_entrega_estimada TEXT,
  falla_reportada TEXT NOT NULL,
  diagnostico TEXT,
  estado TEXT NOT NULL DEFAULT 'Recibido',
  costo_mano_obra INTEGER NOT NULL DEFAULT 0,
  costo_total INTEGER NOT NULL DEFAULT 0,
  FOREIGN KEY (id_cliente) REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  FOREIGN KEY (id_articulo) REFERENCES articulos(id_articulo)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  FOREIGN KEY (id_recepcionista) REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  FOREIGN KEY (id_tecnico) REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE repuestos (
  id_repuesto INTEGER PRIMARY KEY AUTOINCREMENT,
  id_orden INTEGER NOT NULL,
  id_encargado_inventario INTEGER NOT NULL,
  nombre_repuesto TEXT NOT NULL,
  cantidad INTEGER NOT NULL,
  precio_unitario INTEGER NOT NULL,
  stock INTEGER NOT NULL,
  FOREIGN KEY (id_orden) REFERENCES ordenes(id_orden)
    ON UPDATE CASCADE ON DELETE CASCADE,
  FOREIGN KEY (id_encargado_inventario) REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

-- Datos de prueba con los 5 roles
INSERT INTO usuarios (nombre, correo, password, telefono, direccion, rol) VALUES
('Estiven Ortiz', 'gerente@tecnimar.com', 'hash_admin_01', '3101112233', 'Sede Principal Girardot', 'Administrador (Gerente)'),
('Laura Gómez', 'recepcion@tecnimar.com', 'hash_recep_02', '3112223344', 'Sede Principal Girardot', 'Recepcionista (Atención al cliente)'),
('Juan Camilo Muñoz', 'tecnico@tecnimar.com', 'hash_tec_03', '3123334455', 'Taller Zona Técnica', 'Técnico'),
('Andrés Mejía', 'inventario@tecnimar.com', 'hash_inv_04', '3134445566', 'Bodega Repuestos', 'Encargado de inventario'),
('Carlos Pérez', 'carlos@correo.com', 'hash_cli_05', '3105551234', 'Calle 10 # 5-20, Girardot', 'Cliente');

INSERT INTO articulos (id_cliente, marca, modelo, tipo_articulo, numero_serie)
VALUES (5, 'Samurai', 'Air Pro', 'Pedestal', 'SAM-98765');

INSERT INTO ordenes (
  id_cliente, id_articulo, id_recepcionista, id_tecnico,
  fecha_ingreso, falla_reportada, diagnostico, estado, costo_mano_obra, costo_total
) VALUES (
  5, 1, 2, 3,
  '2026-12-07 10:15:00', 'No gira y hace ruido en el motor', 'Bujes desgastados y eje rayado', 'En revision', 25000, 40000
);

INSERT INTO repuestos (id_orden, id_encargado_inventario, nombre_repuesto, cantidad, precio_unitario, stock)
VALUES (1, 4, 'Bujes y eje', 1, 15000, 12);

SELECT * FROM usuarios;
SELECT * FROM articulos;
SELECT * FROM ordenes;
SELECT * FROM repuestos;