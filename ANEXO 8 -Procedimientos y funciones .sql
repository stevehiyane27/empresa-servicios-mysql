-- ============================================================
-- ANEXO 8: PROCEDIMIENTOS Y FUNCIONES DE PROYECTO
-- Base de datos: empresa_servicios
-- ============================================================
-- Orden de ejecución recomendado:
--    1. Ejecutar primero todas las FUNCIONES 
--    2. Ejecutar después todos los PROCEDIMIENTOS 
--    3. Ejecutar las LLAMADAS DE PRUEBA al final
-- ============================================================

USE empresa_servicios;

-- ============================================================
-- FUNCIONES (10)
-- ============================================================

-- ------------------------------------------------------------
-- FUNCIÓN 1 
-- Título: Contar servicios contratados por una empresa
-- Descripción: Dado el NIF de una empresa cliente, devuelve
--              el número total de servicios que tiene contratados.
-- ------------------------------------------------------------
DELIMITER $$
DROP FUNCTION IF EXISTS fn_contar_servicios_empresa$$
CREATE FUNCTION fn_contar_servicios_empresa(p_nif VARCHAR(9))
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE total INT;
    SELECT COUNT(*) INTO total
    FROM servicio
    WHERE NIF_empresa = p_nif;
    RETURN IFNULL(total, 0);
END$$
DELIMITER ;


-- ------------------------------------------------------------
-- FUNCIÓN 2 
-- Título: Calcular coste mensual total de una empresa
-- Descripción: Dado el NIF de una empresa, devuelve la suma
--              de todos sus Precio_mes (gasto mensual total).
-- ------------------------------------------------------------
DELIMITER $$
DROP FUNCTION IF EXISTS fn_coste_mensual_empresa$$
CREATE FUNCTION fn_coste_mensual_empresa(p_nif VARCHAR(9))
RETURNS DECIMAL(12,2)
READS SQL DATA
BEGIN
    DECLARE total DECIMAL(12,2);
    SELECT SUM(Precio_mes) INTO total
    FROM servicio
    WHERE NIF_empresa = p_nif;
    RETURN IFNULL(total, 0.00);
END$$
DELIMITER ;


-- ------------------------------------------------------------
-- FUNCIÓN 3 
-- Título: Calcular dedicación total de un empleado
-- Descripción: Dado el cod_Asignacion de un empleado de plantilla,
--              devuelve la suma de sus porcentajes de participación
--              en todos los proyectos. Útil para detectar sobrecarga.
-- ------------------------------------------------------------
DELIMITER $$
DROP FUNCTION IF EXISTS fn_dedicacion_total_empleado$$
CREATE FUNCTION fn_dedicacion_total_empleado(p_cod_asig INT)
RETURNS DECIMAL(6,2)
READS SQL DATA
BEGIN
    DECLARE total DECIMAL(6,2);
    SELECT SUM(Porcentaje_participacion) INTO total
    FROM participa
    WHERE cod_Asignacion_personal = p_cod_asig;
    RETURN IFNULL(total, 0.00);
END$$
DELIMITER ;


-- ------------------------------------------------------------
-- FUNCIÓN 4 
-- Título: Obtener nombre completo del jefe directo de un empleado
-- Descripción: Dado el cod_Asignacion de cualquier empleado,
--              devuelve el nombre y apellido de su directivo lider.
--              Si no tiene jefe asignado, devuelve 'Sin jefe'.
-- ------------------------------------------------------------
DELIMITER $$
DROP FUNCTION IF EXISTS fn_nombre_jefe_directo$$
CREATE FUNCTION fn_nombre_jefe_directo(p_cod_asig INT)
RETURNS VARCHAR(101)
READS SQL DATA
BEGIN
    DECLARE v_cod_jefe INT;
    DECLARE v_nombre   VARCHAR(101);

    SELECT cod_Asignacion INTO v_cod_jefe
    FROM directivo
    WHERE cod_Personal = p_cod_asig
    LIMIT 1;

    SELECT CONCAT(Nombre, ' ', Apellido) INTO v_nombre
    FROM personal
    WHERE cod_Asignacion = v_cod_jefe
    LIMIT 1;

    RETURN IFNULL(v_nombre, 'Sin jefe asignado');
END$$
DELIMITER ;


-- ------------------------------------------------------------
-- FUNCIÓN 5 
-- Título: Obtener el presupuesto máximo entre todos los proyectos
--         de desarrollo
-- Descripción: Devuelve el presupuesto más alto registrado en
--              pro_desarrollo, sin parámetros de entrada.
-- ------------------------------------------------------------
DELIMITER $$
DROP FUNCTION IF EXISTS fn_presupuesto_maximo$$
CREATE FUNCTION fn_presupuesto_maximo()
RETURNS DECIMAL(12,2)
READS SQL DATA
BEGIN
    DECLARE maximo DECIMAL(12,2);
    SELECT MAX(Presupuesto) INTO maximo
    FROM pro_desarrollo;
    RETURN IFNULL(maximo, 0.00);
END$$
DELIMITER ;


-- ------------------------------------------------------------
-- FUNCIÓN 6 
-- Título: Contar empleados de plantilla bajo un directivo
-- Descripción: Dado el cod_Asignacion de un directivo, cuenta
--              cuántos empleados de plantilla supervisa directamente.
-- ------------------------------------------------------------
DELIMITER $$
DROP FUNCTION IF EXISTS fn_contar_plantilla_directivo$$
CREATE FUNCTION fn_contar_plantilla_directivo(p_cod_dir INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE total INT;
    SELECT COUNT(*) INTO total
    FROM directivo d
    JOIN personal p ON d.cod_Personal = p.cod_Asignacion
    WHERE d.cod_Asignacion = p_cod_dir
      AND p.Actividad = 'Plantilla';
    RETURN IFNULL(total, 0);
END$$
DELIMITER ;


-- ------------------------------------------------------------
-- FUNCIÓN 7 
-- Título: Precio medio mensual de servicios de tipo Personal
-- Descripción: Calcula el precio medio mensual de todos los
--              servicios cuyo Tipo_servicio sea 'Personal'.
-- ------------------------------------------------------------
DELIMITER $$
DROP FUNCTION IF EXISTS fn_precio_medio_personal$$
CREATE FUNCTION fn_precio_medio_personal()
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE media DECIMAL(10,2);
    SELECT AVG(Precio_mes) INTO media
    FROM servicio
    WHERE Tipo_servicio = 'Personal';
    RETURN IFNULL(media, 0.00);
END$$
DELIMITER ;


-- ------------------------------------------------------------
-- FUNCIÓN 8 
-- Título: Verificar si un proyecto tiene registro de desarrollo
-- Descripción: Dado un Cod_Proyecto, devuelve 1 si el proyecto
--              existe en pro_desarrollo, o 0 en caso contrario.
-- ------------------------------------------------------------
DELIMITER $$
DROP FUNCTION IF EXISTS fn_es_proyecto_desarrollo$$
CREATE FUNCTION fn_es_proyecto_desarrollo(p_cod_proy INT)
RETURNS TINYINT(1)
READS SQL DATA
BEGIN
    DECLARE existe TINYINT(1);
    SELECT COUNT(*) INTO existe
    FROM pro_desarrollo
    WHERE Cod_Proyecto = p_cod_proy;
    RETURN IF(existe > 0, 1, 0);
END$$
DELIMITER ;


-- ------------------------------------------------------------
-- FUNCIÓN 9
-- Título: Obtener el plazo de ejecución de un proyecto estratégico
-- Descripción: Dado un Cod_Proyecto, devuelve su Plazo_Ejecucion
--              si es estratégico, o 'No es estratégico' si no lo es.
-- ------------------------------------------------------------
DELIMITER $$
DROP FUNCTION IF EXISTS fn_plazo_proyecto_estrategico$$
CREATE FUNCTION fn_plazo_proyecto_estrategico(p_cod_proy INT)
RETURNS VARCHAR(50)
READS SQL DATA
BEGIN
    DECLARE v_plazo VARCHAR(50);
    SELECT Plazo_Ejecucion INTO v_plazo
    FROM pro_estrategico
    WHERE Cod_Proyecto = p_cod_proy
    LIMIT 1;
    RETURN IFNULL(v_plazo, 'No es estratégico');
END$$
DELIMITER ;


-- ------------------------------------------------------------
-- FUNCIÓN 10
-- Título: Contar participantes en un proyecto de desarrollo
-- Descripción: Dado un Cod_Proyecto, devuelve cuántos empleados
--              están asignados a ese proyecto en la tabla participa.
-- ------------------------------------------------------------
DELIMITER $$
DROP FUNCTION IF EXISTS fn_contar_participantes_proyecto$$
CREATE FUNCTION fn_contar_participantes_proyecto(p_cod_proy INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE total INT;
    SELECT COUNT(*) INTO total
    FROM participa
    WHERE Cod_Proyecto = p_cod_proy;
    RETURN IFNULL(total, 0);
END$$
DELIMITER ;


-- ============================================================
--   PROCEDIMIENTOS (10) 
-- ============================================================

-- ------------------------------------------------------------
-- PROCEDIMIENTO 1 
-- Título: Listar proyectos en los que participa un empleado
-- Descripción: Dado el cod_Asignacion de un empleado, muestra
--              todos los proyectos en los que participa junto
--              con su porcentaje de dedicación.
-- ------------------------------------------------------------
DELIMITER $$
DROP PROCEDURE IF EXISTS sp_listar_proyectos_empleado$$
CREATE PROCEDURE sp_listar_proyectos_empleado(IN p_cod_asig INT)
BEGIN
    SELECT
        pr.Cod_Proyecto,
        pr.Nombre             AS nombre_proyecto,
        pr.Esfuerzo,
        pa.Porcentaje_participacion
    FROM proyecto pr
    JOIN participa pa ON pr.Cod_Proyecto = pa.Cod_Proyecto
    WHERE pa.cod_Asignacion_personal = p_cod_asig
    ORDER BY pa.Porcentaje_participacion DESC;
END$$
DELIMITER ;


-- ------------------------------------------------------------
-- PROCEDIMIENTO 2 
-- Título: Listar todo el personal bajo un directivo
-- Descripción: Dado el cod_Asignacion de un directivo, muestra
--              nombre, apellido, actividad y especialidad de
--              todos los empleados que supervisa directamente.
-- ------------------------------------------------------------
DELIMITER $$
DROP PROCEDURE IF EXISTS sp_listar_personal_directivo$$
CREATE PROCEDURE sp_listar_personal_directivo(IN p_cod_dir INT)
BEGIN
    SELECT
        p.cod_Asignacion,
        p.Nombre,
        p.Apellido,
        p.Actividad,
        p.Especialidad,
        p.Telefono
    FROM personal p
    JOIN directivo d ON p.cod_Asignacion = d.cod_Personal
    WHERE d.cod_Asignacion = p_cod_dir
    ORDER BY p.Apellido;
END$$
DELIMITER ;


-- ------------------------------------------------------------
-- PROCEDIMIENTO 3 
-- Título: Resumen estadístico de servicios de una empresa
-- Descripción: Dado el NIF de una empresa, devuelve mediante
--              parámetros OUT: el nº de servicios de Personal,
--              el nº de servicios de Proyectos y el coste total.
--              Reutiliza fn_coste_mensual_empresa (Función 2).
-- ------------------------------------------------------------
DELIMITER $$
DROP PROCEDURE IF EXISTS sp_resumen_servicios_empresa$$
CREATE PROCEDURE sp_resumen_servicios_empresa(
    IN  p_nif           VARCHAR(9),
    OUT p_num_personal  INT,
    OUT p_num_proyectos INT,
    OUT p_coste_total   DECIMAL(12,2)
)
BEGIN
    SELECT
        SUM(CASE WHEN Tipo_servicio = 'Personal'  THEN 1 ELSE 0 END),
        SUM(CASE WHEN Tipo_servicio = 'Proyectos' THEN 1 ELSE 0 END)
    INTO p_num_personal, p_num_proyectos
    FROM servicio
    WHERE NIF_empresa = p_nif;

    -- Reutiliza la función fn_coste_mensual_empresa
    SET p_coste_total = fn_coste_mensual_empresa(p_nif);
END$$
DELIMITER ;


-- ------------------------------------------------------------
-- PROCEDIMIENTO 4
-- Título: Insertar empresa cliente con validación de NIF duplicado
-- Descripción: Intenta insertar una nueva empresa. Si el NIF ya
--              existe (error 1062), captura el error y devuelve
--              p_error = 1. Si va bien, p_error = 0.
-- ------------------------------------------------------------
DELIMITER $$
DROP PROCEDURE IF EXISTS sp_insertar_empresa$$
CREATE PROCEDURE sp_insertar_empresa(
    IN  p_nif      VARCHAR(9),
    IN  p_nombre   VARCHAR(50),
    IN  p_telefono VARCHAR(20),
    OUT p_error    INT
)
BEGIN
    DECLARE CONTINUE HANDLER FOR 1062 SET p_error = 1;
    SET p_error = 0;
    INSERT INTO empresa (NIF, Nombre, Telefono)
    VALUES (p_nif, p_nombre, p_telefono);
END$$
DELIMITER ;


-- ------------------------------------------------------------
-- PROCEDIMIENTO 5 
-- Título: Insertar empleado de plantilla con validación
-- Descripción: Inserta un nuevo empleado en personal. Si el
--              cod_Asignacion ya existe (error 1062), captura
--              el error y devuelve p_error = 1.
-- ------------------------------------------------------------
DELIMITER $$
DROP PROCEDURE IF EXISTS sp_insertar_personal$$
CREATE PROCEDURE sp_insertar_personal(
    IN  p_cod         INT,
    IN  p_nombre      VARCHAR(50),
    IN  p_apellido    VARCHAR(50),
    IN  p_direccion   VARCHAR(150),
    IN  p_actividad   VARCHAR(50),
    IN  p_telefono    VARCHAR(20),
    IN  p_especialidad VARCHAR(50),
    OUT p_error       INT
)
BEGIN
    DECLARE CONTINUE HANDLER FOR 1062 SET p_error = 1;
    SET p_error = 0;
    INSERT INTO personal
        (cod_Asignacion, Nombre, Apellido, Direccion, Actividad, Telefono, Especialidad)
    VALUES
        (p_cod, p_nombre, p_apellido, p_direccion, p_actividad, p_telefono, p_especialidad);
END$$
DELIMITER ;


-- ------------------------------------------------------------
-- PROCEDIMIENTO 6 
-- Título: Crear proyecto de desarrollo con presupuesto (atómico)
-- Descripción: Inserta un proyecto en `proyecto` y su presupuesto
--              en `pro_desarrollo` dentro de una transacción.
--              Si cualquier INSERT falla, hace ROLLBACK completo
--              y devuelve p_error = 1.
-- ------------------------------------------------------------
DELIMITER $$
DROP PROCEDURE IF EXISTS sp_crear_proyecto_desarrollo$$
CREATE PROCEDURE sp_crear_proyecto_desarrollo(
    IN  p_cod_proy    INT,
    IN  p_nombre      VARCHAR(50),
    IN  p_esfuerzo    DECIMAL(5,2),
    IN  p_presupuesto DECIMAL(12,2),
    OUT p_error       INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_error = 1;
    END;

    SET p_error = 0;
    START TRANSACTION;
        INSERT INTO proyecto (Cod_Proyecto, Nombre, Esfuerzo)
        VALUES (p_cod_proy, p_nombre, p_esfuerzo);

        INSERT INTO pro_desarrollo (Cod_Proyecto, Presupuesto)
        VALUES (p_cod_proy, p_presupuesto);
    COMMIT;
END$$
DELIMITER ;


-- ------------------------------------------------------------
-- PROCEDIMIENTO 7 
-- Título: Registrar servicio de personal de forma atómica
-- Descripción: Añade una fila en `servicio` de tipo 'Personal'
--              dentro de una transacción protegida. Si el
--              Codigo_servicio ya existe o el cod_Asignacion
--              no existe en personal, hace ROLLBACK.
-- ------------------------------------------------------------
DELIMITER $$
DROP PROCEDURE IF EXISTS sp_registrar_servicio_personal$$
CREATE PROCEDURE sp_registrar_servicio_personal(
    IN  p_cod_serv  INT,
    IN  p_nif       VARCHAR(9),
    IN  p_precio    DECIMAL(10,2),
    IN  p_cod_asig  INT,
    OUT p_error     INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SET p_error = 1;
        ROLLBACK;
    END;

    SET p_error = 0;
    START TRANSACTION;
        INSERT INTO servicio 
            (Codigo_servicio, NIF_empresa, Precio_mes, Tipo_servicio, cod_Asignacion, Cod_Proyecto)
        VALUES 
            (p_cod_serv, p_nif, p_precio, 'Personal', p_cod_asig, NULL);
    COMMIT;
END$$
DELIMITER ;


-- ------------------------------------------------------------
-- PROCEDIMIENTO 8 
-- Título: Actualizar precio de un servicio con doble control
-- Descripción: Actualiza el Precio_mes de un servicio dado su
--              Codigo_servicio. Captura tanto errores críticos
--              (SQLEXCEPTION) como advertencias (SQLWARNING)
--              devolviendo p_error = 1 si algo falla.
-- ------------------------------------------------------------
DELIMITER $$
DROP PROCEDURE IF EXISTS sp_actualizar_precio_servicio$$
CREATE PROCEDURE sp_actualizar_precio_servicio(
    IN  p_cod_serv  INT,
    IN  p_nuevo_precio DECIMAL(10,2),
    OUT p_error     INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION, SQLWARNING
    BEGIN
        ROLLBACK;
        SET p_error = 1;
    END;

    SET p_error = 0;
    START TRANSACTION;
        UPDATE servicio
        SET Precio_mes = p_nuevo_precio
        WHERE Codigo_servicio = p_cod_serv;

        IF ROW_COUNT() = 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Error: Código de servicio no encontrado';
        END IF;
    COMMIT;
END$$
DELIMITER ;


-- ------------------------------------------------------------
-- PROCEDIMIENTO 9
-- Título: Listar servicios de tipo Personal de una empresa
-- Descripción: Dado el NIF de una empresa, muestra todos los
--              servicios de tipo Personal que tiene contratados
--              junto con el nombre del empleado asignado y
--              el precio mensual.
-- ------------------------------------------------------------
DELIMITER $$
DROP PROCEDURE IF EXISTS sp_listar_servicios_personal_empresa$$
CREATE PROCEDURE sp_listar_servicios_personal_empresa(IN p_nif VARCHAR(9))
BEGIN
    SELECT
        s.Codigo_servicio,
        s.Precio_mes,
        p.Nombre,
        p.Apellido,
        p.Especialidad
    FROM servicio s
    JOIN personal p ON s.cod_Asignacion = p.cod_Asignacion
    WHERE s.NIF_empresa = p_nif
      AND s.Tipo_servicio = 'Personal'
    ORDER BY s.Precio_mes DESC;
END$$
DELIMITER ;

-- ------------------------------------------------------------
-- PROCEDIMIENTO 10
-- Título: Listar proyectos estratégicos con su directivo gestor
-- Descripción: Muestra todos los proyectos estratégicos junto
--              con el nombre del directivo responsable y el
--              plazo de ejecución estimado.
-- ------------------------------------------------------------
DELIMITER $$
DROP PROCEDURE IF EXISTS sp_listar_estrategicos_con_gestor$$
CREATE PROCEDURE sp_listar_estrategicos_con_gestor()
BEGIN
    SELECT
        pr.Cod_Proyecto,
        pr.Nombre          AS nombre_proyecto,
        pr.Esfuerzo,
        pe.Plazo_Ejecucion,
        p.Nombre           AS nombre_directivo,
        p.Apellido         AS apellido_directivo
    FROM pro_estrategico pe
    JOIN proyecto pr ON pe.Cod_Proyecto = pr.Cod_Proyecto
    JOIN personal p  ON pe.cod_Directivo = p.cod_Asignacion
    ORDER BY pr.Cod_Proyecto;
END$$
DELIMITER ;

-- ============================================================
--  LLAMADAS DE PRUEBA 
-- Ejecutar estas sentencias después de crear todas las
-- funciones y procedimientos anteriores.
-- ============================================================

-- ── PRUEBAS DE FUNCIONES ──────────────────────────────────

-- F1: Contar servicios de la empresa 'A28001111'
SELECT fn_contar_servicios_empresa('A28001111') AS total_servicios;

-- F2: Coste mensual total de la empresa 'B28002222'
SELECT fn_coste_mensual_empresa('B28002222') AS coste_mensual_eur;

-- F3: Dedicación total del empleado 201 (Jose García)
SELECT fn_dedicacion_total_empleado(201) AS dedicacion_pct;

-- F4: Nombre del jefe del empleado 205 (Pedro Gómez)
SELECT fn_nombre_jefe_directo(205) AS jefe_directo;

-- F5: Presupuesto máximo de todos los proyectos de desarrollo
SELECT fn_presupuesto_maximo() AS presupuesto_max_eur;

-- F6: Cuántos empleados de plantilla supervisa el directivo 111
SELECT fn_contar_plantilla_directivo(111) AS empleados_a_cargo;

-- F7: Precio medio mensual de servicios de tipo Personal
SELECT fn_precio_medio_personal() AS precio_medio_eur;

-- F8: ¿El proyecto 5 es de desarrollo?
SELECT fn_es_proyecto_desarrollo(5)  AS es_desarrollo_5,
       fn_es_proyecto_desarrollo(99) AS es_desarrollo_99;

-- F9: Plazo del proyecto 5 (estratégico) y del proyecto 99 (no estratégico)
SELECT fn_plazo_proyecto_estrategico(5)  AS plazo_proy5,
       fn_plazo_proyecto_estrategico(99) AS plazo_proy99;

-- F10: Cuántos participantes tiene el proyecto 5
SELECT fn_contar_participantes_proyecto(5) AS num_participantes;


-- ── PRUEBAS DE PROCEDIMIENTOS ────────────────────────────

-- P1: Proyectos del empleado 204
CALL sp_listar_proyectos_empleado(204);

-- P2: Personal bajo el directivo 111
CALL sp_listar_personal_directivo(111);

-- P3: Resumen de servicios de la empresa 'A28001111'
CALL sp_resumen_servicios_empresa('A28001111', @personal, @proyectos, @coste);
SELECT @personal  AS servicios_personal,
       @proyectos AS servicios_proyectos,
       @coste     AS coste_mensual_total;

-- P4: Insertar empresa nueva (éxito) y luego duplicada (error controlado)
CALL sp_insertar_empresa('Z99999999', 'Empresa Test S.L.', '900000001', @err);
SELECT IF(@err = 0, 'Empresa insertada OK', 'Error: NIF duplicado') AS resultado_p4a;

-- P5: Insertar empleado nuevo (éxito) y luego duplicado (error controlado)
CALL sp_insertar_personal(9001, 'Nuevo', 'Empleado', 'Calle Test 1',
                          'Plantilla', '699000001', 'Testing', @err);
SELECT IF(@err = 0, 'Empleado insertado OK', 'Error: cod duplicado') AS resultado_p5a;

-- P6: Crear proyecto de desarrollo nuevo (éxito con DECIMAL) y duplicado (ROLLBACK)
CALL sp_crear_proyecto_desarrollo(999, 'Proyecto Prueba', 5.50, 30000.00, @err);
SELECT IF(@err = 0, 'Proyecto creado OK', 'Error: transacción revertida') AS resultado_p6a;

CALL sp_crear_proyecto_desarrollo(1, 'Duplicado', 1.00, 1000.00, @err);
SELECT IF(@err = 0, 'Proyecto creado OK', 'Error: transacción revertida') AS resultado_p6b;

-- P7: Registrar nuevo servicio de personal (éxito)
CALL sp_registrar_servicio_personal(998, 'A28001111', 2700.00, 9001, @err);
SELECT IF(@err = 0, 'Servicio registrado OK', 'Error: transacción revertida') AS resultado_p7a;

-- P8: Actualizar precio del servicio 1 (éxito)
CALL sp_actualizar_precio_servicio(1, 2000.00, @err);
SELECT IF(@err = 0, 'Precio actualizado OK', 'Error: servicio no encontrado') AS resultado_p8a;

-- P9:  Listar servicios de tipo Personal de una empresa
CALL sp_listar_servicios_personal_empresa('A28001111');

-- P10: Listar proyectos estratégicos con su directivo gestor
CALL sp_listar_estrategicos_con_gestor();