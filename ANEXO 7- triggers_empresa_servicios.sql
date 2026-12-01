-- -> SECCIÓN DE TRIGGERS PARA INTEGRIDAD DE SERVICIO

USE empresa_servicios;

DELIMITER //

-- ------------------------------------------------------------
-- TRIGGER 1: Integridad en inserción de servicios
-- ------------------------------------------------------------
DROP TRIGGER IF EXISTS TR_SERVICIO_INSERT_INTEGRITY //
CREATE TRIGGER TR_SERVICIO_INSERT_INTEGRITY
BEFORE INSERT ON servicio
FOR EACH ROW
BEGIN
    -- Validación para tipo Personal 
    IF NEW.Tipo_servicio = 'Personal' AND (NEW.cod_Asignacion IS NULL OR NEW.Cod_Proyecto IS NOT NULL) THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Error: Tipo Personal requiere cod_Asignacion y Cod_Proyecto en NULL';
    END IF;

    -- Validación para tipo Proyectos
    IF NEW.Tipo_servicio = 'Proyectos' AND (NEW.Cod_Proyecto IS NULL OR NEW.cod_Asignacion IS NOT NULL) THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Error: Tipo Proyectos requiere Cod_Proyecto y cod_Asignacion en NULL';
    END IF;
END //

-- ------------------------------------------------------------
-- TRIGGER 2: Integridad en actualización de servicios
-- ------------------------------------------------------------
DROP TRIGGER IF EXISTS TR_SERVICIO_UPDATE_INTEGRITY //
CREATE TRIGGER TR_SERVICIO_UPDATE_INTEGRITY
BEFORE UPDATE ON servicio
FOR EACH ROW
BEGIN
    IF NEW.Tipo_servicio = 'Personal' AND (NEW.cod_Asignacion IS NULL OR NEW.Cod_Proyecto IS NOT NULL) THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Error: Actualizacion invalida para servicio de Personal';
    END IF;

    IF NEW.Tipo_servicio = 'Proyectos' AND (NEW.Cod_Proyecto IS NULL OR NEW.cod_Asignacion IS NOT NULL) THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Error: Actualizacion invalida para servicio de Proyectos';
    END IF;
END //

-- ------------------------------------------------------------
-- TRIGGER 3: Estandarización de nombres
-- Título: Limpieza automática de datos de personal
-- Descripción: Elimina espacios en blanco innecesarios en los 
--              nombres y apellidos antes de insertar.
-- ------------------------------------------------------------
DROP TRIGGER IF EXISTS TR_PERSONAL_LIMPIEZA_TEXTO //
CREATE TRIGGER TR_PERSONAL_LIMPIEZA_TEXTO
BEFORE INSERT ON personal
FOR EACH ROW
BEGIN
    SET NEW.Nombre = TRIM(NEW.Nombre);
    SET NEW.Apellido = TRIM(NEW.Apellido);
END //

-- ------------------------------------------------------------
-- TRIGGER 4
-- Título: Validación de presupuesto económico positivo
-- Descripción: Asegura que todo proyecto de desarrollo tenga
--              un presupuesto mayor a cero.
-- ------------------------------------------------------------
DROP TRIGGER IF EXISTS TR_PRESUPUESTO_POSITIVO //
CREATE TRIGGER TR_PRESUPUESTO_POSITIVO
BEFORE INSERT ON pro_desarrollo
FOR EACH ROW
BEGIN
    IF NEW.Presupuesto <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El presupuesto del proyecto debe ser mayor a 0';
    END IF;
END //

-- ------------------------------------------------------------
-- TRIGGER 5
-- Título: Control de límite de participación individual
-- Descripción: Bloquea inserciones si el porcentaje supera el 100%.
-- ------------------------------------------------------------
DROP TRIGGER IF EXISTS TR_PARTICIPA_LIMITE //
CREATE TRIGGER TR_PARTICIPA_LIMITE
BEFORE INSERT ON participa
FOR EACH ROW
BEGIN
    IF NEW.Porcentaje_participacion > 100 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: La participacion en un proyecto no puede superar el 100%';
    END IF;
END //

-- ------------------------------------------------------------
-- TRIGGER 6
-- Título: Garantizar precio de venta positivo
-- Descripción: Valida que el precio mensual sea siempre positivo.
-- ------------------------------------------------------------
DROP TRIGGER IF EXISTS TR_SERVICIO_PRECIO_POSITIVO //
CREATE TRIGGER TR_SERVICIO_PRECIO_POSITIVO
BEFORE INSERT ON servicio
FOR EACH ROW
BEGIN
    IF NEW.Precio_mes <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El precio mensual del servicio debe ser un valor positivo';
    END IF;
END //

-- ------------------------------------------------------------
-- TRIGGER 7
-- Título: Esfuerzo mínimo de planificación
-- Descripción: Impide valores nulos o negativos en esfuerzo.
-- ------------------------------------------------------------
DROP TRIGGER IF EXISTS TR_PROYECTO_ESFUERZO_MINIMO //
CREATE TRIGGER TR_PROYECTO_ESFUERZO_MINIMO
BEFORE INSERT ON proyecto
FOR EACH ROW
BEGIN
    IF NEW.Esfuerzo <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El esfuerzo estimado del proyecto debe ser mayor a cero';
    END IF;
END //

-- ------------------------------------------------------------
-- TRIGGER 8
-- Título: Consistencia de perfiles de plantilla
-- Descripción: Exige especialidad técnica para personal de plantilla.
-- ------------------------------------------------------------
DROP TRIGGER IF EXISTS TR_PERSONAL_PLANTILLA_ESPECIALIDAD //
CREATE TRIGGER TR_PERSONAL_PLANTILLA_ESPECIALIDAD
BEFORE INSERT ON personal
FOR EACH ROW
BEGIN
    IF NEW.Actividad = 'Plantilla' AND (NEW.Especialidad IS NULL OR NEW.Especialidad = '') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El personal de plantilla debe tener una especialidad asignada';
    END IF;
END //

-- ------------------------------------------------------------
-- TRIGGER 9
-- Título: Responsabilidad en proyectos estratégicos
-- Descripción: Garantiza un directivo gestor asignado.
-- ------------------------------------------------------------
DROP TRIGGER IF EXISTS TR_ESTRATEGICO_CON_DIRECTIVO //
CREATE TRIGGER TR_ESTRATEGICO_CON_DIRECTIVO
BEFORE INSERT ON pro_estrategico
FOR EACH ROW
BEGIN
    IF NEW.cod_Directivo IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Todo proyecto estrategico requiere un directivo responsable';
    END IF;
END //

-- ------------------------------------------------------------
-- TRIGGER 10
-- Título: Validación de longitud de NIF empresarial
-- Descripción: Controla que el NIF tenga al menos 9 caracteres.
-- ------------------------------------------------------------
DROP TRIGGER IF EXISTS TR_EMPRESA_NIF_FORMATO //
CREATE TRIGGER TR_EMPRESA_NIF_FORMATO
BEFORE INSERT ON empresa
FOR EACH ROW
BEGIN
    IF LENGTH(NEW.NIF) < 9 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El NIF de la empresa debe tener al menos 9 caracteres';
    END IF;
END //

DELIMITER ;