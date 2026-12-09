# Base de Datos - Taller Tecnimar

Modelo Entidad-Relación (MER) y estructura física en SQLite para el sistema de gestión de reparación de ventiladores y repuestos **Taller Tecnimar**.

## Diagrama Entidad-Relación (1:N)
![Diagrama MER Taller Tecnimar](Base%20De%20Datos%20Tecnimar.drawio.png)

![Diagrama SQL Designer](diagrama_sqldesigner.png)

## Estructura y Roles
- **Tablas:** `usuarios`, `articulos`, `ordenes`, `repuestos` (cardinalidad estricta Uno a Muchos `1:N`).
- **Roles soportados:** Administrador (Gerente), Recepcionista (Atención al cliente), Técnico, Encargado de inventario y Cliente.
