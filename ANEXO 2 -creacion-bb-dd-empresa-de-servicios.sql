-- Creacion de la Base de datos --
/* PROYECTO EMPRESA DE SERVICIOS */

CREATE DATABASE IF NOT EXISTS empresa_servicios;
USE empresa_servicios;

-- Las tablas se crean respetando las dependencias de FK --
/* Orden de creación respetando dependencias de FK:
 * 1. EMPRESA          (sin dependencias)
 * 2. PERSONAL          (sin dependencias)
 * 3. PROYECTO          (sin dependencias)
 * 4. DIRECTIVO        (depende de PERSONAL)
 * 5. PARTICIPA        (depende de PERSONAL y PROYECTO)
 * 6. PRO_DESARROLLO   (depende de PROYECTO)
 * 7. PRO_ESTRATEGICO  (depende de PROYECTO y DIRECTIVO)
 * 8. SERVICIO         (depende de EMPRESA, PERSONAL y PROYECTO) */

CREATE TABLE empresa (
    NIF      VARCHAR(9)  NOT NULL,
    Nombre   VARCHAR(50) NOT NULL,
    Telefono VARCHAR(20),
    PRIMARY KEY (NIF)
);

-- Creación de la tabla PERSONAL
CREATE TABLE personal (
    cod_Asignacion   INT(3)        NOT NULL,
    Nombre           VARCHAR(50)   NOT NULL,
    Apellido         VARCHAR(50)   NOT NULL,
    Direccion        VARCHAR(150),
    Actividad        VARCHAR(50),
    Telefono         VARCHAR(20),
    Especialidad     VARCHAR(50),
    PRIMARY KEY (cod_Asignacion)
);

-- Creación de la tabla PROYECTO 
CREATE TABLE proyecto (
    Cod_Proyecto INT(3)       NOT NULL,
    Nombre       VARCHAR(50)  NOT NULL,
    Esfuerzo     DECIMAL(5,2),
    PRIMARY KEY (Cod_Proyecto)
);

-- Creación de la tabla DIRECTIVO
CREATE TABLE directivo (
    cod_Asignacion  INT NOT NULL, 
    cod_Personal    INT NOT NULL UNIQUE, -- Un empleado solo un jefe
    PRIMARY KEY (cod_Personal), 
    
    -- RESTRICT en el Jefe: No deja borrar al jefe si tiene subordinados
    FOREIGN KEY (cod_Asignacion) REFERENCES personal(cod_Asignacion)
        ON DELETE RESTRICT
        ON UPDATE CASCADE, 

    -- CASCADE en el Subordinado: Si el empleado se va, se borra su registro aquí
    FOREIGN KEY (cod_Personal) REFERENCES personal(cod_Asignacion)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);


-- Creación de la tabla PRO_DESARROLLO
CREATE TABLE pro_desarrollo (
    Cod_Proyecto INT(3)          NOT NULL, -- -> PK (FK -> PROYECTO)
    Presupuesto  DECIMAL(12,2),
    PRIMARY KEY (Cod_Proyecto),
    -- -> CASCADE: Mantiene la sincronía si el Cod del proyecto se modifica en la tabla maestra.
    FOREIGN KEY (Cod_Proyecto) REFERENCES proyecto(Cod_Proyecto) 
        ON UPDATE CASCADE
);

-- Creación de la tabla PRO_DESARROLLO
CREATE TABLE pro_estrategico (
    Cod_Proyecto    INT(3)      NOT NULL, -- -> PK (FK -> PROYECTO)
    Plazo_Ejecucion VARCHAR(50),
    cod_Directivo   INT(3), 
    PRIMARY KEY (Cod_Proyecto),
    FOREIGN KEY (Cod_Proyecto)  REFERENCES proyecto(Cod_Proyecto) 
        ON UPDATE CASCADE,
    -- -> RESTRICT: Un proyecto estratégico no puede quedar sin responsable; debe reasignarse antes de borrar al directivo.
    FOREIGN KEY (cod_Directivo) REFERENCES directivo(cod_Asignacion) 
        ON DELETE RESTRICT 
        ON UPDATE CASCADE
);

-- Creación de la tabla PARTICIPA
CREATE TABLE participa (
    cod_Asignacion_personal INT(3)          NOT NULL, -- -> PK (FK-> PERSONAL)
    Cod_Proyecto            INT(3)          NOT NULL, -- -> PK (FK-> PROYECTO)
    Porcentaje_participacion DECIMAL(5,2),
    PRIMARY KEY (cod_Asignacion_personal, Cod_Proyecto),
   
    FOREIGN KEY (cod_Asignacion_personal) REFERENCES personal(cod_Asignacion) 
        ON UPDATE CASCADE,
    FOREIGN KEY (Cod_Proyecto)            REFERENCES proyecto(Cod_Proyecto) 
        ON UPDATE CASCADE
);

-- Creación de la tabla SERVICIO
CREATE TABLE servicio (
    Codigo_servicio INT(3)                    NOT NULL,
    NIF_empresa      VARCHAR(9)                NOT NULL,
    Precio_mes       DECIMAL(10,2),
    Tipo_servicio    ENUM('Personal','Proyectos') NOT NULL, 
    cod_Asignacion   INT(3) DEFAULT NULL,
    Cod_Proyecto     INT(3) DEFAULT NULL,
    PRIMARY KEY (Codigo_servicio),
    
    FOREIGN KEY (NIF_empresa)    REFERENCES empresa(NIF) 
        ON UPDATE CASCADE,
    
    -- -> SET NULL: Si el empleado se elimina, el historial del servicio se mantiene pero la referencia queda vacía.
    FOREIGN KEY (cod_Asignacion) REFERENCES personal(cod_Asignacion) 
        ON DELETE SET NULL 
        ON UPDATE CASCADE,
    
    -- -> SET NULL: Si el proyecto finaliza/se borra, conservamos el registro contable del servicio prestado.
    FOREIGN KEY (Cod_Proyecto)   REFERENCES proyecto(Cod_Proyecto) 
        ON DELETE SET NULL 
        ON UPDATE CASCADE

);