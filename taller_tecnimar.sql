PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS usuarios (
  id_usuario INTEGER PRIMARY KEY AUTOINCREMENT,
  nombre TEXT NOT NULL,
  correo TEXT NOT NULL UNIQUE,
  password TEXT NOT NULL,
  rol TEXT NOT NULL CHECK(rol IN ('Administrador', 'Tecnico')),
  estado_cuenta TEXT NOT NULL DEFAULT 'Activo'
);

CREATE TABLE IF NOT EXISTS clientes (
  id_cliente INTEGER PRIMARY KEY AUTOINCREMENT,
  nombre TEXT NOT NULL,
  telefono TEXT NOT NULL,
  correo TEXT,
  direccion TEXT
);

CREATE TABLE IF NOT EXISTS articulos (
  id_articulo INTEGER PRIMARY KEY AUTOINCREMENT,
  id_cliente INTEGER NOT NULL,
  marca TEXT NOT NULL,
  modelo TEXT,
  tipo_articulo TEXT NOT NULL,
  numero_serie TEXT,
  FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS ordenes (
  id_orden INTEGER PRIMARY KEY AUTOINCREMENT,
  id_cliente INTEGER NOT NULL,
  id_articulo INTEGER NOT NULL,
  id_usuario INTEGER NOT NULL,
  fecha_ingreso TEXT NOT NULL,
  fecha_entrega_estimada TEXT,
  falla_reportada TEXT NOT NULL,
  diagnostico TEXT,
  estado TEXT NOT NULL DEFAULT 'Recibido',
  costo_mano_obra INTEGER NOT NULL DEFAULT 0,
  costo_total INTEGER NOT NULL DEFAULT 0,
  FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  FOREIGN KEY (id_articulo) REFERENCES articulos(id_articulo)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS repuestos (
  id_repuesto INTEGER PRIMARY KEY AUTOINCREMENT,
  id_orden INTEGER NOT NULL,
  nombre_repuesto TEXT NOT NULL,
  cantidad INTEGER NOT NULL,
  precio_unitario INTEGER NOT NULL,
  stock INTEGER NOT NULL,
  FOREIGN KEY (id_orden) REFERENCES ordenes(id_orden)
    ON UPDATE CASCADE ON DELETE CASCADE
);
INSERT OR IGNORE INTO usuarios (id_usuario, nombre, correo, password, rol) 
VALUES (1, 'Estiven Ortiz', 'admin@tecnimar.com', 'hash_seguro_123', 'Administrador');

INSERT OR IGNORE INTO clientes (id_cliente, nombre, telefono, correo, direccion) 
VALUES (1, 'Carlos Pérez', '3105551234', 'carlos@correo.com', 'Calle 10 # 5-20, Girardot');

INSERT OR IGNORE INTO articulos (id_articulo, id_cliente, marca, modelo, tipo_articulo, numero_serie) 
VALUES (1, 1, 'Samurai', 'Air Pro', 'Pedestal', 'SAM-98765');

INSERT OR IGNORE INTO ordenes (id_orden, id_cliente, id_articulo, id_usuario, fecha_ingreso, falla_reportada, estado, costo_mano_obra, costo_total) 
VALUES (1, 1, 1, 1, '2026-12-07 10:00:00', 'No gira y hace ruido en el motor', 'En revision', 25000, 40000);

INSERT OR IGNORE INTO repuestos (id_repuesto, id_orden, nombre_repuesto, cantidad, precio_unitario, stock) 
VALUES (1, 1, 'Bujes y eje', 1, 15000, 12);

SELECT * FROM usuarios;
SELECT * FROM clientes;
SELECT * FROM articulos;
SELECT * FROM ordenes;
SELECT * FROM repuestos;