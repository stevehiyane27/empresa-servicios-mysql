# Base de Datos: Empresa de Servicios (MySQL)

Diseño e implementación completa de una base de datos relacional en **MySQL** para la gestión de una empresa de servicios, cubriendo desde el modelado conceptual hasta la lógica de negocio en servidor, optimización y respaldo.

## Arquitectura y Contenido del Proyecto

| Archivo | Descripción |
| :--- | :--- |
| `ANEXO 1 -MER-empresa-de-servicios.drawio` | Modelo Entidad-Relación (diseño conceptual) |
| `ANEXO 1 -MR-Empresa-de-servicios.drawio` | Modelo Relacional (diseño lógico y cardinalidades) |
| `ANEXO 2 -creacion-bb-dd-empresa-de-servicios.sql` | Script DDL de creación de tablas respetando dependencias de claves foráneas |
| `ANEXO 3 -insercion-datos-empresa-de-servicios.sql` | Script DML con carga de datos de prueba |
| `ANEXO 4 -consulta-empresa-de-servicios.sql` | Consultas SQL de negocio y análisis |
| `ANEXO 5 -indices-empresa-de-servicios.sql` | Índices para optimización de búsquedas y filtros frecuentes |
| `ANEXO 6 -vistas-empresa-de-servicios.sql` | Vistas para simplificar consultas complejas (jerarquías, participantes, proyectos) |
| `ANEXO 7- triggers_empresa_servicios.sql` | Triggers `BEFORE INSERT` / `BEFORE UPDATE` con validación mediante `SIGNAL SQLSTATE '45000'` |
| `ANEXO 8 -Procedimientos y funciones .sql` | 10 funciones y procedimientos almacenados con llamadas de prueba |
| `ANEXO 9 - 03-05-2026-copia-de-seguridad-03-05-2026-de-EmpresaDeServicio.sql` | Copia de seguridad completa de la base de datos |

## Modelo de Datos

La base de datos `empresa_servicios` se estructura en 8 tablas principales:
* `empresa`, `personal`, `proyecto`
* `directivo` (jerarquía sobre `personal`)
* `participa` (relación N:M entre `personal` y `proyecto`)
* `pro_desarrollo` y `pro_estrategico` (especialización de `proyecto`)
* `servicio` (contratación de servicios por `empresa` vinculados a `personal` o `proyecto`, validados mediante triggers)

## Orden de Ejecución en MySQL

1. `ANEXO 2 -creacion-bb-dd-empresa-de-servicios.sql`
2. `ANEXO 3 -insercion-datos-empresa-de-servicios.sql`
3. `ANEXO 5 -indices-empresa-de-servicios.sql`
4. `ANEXO 6 -vistas-empresa-de-servicios.sql`
5. `ANEXO 7- triggers_empresa_servicios.sql`
6. `ANEXO 8 -Procedimientos y funciones .sql`
7. `ANEXO 4 -consulta-empresa-de-servicios.sql` (consultas de verificación)
