-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         12.0.2-MariaDB - mariadb.org binary distribution
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.11.0.7065
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para empresa_servicios
CREATE DATABASE IF NOT EXISTS `empresa_servicios` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;
USE `empresa_servicios`;

-- Volcando estructura para tabla empresa_servicios.directivo
CREATE TABLE IF NOT EXISTS `directivo` (
  `cod_Asignacion` int(11) NOT NULL,
  `cod_Personal` int(11) NOT NULL,
  PRIMARY KEY (`cod_Personal`),
  UNIQUE KEY `cod_Personal` (`cod_Personal`),
  KEY `cod_Asignacion` (`cod_Asignacion`),
  CONSTRAINT `directivo_ibfk_1` FOREIGN KEY (`cod_Asignacion`) REFERENCES `personal` (`cod_Asignacion`) ON UPDATE CASCADE,
  CONSTRAINT `directivo_ibfk_2` FOREIGN KEY (`cod_Personal`) REFERENCES `personal` (`cod_Asignacion`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla empresa_servicios.directivo: ~100 rows (aproximadamente)
INSERT INTO `directivo` (`cod_Asignacion`, `cod_Personal`) VALUES
	(101, 101),
	(101, 102),
	(101, 103),
	(101, 104),
	(102, 105),
	(102, 106),
	(103, 107),
	(103, 108),
	(104, 109),
	(104, 110),
	(105, 111),
	(106, 112),
	(107, 113),
	(108, 114),
	(109, 115),
	(110, 116),
	(105, 117),
	(103, 118),
	(104, 119),
	(102, 120),
	(111, 201),
	(111, 202),
	(111, 203),
	(111, 204),
	(111, 205),
	(111, 206),
	(111, 207),
	(111, 208),
	(112, 209),
	(112, 210),
	(112, 211),
	(112, 212),
	(112, 213),
	(112, 214),
	(112, 215),
	(112, 216),
	(113, 217),
	(113, 218),
	(113, 219),
	(113, 220),
	(113, 221),
	(113, 222),
	(113, 223),
	(113, 224),
	(114, 225),
	(114, 226),
	(114, 227),
	(114, 228),
	(114, 229),
	(114, 230),
	(114, 231),
	(114, 232),
	(115, 233),
	(115, 234),
	(115, 235),
	(115, 236),
	(115, 237),
	(115, 238),
	(115, 239),
	(115, 240),
	(116, 241),
	(116, 242),
	(116, 243),
	(116, 244),
	(116, 245),
	(116, 246),
	(116, 247),
	(116, 248),
	(117, 249),
	(117, 250),
	(117, 251),
	(117, 252),
	(117, 253),
	(117, 254),
	(117, 255),
	(117, 256),
	(118, 257),
	(118, 258),
	(118, 259),
	(118, 260),
	(118, 261),
	(118, 262),
	(118, 263),
	(118, 264),
	(119, 265),
	(119, 266),
	(119, 267),
	(119, 268),
	(119, 269),
	(119, 270),
	(119, 271),
	(119, 272),
	(120, 273),
	(120, 274),
	(120, 275),
	(120, 276),
	(120, 277),
	(120, 278),
	(120, 279),
	(120, 280);

-- Volcando estructura para tabla empresa_servicios.empresa
CREATE TABLE IF NOT EXISTS `empresa` (
  `NIF` varchar(9) NOT NULL,
  `Nombre` varchar(50) NOT NULL,
  `Telefono` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`NIF`),
  KEY `idx_empresa_nombre` (`Nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla empresa_servicios.empresa: ~21 rows (aproximadamente)
INSERT INTO `empresa` (`NIF`, `Nombre`, `Telefono`) VALUES
	('A28001111', 'Construcciones Martínez S.A.', '915001111'),
	('A28004444', 'Distribuidora Rodríguez S.A.', '918004444'),
	('A28007777', 'Talleres Gómez e Hijos S.A.', '913007777'),
	('A28010010', 'Electricidad Álvarez S.A.', '914010010'),
	('A28013013', 'Seguros Moreno S.A.', '917013013'),
	('A28016016', 'Ingeniería Civil Santos S.C.', '910016016'),
	('A28019019', 'Desarrollo Web Soto S.L.', '911019019'),
	('B28002222', 'Transportes García S.L.', '916002222'),
	('B28005555', 'Servicios Industriales Fernández', '919005555'),
	('B28008888', 'Inmobiliaria Díaz S.L.', '912008888'),
	('B28011011', 'Fontanería Romero S.L.', '915011011'),
	('B28014014', 'Clínica Jiménez S.L.', '918014014'),
	('B28017017', 'Energías Renovables Salas S.A.', '913017017'),
	('B28020020', 'Consultoría Financiera Daza S.A.', '914020020'),
	('C28003333', 'Asesoría López Hermanos S.C.', '917003333'),
	('C28006666', 'Consultoría Sánchez & Partners', '910006666'),
	('C28009999', 'Suministros Muñoz S.C.', '911009999'),
	('C28012012', 'Carpintería Torres S.C.', '916012012'),
	('C28015015', 'Catering Hernández S.A.', '919015015'),
	('C28018018', 'Logística Bravo S.L.', '912018018'),
	('Z99999999', 'Empresa Test S.L.', '900000001');

-- Volcando estructura para tabla empresa_servicios.participa
CREATE TABLE IF NOT EXISTS `participa` (
  `cod_Asignacion_personal` int(3) NOT NULL,
  `Cod_Proyecto` int(3) NOT NULL,
  `Porcentaje_participacion` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`cod_Asignacion_personal`,`Cod_Proyecto`),
  KEY `Cod_Proyecto` (`Cod_Proyecto`),
  CONSTRAINT `participa_ibfk_1` FOREIGN KEY (`cod_Asignacion_personal`) REFERENCES `personal` (`cod_Asignacion`) ON UPDATE CASCADE,
  CONSTRAINT `participa_ibfk_2` FOREIGN KEY (`Cod_Proyecto`) REFERENCES `proyecto` (`Cod_Proyecto`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla empresa_servicios.participa: ~100 rows (aproximadamente)
INSERT INTO `participa` (`cod_Asignacion_personal`, `Cod_Proyecto`, `Porcentaje_participacion`) VALUES
	(101, 1, 1.00),
	(102, 2, 1.00),
	(103, 4, 1.00),
	(104, 5, 1.00),
	(105, 13, 1.00),
	(106, 14, 1.00),
	(107, 18, 1.00),
	(108, 20, 1.00),
	(109, 21, 1.00),
	(110, 23, 1.00),
	(111, 24, 1.00),
	(112, 25, 1.00),
	(201, 1, 50.00),
	(201, 53, 10.00),
	(202, 1, 50.00),
	(202, 63, 10.00),
	(203, 2, 100.00),
	(203, 66, 10.00),
	(204, 4, 100.00),
	(204, 70, 10.00),
	(205, 5, 25.00),
	(205, 84, 10.00),
	(206, 5, 25.00),
	(206, 87, 10.00),
	(207, 5, 50.00),
	(207, 94, 10.00),
	(208, 1, 50.00),
	(208, 100, 10.00),
	(209, 2, 50.00),
	(210, 2, 50.00),
	(211, 4, 50.00),
	(212, 4, 50.00),
	(213, 5, 20.00),
	(214, 5, 20.00),
	(215, 5, 20.00),
	(216, 5, 20.00),
	(217, 1, 10.00),
	(218, 2, 10.00),
	(219, 4, 10.00),
	(220, 5, 10.00),
	(221, 13, 33.33),
	(222, 13, 33.33),
	(223, 13, 33.34),
	(224, 14, 50.00),
	(225, 14, 50.00),
	(226, 18, 100.00),
	(227, 20, 100.00),
	(228, 21, 50.00),
	(229, 21, 50.00),
	(230, 23, 100.00),
	(231, 24, 50.00),
	(232, 24, 50.00),
	(233, 25, 100.00),
	(234, 29, 100.00),
	(235, 34, 50.00),
	(236, 34, 50.00),
	(237, 39, 25.00),
	(238, 39, 25.00),
	(239, 39, 25.00),
	(240, 39, 25.00),
	(241, 42, 50.00),
	(242, 42, 50.00),
	(243, 44, 33.00),
	(244, 44, 33.00),
	(245, 44, 34.00),
	(246, 46, 50.00),
	(247, 46, 50.00),
	(248, 48, 100.00),
	(249, 50, 100.00),
	(250, 55, 25.00),
	(251, 55, 25.00),
	(252, 55, 25.00),
	(253, 55, 25.00),
	(254, 57, 100.00),
	(255, 76, 50.00),
	(256, 76, 50.00),
	(257, 79, 50.00),
	(258, 79, 50.00),
	(259, 81, 100.00),
	(260, 82, 100.00),
	(261, 85, 100.00),
	(262, 86, 50.00),
	(263, 86, 50.00),
	(264, 90, 100.00),
	(265, 91, 100.00),
	(266, 96, 100.00),
	(267, 3, 50.00),
	(268, 3, 50.00),
	(269, 8, 50.00),
	(270, 8, 50.00),
	(271, 11, 100.00),
	(272, 16, 100.00),
	(273, 19, 50.00),
	(274, 19, 50.00),
	(275, 27, 50.00),
	(276, 27, 50.00),
	(277, 33, 100.00),
	(278, 36, 100.00),
	(279, 47, 50.00),
	(280, 47, 50.00);

-- Volcando estructura para tabla empresa_servicios.personal
CREATE TABLE IF NOT EXISTS `personal` (
  `cod_Asignacion` int(3) NOT NULL,
  `Nombre` varchar(50) NOT NULL,
  `Apellido` varchar(50) NOT NULL,
  `Direccion` varchar(150) DEFAULT NULL,
  `Actividad` varchar(50) DEFAULT NULL,
  `Telefono` varchar(20) DEFAULT NULL,
  `Especialidad` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`cod_Asignacion`),
  KEY `idx_personal_apellido` (`Apellido`),
  KEY `idx_personal_actividad` (`Actividad`),
  KEY `idx_personal_especialidad` (`Especialidad`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla empresa_servicios.personal: ~101 rows (aproximadamente)
INSERT INTO `personal` (`cod_Asignacion`, `Nombre`, `Apellido`, `Direccion`, `Actividad`, `Telefono`, `Especialidad`) VALUES
	(101, 'Santiago', 'Bernabéu', 'Paseo Castellana 1', 'Directivo', '600000001', NULL),
	(102, 'Ana', 'Botín', 'Calle Velázquez 10', 'Directivo', '600000002', NULL),
	(103, 'Amancio', 'Ortega', 'Av. Arteixo s/n', 'Directivo', '600000003', NULL),
	(104, 'Ferran', 'Adriá', 'Cala Montjoi', 'Directivo', '600000004', NULL),
	(105, 'Carla', 'Puyol', 'Calle Balmes 45', 'Directivo', '600000005', NULL),
	(106, 'Luis', 'Enrique', 'Calle Gijón 4', 'Directivo', '600000006', NULL),
	(107, 'Marta', 'Sánchez', 'Gran Vía 2', 'Directivo', '600000007', NULL),
	(108, 'Pau', 'Gasol', 'Calle Marina 12', 'Directivo', '600000008', NULL),
	(109, 'Rosalía', 'Vila', 'Calle Sant Esteve', 'Directivo', '600000009', NULL),
	(110, 'Rafael', 'Nadal', 'Manacor 5', 'Directivo', '600000010', NULL),
	(111, 'Iker', 'Casillas', 'Móstoles 1', 'Directivo', '600000011', NULL),
	(112, 'Saúl', 'Ñíguez', 'Elche 3', 'Directivo', '600000012', NULL),
	(113, 'Penélope', 'Cruz', 'Alcobendas 8', 'Directivo', '600000013', NULL),
	(114, 'Javier', 'Bardem', 'Calle Real 9', 'Directivo', '600000014', NULL),
	(115, 'Andrés', 'Iniesta', 'Fuentealbilla 6', 'Directivo', '600000015', NULL),
	(116, 'Marc', 'Márquez', 'Cervera 93', 'Directivo', '600000016', NULL),
	(117, 'Lola', 'Índigo', 'Calle Granada 2', 'Directivo', '600000017', NULL),
	(118, 'Antón', 'Alvarez', 'Usera 4', 'Directivo', '600000018', NULL),
	(119, 'Ibai', 'Llanos', 'Bilbao 10', 'Directivo', '600000019', NULL),
	(120, 'Aitana', 'Ocaña', 'San Clemente 3', 'Directivo', '600000020', NULL),
	(201, 'Jose', 'García', 'Calle A 1', 'Plantilla', '611000001', 'Microinformática'),
	(202, 'Maria', 'López', 'Calle B 2', 'Plantilla', '611000002', 'Soporte'),
	(203, 'Juan', 'Ruiz', 'Calle C 3', 'Plantilla', '611000003', 'Redes'),
	(204, 'Ana', 'Sanz', 'Calle D 4', 'Plantilla', '611000004', 'Sistemas'),
	(205, 'Pedro', 'Gómez', 'Calle E 5', 'Plantilla', '611000005', 'Helpdesk'),
	(206, 'Laura', 'Molina', 'Calle F 6', 'Plantilla', '611000006', 'Linux'),
	(207, 'Luis', 'Pérez', 'Calle G 7', 'Plantilla', '611000007', 'Seguridad'),
	(208, 'Eva', 'Fernández', 'Calle H 8', 'Plantilla', '611000008', 'Hardware'),
	(209, 'Carlos', 'Jiménez', 'Calle I 9', 'Plantilla', '611000009', 'Nóminas'),
	(210, 'Sofía', 'Moreno', 'Calle J 10', 'Plantilla', '611000010', 'Contratos'),
	(211, 'Hugo', 'Álvarez', 'Calle K 11', 'Plantilla', '611000011', 'Bajas'),
	(212, 'Sara', 'Hernández', 'Calle L 12', 'Plantilla', '611000012', 'Relaciones'),
	(213, 'Diego', 'Torres', 'Calle M 13', 'Plantilla', '611000013', 'Talento'),
	(214, 'Elena', 'Gil', 'Calle N 14', 'Plantilla', '611000014', 'Formación'),
	(215, 'Pablo', 'Vázquez', 'Calle O 15', 'Plantilla', '611000015', 'Entrevistas'),
	(216, 'Marta', 'Blanco', 'Calle P 16', 'Plantilla', '611000016', 'RRHH General'),
	(217, 'Adrián', 'Navarro', 'Calle Q 17', 'Plantilla', '611000017', 'Mecánico 1'),
	(218, 'Alba', 'Domínguez', 'Calle R 18', 'Plantilla', '611000018', 'Mecánico 2'),
	(219, 'Iván', 'Ramos', 'Calle S 19', 'Plantilla', '611000019', 'Electromecánico'),
	(220, 'Clara', 'Vidal', 'Calle T 20', 'Plantilla', '611000020', 'Chapa'),
	(221, 'Mario', 'Sanz', 'Calle U 21', 'Plantilla', '611000021', 'Pintura'),
	(222, 'Julia', 'Ortega', 'Calle V 22', 'Plantilla', '611000022', 'Neumáticos'),
	(223, 'Rubén', 'Rubio', 'Calle W 23', 'Plantilla', '611000023', 'Frenos'),
	(224, 'Silvia', 'Molina', 'Calle X 24', 'Plantilla', '611000024', 'Revisión'),
	(225, 'David', 'Delgado', 'Calle Y 25', 'Plantilla', '611000025', 'Carga'),
	(226, 'Laura', 'Ortiz', 'Calle Z 26', 'Plantilla', '611000026', 'Descarga'),
	(227, 'Óscar', 'Marín', 'Calle AA 27', 'Plantilla', '611000027', 'Etiquetado'),
	(228, 'Eva', 'Medina', 'Calle BB 28', 'Plantilla', '611000028', 'Packing'),
	(229, 'Álvaro', 'Castro', 'Calle CC 29', 'Plantilla', '611000029', 'Picking'),
	(230, 'Noelia', 'Cano', 'Calle DD 30', 'Plantilla', '611000030', 'Radiofrecuencia'),
	(231, 'Héctor', 'Vega', 'Calle EE 31', 'Plantilla', '611000031', 'Carretillero'),
	(232, 'Mónica', 'Díaz', 'Calle FF 32', 'Plantilla', '611000032', 'Control Entradas'),
	(233, 'Borja', 'Hidalgo', 'Calle GG 33', 'Plantilla', '611000033', 'Corte'),
	(234, 'Natalia', 'Pascual', 'Calle HH 34', 'Plantilla', '611000034', 'Lijado'),
	(235, 'Isaac', 'Herrero', 'Calle II 35', 'Plantilla', '611000035', 'Barnizado'),
	(236, 'Sandra', 'Lorenzo', 'Calle JJ 36', 'Plantilla', '611000036', 'Ensamblaje'),
	(237, 'Felipe', 'Peña', 'Calle KK 37', 'Plantilla', '611000037', 'Montaje'),
	(238, 'Inés', 'Guerra', 'Calle LL 38', 'Plantilla', '611000038', 'Diseño Madera'),
	(239, 'Dani', 'Prieto', 'Calle MM 39', 'Plantilla', '611000039', 'Torneado'),
	(240, 'Lara', 'Méndez', 'Calle NN 40', 'Plantilla', '611000040', 'Restauración'),
	(241, 'Mateo', 'Cruz', 'Calle OO 41', 'Plantilla', '611000041', 'Peón Albañil'),
	(242, 'Rocío', 'Calvo', 'Calle PP 42', 'Plantilla', '611000042', 'Encofrado'),
	(243, 'Samuel', 'Gallego', 'Calle QQ 43', 'Plantilla', '611000043', 'Alicatado'),
	(244, 'Aitana', 'Ibarra', 'Calle RR 44', 'Plantilla', '611000044', 'Yeso'),
	(245, 'Jordi', 'Soler', 'Calle SS 45', 'Plantilla', '611000045', 'Fontanería Obra'),
	(246, 'Sheila', 'Roca', 'Calle TT 46', 'Plantilla', '611000046', 'Electricidad Obra'),
	(247, 'Bruno', 'Puig', 'Calle UU 47', 'Plantilla', '611000047', 'Maquinaria Obra'),
	(248, 'Belén', 'Font', 'Calle VV 48', 'Plantilla', '611000048', 'Seguridad Obra'),
	(249, 'Guille', 'Serra', 'Calle WW 49', 'Plantilla', '611000049', 'Paneles'),
	(250, 'Esther', 'Vila', 'Calle XX 50', 'Plantilla', '611000050', 'Inversores'),
	(251, 'Xavier', 'Duran', 'Calle YY 51', 'Plantilla', '611000051', 'Baterías'),
	(252, 'Miriam', 'Martí', 'Calle ZZ 52', 'Plantilla', '611000052', 'Cableado DC'),
	(253, 'Pau', 'Vives', 'Calle AB 53', 'Plantilla', '611000053', 'Monitorización'),
	(254, 'Laia', 'Riera', 'Calle AC 54', 'Plantilla', '611000054', 'Estructura'),
	(255, 'Oriol', 'Mas', 'Calle AD 55', 'Plantilla', '611000055', 'Mantenimiento'),
	(256, 'Carla', 'Sola', 'Calle AE 56', 'Plantilla', '611000056', 'Auditoría Solar'),
	(257, 'Marc', 'Canals', 'Calle AF 57', 'Plantilla', '611000057', 'Frío'),
	(258, 'Anna', 'Bosch', 'Calle AG 58', 'Plantilla', '611000058', 'Peligrosos'),
	(259, 'Pol', 'Grau', 'Calle AH 59', 'Plantilla', '611000059', 'Valiosos'),
	(260, 'Neus', 'Coll', 'Calle AI 60', 'Plantilla', '611000060', 'Gran Tamaño'),
	(261, 'Joan', 'Sala', 'Calle AJ 61', 'Plantilla', '611000061', 'Expediciones'),
	(262, 'Berta', 'Prats', 'Calle AK 62', 'Plantilla', '611000062', 'Devoluciones'),
	(263, 'Enric', 'Roig', 'Calle AL 63', 'Plantilla', '611000063', 'Inventariado'),
	(264, 'Laura', 'Pages', 'Calle AM 64', 'Plantilla', '611000064', 'Limpieza Almacén'),
	(265, 'Quim', 'Ribas', 'Calle AN 65', 'Plantilla', '611000065', 'HTML/CSS'),
	(266, 'Mireia', 'Costa', 'Calle AO 66', 'Plantilla', '611000066', 'React'),
	(267, 'Santi', 'Gallardo', 'Calle AP 67', 'Plantilla', '611000067', 'Vue'),
	(268, 'Elisabet', 'Beltran', 'Calle AQ 68', 'Plantilla', '611000068', 'Angular'),
	(269, 'Gerard', 'Andreu', 'Calle AR 69', 'Plantilla', '611000069', 'Testing Web'),
	(270, 'Gemma', 'Moya', 'Calle AS 70', 'Plantilla', '611000070', 'UX Web'),
	(271, 'Pep', 'Giménez', 'Calle AT 71', 'Plantilla', '611000071', 'Accesibilidad'),
	(272, 'Sílvia', 'Parra', 'Calle AU 72', 'Plantilla', '611000072', 'SEO Técnico'),
	(273, 'Manel', 'Benito', 'Calle AV 73', 'Plantilla', '611000073', 'Forex'),
	(274, 'Dolors', 'Valle', 'Calle AW 74', 'Plantilla', '611000074', 'Cripto'),
	(275, 'Toni', 'Sanz', 'Calle AX 75', 'Plantilla', '611000075', 'Acciones'),
	(276, 'Montserrat', 'Flores', 'Calle AY 76', 'Plantilla', '611000076', 'Bonos'),
	(277, 'Jaume', 'Blanch', 'Calle AZ 77', 'Plantilla', '611000077', 'Derivados'),
	(278, 'Lluís', 'Piquer', 'Calle BA 78', 'Plantilla', '611000078', 'Riesgos'),
	(279, 'Conxi', 'Llopis', 'Calle BB 79', 'Plantilla', '611000079', 'Mercado USA'),
	(280, 'Ramon', 'Borràs', 'Calle BC 80', 'Plantilla', '611000080', 'Mercado EU'),
	(9001, 'Nuevo', 'Empleado', 'Calle Test 1', 'Plantilla', '699000001', 'Testing');

-- Volcando estructura para tabla empresa_servicios.proyecto
CREATE TABLE IF NOT EXISTS `proyecto` (
  `Cod_Proyecto` int(3) NOT NULL,
  `Nombre` varchar(50) NOT NULL,
  `Esfuerzo` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`Cod_Proyecto`),
  KEY `idx_proyecto_nombre` (`Nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla empresa_servicios.proyecto: ~101 rows (aproximadamente)
INSERT INTO `proyecto` (`Cod_Proyecto`, `Nombre`, `Esfuerzo`) VALUES
	(1, 'Migración Cloud Alpha', 12.00),
	(2, 'App Retail v2', 24.00),
	(3, 'Auditoría Cyb', 6.00),
	(4, 'ERP Suministros', 18.00),
	(5, 'IA Logística', 30.00),
	(6, 'Web Corporativa', 4.00),
	(7, 'Firma Digital', 3.00),
	(8, 'BI Finanzas', 12.00),
	(9, 'App Android IQ', 20.00),
	(10, 'CRM Custom', 15.00),
	(11, 'Red Alpha', 10.00),
	(12, 'Seguridad v3', 8.00),
	(13, 'Blockchain Real', 25.00),
	(14, ' IoT Sensores', 12.00),
	(15, 'Cloud Backup', 5.00),
	(16, 'Portal Salud', 14.00),
	(17, 'Ticket System', 7.00),
	(18, 'Data Lake', 22.00),
	(19, 'API Gateway', 9.00),
	(20, 'Microservices', 16.00),
	(21, 'Calderas H1', 40.00),
	(22, 'Mantenimiento L3', 10.00),
	(23, 'Silos Agro', 20.00),
	(24, 'Reciclaje P1', 35.00),
	(25, 'Auto Embotellado', 50.00),
	(26, 'Estudio Gen Z', 5.00),
	(27, 'Expansión PT', 12.00),
	(28, 'Formación Lider', 2.00),
	(29, 'Trazabilidad B', 28.00),
	(30, 'Cultura 2.0', 4.00),
	(31, 'Lubricación Bus', 3.00),
	(32, 'Pintado Mun', 6.00),
	(33, 'Diag Hibridos', 10.00),
	(34, 'Motor V12 R', 15.00),
	(35, 'Seg Vial T', 2.00),
	(36, 'Tasación Bank', 8.00),
	(37, 'Alquiler Tur', 5.00),
	(38, 'Hipotecas J', 7.00),
	(39, 'Residencial R', 60.00),
	(40, 'Shopping Tour', 2.00),
	(41, 'Oficinas MLG', 3.00),
	(42, 'Maq Mineria', 45.00),
	(43, 'EPIs 2026', 2.00),
	(44, 'Túnel AVE', 70.00),
	(45, 'Servidores BCN', 10.00),
	(46, 'Subestación S', 55.00),
	(47, 'Control Aud', 8.00),
	(48, 'Smart Light', 15.00),
	(49, 'Cert Edif 0', 4.00),
	(50, 'Hotel Lujo', 25.00),
	(51, 'Saneamiento CH', 12.00),
	(52, 'Incendios C', 9.00),
	(53, 'Aerotermia S', 14.00),
	(54, 'Urg Agua BCN', 3.00),
	(55, 'Desaladora', 80.00),
	(56, 'Muebles Sede', 5.00),
	(57, 'Retablo XV', 18.00),
	(58, 'Suelo Polid', 7.00),
	(59, 'Pérgolas PM', 6.00),
	(60, 'Ventanas AT', 4.00),
	(61, 'RC Constr', 2.00),
	(62, 'Pensiones C', 5.00),
	(63, 'Flota Merc', 12.00),
	(64, 'Ciberataque', 10.00),
	(65, 'Mapa Riesgos', 7.00),
	(66, 'Pandemias Lab', 20.00),
	(67, 'Home Office', 3.00),
	(68, 'Chequeo Exec', 2.00),
	(69, 'Clima Post', 6.00),
	(70, 'Wellness W', 1.00),
	(71, 'Comedor Int', 10.00),
	(72, 'Gala Premios', 4.00),
	(73, 'Cumbre VIP', 8.00),
	(74, 'Vending Sal', 3.00),
	(75, 'Menu Bio', 2.00),
	(76, 'Viaducto N2', 100.00),
	(77, 'Levant 3D', 15.00),
	(78, 'Asfalto D', 12.00),
	(79, 'Canal Rio', 25.00),
	(80, 'Ruina Tech', 2.00),
	(81, 'Solar EX', 60.00),
	(82, 'Eolica R', 45.00),
	(83, 'Carbono 0', 10.00),
	(84, 'Biomasa Mun', 12.00),
	(85, 'Smart Grid', 30.00),
	(86, 'Robotica MAD', 90.00),
	(87, 'Voice Pick', 15.00),
	(88, 'Frio Trans', 25.00),
	(89, 'Etiqueta AS', 5.00),
	(90, 'Rutas IA', 40.00),
	(91, 'Banca Next', 50.00),
	(92, 'Refactor API', 15.00),
	(93, 'Portal Emp', 10.00),
	(94, 'Crypto Pay', 20.00),
	(95, 'WP Global', 8.00),
	(96, 'OPA Telco', 35.00),
	(97, 'Valuation U', 12.00),
	(98, 'Fiscal Lux', 10.00),
	(99, 'Family Off', 15.00),
	(100, 'Fondo ESG', 25.00),
	(999, 'Proyecto Prueba', 5.50);

-- Volcando estructura para tabla empresa_servicios.pro_desarrollo
CREATE TABLE IF NOT EXISTS `pro_desarrollo` (
  `Cod_Proyecto` int(3) NOT NULL,
  `Presupuesto` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`Cod_Proyecto`),
  KEY `idx_pro_desarrollo_presupuesto` (`Presupuesto`),
  CONSTRAINT `pro_desarrollo_ibfk_1` FOREIGN KEY (`Cod_Proyecto`) REFERENCES `proyecto` (`Cod_Proyecto`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla empresa_servicios.pro_desarrollo: ~51 rows (aproximadamente)
INSERT INTO `pro_desarrollo` (`Cod_Proyecto`, `Presupuesto`) VALUES
	(1, 50000.00),
	(2, 80000.00),
	(3, 15000.00),
	(4, 45000.00),
	(5, 120000.00),
	(8, 22000.00),
	(9, 35000.00),
	(10, 25000.00),
	(11, 18000.00),
	(13, 90000.00),
	(14, 40000.00),
	(16, 32000.00),
	(18, 110000.00),
	(19, 14000.00),
	(20, 60000.00),
	(21, 200000.00),
	(23, 75000.00),
	(24, 95000.00),
	(25, 130000.00),
	(27, 28000.00),
	(29, 85000.00),
	(33, 20000.00),
	(34, 45000.00),
	(36, 12000.00),
	(39, 450000.00),
	(42, 250000.00),
	(44, 500000.00),
	(46, 600000.00),
	(47, 15000.00),
	(48, 180000.00),
	(50, 120000.00),
	(53, 30000.00),
	(55, 750000.00),
	(57, 95000.00),
	(63, 40000.00),
	(66, 75000.00),
	(70, 5000.00),
	(76, 900000.00),
	(79, 120000.00),
	(81, 400000.00),
	(82, 350000.00),
	(84, 25000.00),
	(85, 150000.00),
	(86, 600000.00),
	(87, 30000.00),
	(90, 120000.00),
	(91, 250000.00),
	(94, 55000.00),
	(96, 400000.00),
	(100, 80000.00),
	(999, 30000.00);

-- Volcando estructura para tabla empresa_servicios.pro_estrategico
CREATE TABLE IF NOT EXISTS `pro_estrategico` (
  `Cod_Proyecto` int(3) NOT NULL,
  `Plazo_Ejecucion` varchar(50) DEFAULT NULL,
  `cod_Directivo` int(3) DEFAULT NULL,
  PRIMARY KEY (`Cod_Proyecto`),
  KEY `idx_pro_estrategico_directivo` (`cod_Directivo`),
  CONSTRAINT `pro_estrategico_ibfk_1` FOREIGN KEY (`Cod_Proyecto`) REFERENCES `proyecto` (`Cod_Proyecto`) ON UPDATE CASCADE,
  CONSTRAINT `pro_estrategico_ibfk_2` FOREIGN KEY (`cod_Directivo`) REFERENCES `directivo` (`cod_Asignacion`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla empresa_servicios.pro_estrategico: ~50 rows (aproximadamente)
INSERT INTO `pro_estrategico` (`Cod_Proyecto`, `Plazo_Ejecucion`, `cod_Directivo`) VALUES
	(3, '6 meses', 114),
	(5, '24 meses', 101),
	(8, '12 meses', 115),
	(11, '10 meses', 116),
	(12, '8 meses', 108),
	(13, '18 meses', 102),
	(14, '12 meses', 109),
	(16, '14 meses', 117),
	(18, '22 meses', 110),
	(19, '9 meses', 118),
	(21, '30 meses', 103),
	(25, '36 meses', 104),
	(27, '12 meses', 119),
	(33, '10 meses', 120),
	(39, '48 meses', 105),
	(44, '60 meses', 106),
	(46, '36 meses', 107),
	(51, '12 meses', 101),
	(52, '6 meses', 102),
	(53, '8 meses', 103),
	(55, '48 meses', 108),
	(56, '4 meses', 104),
	(57, '18 meses', 105),
	(58, '5 meses', 106),
	(62, '36 meses', 107),
	(63, '24 meses', 108),
	(64, '6 meses', 109),
	(65, '9 meses', 110),
	(66, '24 meses', 111),
	(69, '12 meses', 112),
	(71, '10 meses', 113),
	(73, '4 meses', 114),
	(76, '48 meses', 109),
	(77, '12 meses', 115),
	(78, '8 meses', 116),
	(81, '24 meses', 110),
	(82, '18 meses', 117),
	(83, '6 meses', 118),
	(84, '12 meses', 119),
	(85, '14 meses', 120),
	(86, '36 meses', 111),
	(87, '9 meses', 101),
	(90, '18 meses', 102),
	(91, '18 meses', 112),
	(92, '10 meses', 103),
	(94, '8 meses', 104),
	(96, '12 meses', 113),
	(97, '6 meses', 105),
	(99, '12 meses', 106),
	(100, '24 meses', 107);

-- Volcando estructura para tabla empresa_servicios.servicio
CREATE TABLE IF NOT EXISTS `servicio` (
  `Codigo_servicio` int(3) NOT NULL,
  `NIF_empresa` varchar(9) NOT NULL,
  `Precio_mes` decimal(10,2) DEFAULT NULL,
  `Tipo_servicio` enum('Personal','Proyectos') NOT NULL,
  `cod_Asignacion` int(3) DEFAULT NULL,
  `Cod_Proyecto` int(3) DEFAULT NULL,
  PRIMARY KEY (`Codigo_servicio`),
  KEY `cod_Asignacion` (`cod_Asignacion`),
  KEY `Cod_Proyecto` (`Cod_Proyecto`),
  KEY `idx_servicio_tipo` (`Tipo_servicio`),
  KEY `idx_servicio_precio` (`Precio_mes`),
  KEY `idx_servicio_nif_empresa` (`NIF_empresa`),
  CONSTRAINT `servicio_ibfk_1` FOREIGN KEY (`NIF_empresa`) REFERENCES `empresa` (`NIF`) ON UPDATE CASCADE,
  CONSTRAINT `servicio_ibfk_2` FOREIGN KEY (`cod_Asignacion`) REFERENCES `personal` (`cod_Asignacion`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `servicio_ibfk_3` FOREIGN KEY (`Cod_Proyecto`) REFERENCES `proyecto` (`Cod_Proyecto`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla empresa_servicios.servicio: ~101 rows (aproximadamente)
INSERT INTO `servicio` (`Codigo_servicio`, `NIF_empresa`, `Precio_mes`, `Tipo_servicio`, `cod_Asignacion`, `Cod_Proyecto`) VALUES
	(1, 'A28001111', 2000.00, 'Personal', 201, NULL),
	(2, 'B28002222', 2500.00, 'Personal', 202, NULL),
	(3, 'C28003333', 3000.00, 'Personal', 203, NULL),
	(4, 'A28004444', 3000.00, 'Personal', 204, NULL),
	(5, 'B28005555', 2800.00, 'Personal', 205, NULL),
	(6, 'C28006666', 2800.00, 'Personal', 206, NULL),
	(7, 'A28007777', 3500.00, 'Personal', 207, NULL),
	(8, 'B28008888', 3500.00, 'Personal', 208, NULL),
	(9, 'C28009999', 2400.00, 'Personal', 209, NULL),
	(10, 'A28010010', 2400.00, 'Personal', 210, NULL),
	(11, 'B28011011', 2400.00, 'Personal', 211, NULL),
	(12, 'C28012012', 2400.00, 'Personal', 212, NULL),
	(13, 'A28013013', 3100.00, 'Personal', 213, NULL),
	(14, 'B28014014', 3100.00, 'Personal', 214, NULL),
	(15, 'C28015015', 3100.00, 'Personal', 215, NULL),
	(16, 'A28016016', 3100.00, 'Personal', 216, NULL),
	(17, 'B28017017', 2200.00, 'Personal', 217, NULL),
	(18, 'C28018018', 2200.00, 'Personal', 218, NULL),
	(19, 'A28019019', 2200.00, 'Personal', 219, NULL),
	(20, 'B28020020', 2200.00, 'Personal', 220, NULL),
	(21, 'A28001111', 2600.00, 'Personal', 221, NULL),
	(22, 'B28002222', 2600.00, 'Personal', 222, NULL),
	(23, 'C28003333', 2600.00, 'Personal', 223, NULL),
	(24, 'A28004444', 2600.00, 'Personal', 224, NULL),
	(25, 'B28005555', 2600.00, 'Personal', 225, NULL),
	(26, 'C28006666', 2600.00, 'Personal', 226, NULL),
	(27, 'A28007777', 2600.00, 'Personal', 227, NULL),
	(28, 'B28008888', 2600.00, 'Personal', 228, NULL),
	(29, 'C28009999', 2600.00, 'Personal', 229, NULL),
	(30, 'A28010010', 2600.00, 'Personal', 230, NULL),
	(31, 'B28011011', 2800.00, 'Personal', 231, NULL),
	(32, 'C28012012', 2800.00, 'Personal', 232, NULL),
	(33, 'A28013013', 2800.00, 'Personal', 233, NULL),
	(34, 'B28014014', 2800.00, 'Personal', 234, NULL),
	(35, 'C28015015', 2800.00, 'Personal', 235, NULL),
	(36, 'A28016016', 2800.00, 'Personal', 236, NULL),
	(37, 'B28017017', 2800.00, 'Personal', 237, NULL),
	(38, 'C28018018', 2800.00, 'Personal', 238, NULL),
	(39, 'A28019019', 2800.00, 'Personal', 239, NULL),
	(40, 'B28020020', 2800.00, 'Personal', 240, NULL),
	(41, 'A28001111', 1900.00, 'Personal', 241, NULL),
	(42, 'B28002222', 1900.00, 'Personal', 242, NULL),
	(43, 'C28003333', 1900.00, 'Personal', 243, NULL),
	(44, 'A28004444', 1900.00, 'Personal', 244, NULL),
	(45, 'B28005555', 1900.00, 'Personal', 245, NULL),
	(46, 'C28006666', 1900.00, 'Personal', 246, NULL),
	(47, 'A28007777', 1900.00, 'Personal', 247, NULL),
	(48, 'B28008888', 1900.00, 'Personal', 248, NULL),
	(49, 'C28009999', 3300.00, 'Personal', 249, NULL),
	(50, 'A28010010', 3300.00, 'Personal', 250, NULL),
	(51, 'B28011011', 15000.00, 'Proyectos', NULL, 1),
	(52, 'C28012012', 20000.00, 'Proyectos', NULL, 2),
	(53, 'A28013013', 12000.00, 'Proyectos', NULL, 4),
	(54, 'B28014014', 35000.00, 'Proyectos', NULL, 5),
	(55, 'C28015015', 8000.00, 'Proyectos', NULL, 9),
	(56, 'A28016016', 7000.00, 'Proyectos', NULL, 10),
	(57, 'B28017017', 25000.00, 'Proyectos', NULL, 13),
	(58, 'C28018018', 12000.00, 'Proyectos', NULL, 14),
	(59, 'A28019019', 30000.00, 'Proyectos', NULL, 18),
	(60, 'B28020020', 18000.00, 'Proyectos', NULL, 20),
	(61, 'A28001111', 60000.00, 'Proyectos', NULL, 21),
	(62, 'B28002222', 22000.00, 'Proyectos', NULL, 23),
	(63, 'C28003333', 28000.00, 'Proyectos', NULL, 24),
	(64, 'A28004444', 40000.00, 'Proyectos', NULL, 25),
	(65, 'B28005555', 25000.00, 'Proyectos', NULL, 29),
	(66, 'C28006666', 15000.00, 'Proyectos', NULL, 34),
	(67, 'A28007777', 120000.00, 'Proyectos', NULL, 39),
	(68, 'B28008888', 75000.00, 'Proyectos', NULL, 42),
	(69, 'C28009999', 150000.00, 'Proyectos', NULL, 44),
	(70, 'A28010010', 180000.00, 'Proyectos', NULL, 46),
	(71, 'B28011011', 50000.00, 'Proyectos', NULL, 48),
	(72, 'C28012012', 35000.00, 'Proyectos', NULL, 50),
	(73, 'A28013013', 200000.00, 'Proyectos', NULL, 55),
	(74, 'B28014014', 28000.00, 'Proyectos', NULL, 57),
	(75, 'C28015015', 250000.00, 'Proyectos', NULL, 76),
	(76, 'A28016016', 35000.00, 'Proyectos', NULL, 79),
	(77, 'B28017017', 110000.00, 'Proyectos', NULL, 81),
	(78, 'C28018018', 95000.00, 'Proyectos', NULL, 82),
	(79, 'A28019019', 45000.00, 'Proyectos', NULL, 85),
	(80, 'B28020020', 180000.00, 'Proyectos', NULL, 86),
	(81, 'A28001111', 35000.00, 'Proyectos', NULL, 90),
	(82, 'B28020020', 75000.00, 'Proyectos', NULL, 91),
	(83, 'C28003333', 115000.00, 'Proyectos', NULL, 96),
	(84, 'A28004444', 4500.00, 'Proyectos', NULL, 3),
	(85, 'B28005555', 6500.00, 'Proyectos', NULL, 8),
	(86, 'C28006666', 5000.00, 'Proyectos', NULL, 11),
	(87, 'A28007777', 9500.00, 'Proyectos', NULL, 16),
	(88, 'B28008888', 4200.00, 'Proyectos', NULL, 19),
	(89, 'C28009999', 8500.00, 'Proyectos', NULL, 27),
	(90, 'A28010010', 6000.00, 'Proyectos', NULL, 33),
	(91, 'B28011011', 3600.00, 'Proyectos', NULL, 36),
	(92, 'C28012012', 4500.00, 'Proyectos', NULL, 47),
	(93, 'A28013013', 9000.00, 'Proyectos', NULL, 53),
	(94, 'B28014014', 12000.00, 'Proyectos', NULL, 63),
	(95, 'C28015015', 22000.00, 'Proyectos', NULL, 66),
	(96, 'A28016016', 1500.00, 'Proyectos', NULL, 70),
	(97, 'B28017017', 7500.00, 'Proyectos', NULL, 84),
	(98, 'C28018018', 9000.00, 'Proyectos', NULL, 87),
	(99, 'A28019019', 16500.00, 'Proyectos', NULL, 94),
	(100, 'B28020020', 24000.00, 'Proyectos', NULL, 100),
	(998, 'A28001111', 2700.00, 'Personal', 9001, NULL);

-- Volcando estructura para vista empresa_servicios.vista_empresas_alto_valor
-- Creando tabla temporal para superar errores de dependencia de VIEW
CREATE TABLE `vista_empresas_alto_valor` (
	`NIF` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Empresa` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Codigo_servicio` INT(3) NOT NULL,
	`Precio_mes` DECIMAL(10,2) NULL,
	`Tipo_servicio` ENUM('Personal','Proyectos') NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Proyecto` VARCHAR(1) NULL COLLATE 'utf8mb4_uca1400_ai_ci'
);

-- Volcando estructura para vista empresa_servicios.vista_empresas_num_servicios
-- Creando tabla temporal para superar errores de dependencia de VIEW
CREATE TABLE `vista_empresas_num_servicios` (
	`NIF` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Empresa` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Telefono` VARCHAR(1) NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Num_servicios` BIGINT(21) NOT NULL
);

-- Volcando estructura para vista empresa_servicios.vista_empresas_sin_servicios
-- Creando tabla temporal para superar errores de dependencia de VIEW
CREATE TABLE `vista_empresas_sin_servicios` (
	`NIF` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Nombre` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Telefono` VARCHAR(1) NULL COLLATE 'utf8mb4_uca1400_ai_ci'
);

-- Volcando estructura para vista empresa_servicios.vista_jerarquia_directivos
-- Creando tabla temporal para superar errores de dependencia de VIEW
CREATE TABLE `vista_jerarquia_directivos` (
	`Cod_Directivo` INT(3) NOT NULL,
	`Nombre_Directivo` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Apellido_Directivo` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Cod_Empleado` INT(3) NOT NULL,
	`Nombre_Empleado` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Apellido_Empleado` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Especialidad` VARCHAR(1) NULL COLLATE 'utf8mb4_uca1400_ai_ci'
);

-- Volcando estructura para vista empresa_servicios.vista_participacion_proyectos
-- Creando tabla temporal para superar errores de dependencia de VIEW
CREATE TABLE `vista_participacion_proyectos` (
	`cod_Asignacion` INT(3) NOT NULL,
	`Nombre` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Apellido` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Especialidad` VARCHAR(1) NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Nombre_Proyecto` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Esfuerzo` DECIMAL(5,2) NULL,
	`Porcentaje_participacion` DECIMAL(5,2) NULL
);

-- Volcando estructura para vista empresa_servicios.vista_participantes_por_proyecto
-- Creando tabla temporal para superar errores de dependencia de VIEW
CREATE TABLE `vista_participantes_por_proyecto` (
	`Cod_Proyecto` INT(3) NOT NULL,
	`Nombre_proyecto` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Num_participantes` BIGINT(21) NOT NULL
);

-- Volcando estructura para vista empresa_servicios.vista_precio_medio_servicios
-- Creando tabla temporal para superar errores de dependencia de VIEW
CREATE TABLE `vista_precio_medio_servicios` (
	`Tipo_servicio` ENUM('Personal','Proyectos') NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Num_servicios` BIGINT(21) NOT NULL,
	`Precio_medio` DECIMAL(11,2) NULL,
	`Precio_minimo` DECIMAL(10,2) NULL,
	`Precio_maximo` DECIMAL(10,2) NULL
);

-- Volcando estructura para vista empresa_servicios.vista_proyectos_desarrollo
-- Creando tabla temporal para superar errores de dependencia de VIEW
CREATE TABLE `vista_proyectos_desarrollo` (
	`Cod_Proyecto` INT(3) NOT NULL,
	`Nombre_Proyecto` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Esfuerzo` DECIMAL(5,2) NULL,
	`Presupuesto` DECIMAL(12,2) NULL
);

-- Volcando estructura para vista empresa_servicios.vista_proyectos_estrategicos
-- Creando tabla temporal para superar errores de dependencia de VIEW
CREATE TABLE `vista_proyectos_estrategicos` (
	`Cod_Proyecto` INT(3) NOT NULL,
	`Nombre_Proyecto` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Esfuerzo` DECIMAL(5,2) NULL,
	`Plazo_Ejecucion` VARCHAR(1) NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Nombre_Directivo` VARCHAR(1) NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Apellido_Directivo` VARCHAR(1) NULL COLLATE 'utf8mb4_uca1400_ai_ci',
	`Telefono_Directivo` VARCHAR(1) NULL COLLATE 'utf8mb4_uca1400_ai_ci'
);

-- Volcando estructura para vista empresa_servicios.vista_resumen_general
-- Creando tabla temporal para superar errores de dependencia de VIEW
CREATE TABLE `vista_resumen_general` (
	`Total_empresas` BIGINT(21) NULL,
	`Total_personal` BIGINT(21) NULL,
	`Total_directivos` BIGINT(21) NULL,
	`Total_plantilla` BIGINT(21) NULL,
	`Total_proyectos` BIGINT(21) NULL,
	`Proyectos_desarrollo` BIGINT(21) NULL,
	`Proyectos_estrategicos` BIGINT(21) NULL,
	`Total_servicios` BIGINT(21) NULL,
	`Facturacion_total` DECIMAL(32,2) NULL
);

-- Volcando estructura para procedimiento empresa_servicios.sp_actualizar_precio_servicio
DELIMITER //
CREATE PROCEDURE `sp_actualizar_precio_servicio`(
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
END//
DELIMITER ;

-- Volcando estructura para procedimiento empresa_servicios.sp_crear_proyecto_desarrollo
DELIMITER //
CREATE PROCEDURE `sp_crear_proyecto_desarrollo`(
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
END//
DELIMITER ;

-- Volcando estructura para procedimiento empresa_servicios.sp_insertar_empresa
DELIMITER //
CREATE PROCEDURE `sp_insertar_empresa`(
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
END//
DELIMITER ;

-- Volcando estructura para procedimiento empresa_servicios.sp_insertar_personal
DELIMITER //
CREATE PROCEDURE `sp_insertar_personal`(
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
END//
DELIMITER ;

-- Volcando estructura para procedimiento empresa_servicios.sp_listar_estrategicos_con_gestor
DELIMITER //
CREATE PROCEDURE `sp_listar_estrategicos_con_gestor`()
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
END//
DELIMITER ;

-- Volcando estructura para procedimiento empresa_servicios.sp_listar_personal_directivo
DELIMITER //
CREATE PROCEDURE `sp_listar_personal_directivo`(IN p_cod_dir INT)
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
END//
DELIMITER ;

-- Volcando estructura para procedimiento empresa_servicios.sp_listar_proyectos_empleado
DELIMITER //
CREATE PROCEDURE `sp_listar_proyectos_empleado`(IN p_cod_asig INT)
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
END//
DELIMITER ;

-- Volcando estructura para procedimiento empresa_servicios.sp_listar_servicios_personal_empresa
DELIMITER //
CREATE PROCEDURE `sp_listar_servicios_personal_empresa`(IN p_nif VARCHAR(9))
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
END//
DELIMITER ;

-- Volcando estructura para procedimiento empresa_servicios.sp_registrar_servicio_personal
DELIMITER //
CREATE PROCEDURE `sp_registrar_servicio_personal`(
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
END//
DELIMITER ;

-- Volcando estructura para procedimiento empresa_servicios.sp_resumen_servicios_empresa
DELIMITER //
CREATE PROCEDURE `sp_resumen_servicios_empresa`(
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
END//
DELIMITER ;

-- Volcando estructura para función empresa_servicios.fn_contar_participantes_proyecto
DELIMITER //
CREATE FUNCTION `fn_contar_participantes_proyecto`(p_cod_proy INT) RETURNS int(11)
    READS SQL DATA
BEGIN
    DECLARE total INT;
    SELECT COUNT(*) INTO total
    FROM participa
    WHERE Cod_Proyecto = p_cod_proy;
    RETURN IFNULL(total, 0);
END//
DELIMITER ;

-- Volcando estructura para función empresa_servicios.fn_contar_plantilla_directivo
DELIMITER //
CREATE FUNCTION `fn_contar_plantilla_directivo`(p_cod_dir INT) RETURNS int(11)
    READS SQL DATA
BEGIN
    DECLARE total INT;
    SELECT COUNT(*) INTO total
    FROM directivo d
    JOIN personal p ON d.cod_Personal = p.cod_Asignacion
    WHERE d.cod_Asignacion = p_cod_dir
      AND p.Actividad = 'Plantilla';
    RETURN IFNULL(total, 0);
END//
DELIMITER ;

-- Volcando estructura para función empresa_servicios.fn_contar_servicios_empresa
DELIMITER //
CREATE FUNCTION `fn_contar_servicios_empresa`(p_nif VARCHAR(9)) RETURNS int(11)
    READS SQL DATA
BEGIN
    DECLARE total INT;
    SELECT COUNT(*) INTO total
    FROM servicio
    WHERE NIF_empresa = p_nif;
    RETURN IFNULL(total, 0);
END//
DELIMITER ;

-- Volcando estructura para función empresa_servicios.fn_coste_mensual_empresa
DELIMITER //
CREATE FUNCTION `fn_coste_mensual_empresa`(p_nif VARCHAR(9)) RETURNS decimal(12,2)
    READS SQL DATA
BEGIN
    DECLARE total DECIMAL(12,2);
    SELECT SUM(Precio_mes) INTO total
    FROM servicio
    WHERE NIF_empresa = p_nif;
    RETURN IFNULL(total, 0.00);
END//
DELIMITER ;

-- Volcando estructura para función empresa_servicios.fn_dedicacion_total_empleado
DELIMITER //
CREATE FUNCTION `fn_dedicacion_total_empleado`(p_cod_asig INT) RETURNS decimal(6,2)
    READS SQL DATA
BEGIN
    DECLARE total DECIMAL(6,2);
    SELECT SUM(Porcentaje_participacion) INTO total
    FROM participa
    WHERE cod_Asignacion_personal = p_cod_asig;
    RETURN IFNULL(total, 0.00);
END//
DELIMITER ;

-- Volcando estructura para función empresa_servicios.fn_es_proyecto_desarrollo
DELIMITER //
CREATE FUNCTION `fn_es_proyecto_desarrollo`(p_cod_proy INT) RETURNS tinyint(1)
    READS SQL DATA
BEGIN
    DECLARE existe TINYINT(1);
    SELECT COUNT(*) INTO existe
    FROM pro_desarrollo
    WHERE Cod_Proyecto = p_cod_proy;
    RETURN IF(existe > 0, 1, 0);
END//
DELIMITER ;

-- Volcando estructura para función empresa_servicios.fn_nombre_jefe_directo
DELIMITER //
CREATE FUNCTION `fn_nombre_jefe_directo`(p_cod_asig INT) RETURNS varchar(101) CHARSET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci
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
END//
DELIMITER ;

-- Volcando estructura para función empresa_servicios.fn_plazo_proyecto_estrategico
DELIMITER //
CREATE FUNCTION `fn_plazo_proyecto_estrategico`(p_cod_proy INT) RETURNS varchar(50) CHARSET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci
    READS SQL DATA
BEGIN
    DECLARE v_plazo VARCHAR(50);
    SELECT Plazo_Ejecucion INTO v_plazo
    FROM pro_estrategico
    WHERE Cod_Proyecto = p_cod_proy
    LIMIT 1;
    RETURN IFNULL(v_plazo, 'No es estratégico');
END//
DELIMITER ;

-- Volcando estructura para función empresa_servicios.fn_precio_medio_personal
DELIMITER //
CREATE FUNCTION `fn_precio_medio_personal`() RETURNS decimal(10,2)
    READS SQL DATA
BEGIN
    DECLARE media DECIMAL(10,2);
    SELECT AVG(Precio_mes) INTO media
    FROM servicio
    WHERE Tipo_servicio = 'Personal';
    RETURN IFNULL(media, 0.00);
END//
DELIMITER ;

-- Volcando estructura para función empresa_servicios.fn_presupuesto_maximo
DELIMITER //
CREATE FUNCTION `fn_presupuesto_maximo`() RETURNS decimal(12,2)
    READS SQL DATA
BEGIN
    DECLARE maximo DECIMAL(12,2);
    SELECT MAX(Presupuesto) INTO maximo
    FROM pro_desarrollo;
    RETURN IFNULL(maximo, 0.00);
END//
DELIMITER ;

-- Volcando estructura para disparador empresa_servicios.TR_EMPRESA_NIF_FORMATO
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER TR_EMPRESA_NIF_FORMATO
BEFORE INSERT ON empresa
FOR EACH ROW
BEGIN
    IF LENGTH(NEW.NIF) < 9 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El NIF de la empresa debe tener al menos 9 caracteres';
    END IF;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Volcando estructura para disparador empresa_servicios.TR_ESTRATEGICO_CON_DIRECTIVO
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER TR_ESTRATEGICO_CON_DIRECTIVO
BEFORE INSERT ON pro_estrategico
FOR EACH ROW
BEGIN
    IF NEW.cod_Directivo IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Todo proyecto estrategico requiere un directivo responsable';
    END IF;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Volcando estructura para disparador empresa_servicios.TR_PARTICIPA_LIMITE
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER TR_PARTICIPA_LIMITE
BEFORE INSERT ON participa
FOR EACH ROW
BEGIN
    IF NEW.Porcentaje_participacion > 100 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: La participacion en un proyecto no puede superar el 100%';
    END IF;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Volcando estructura para disparador empresa_servicios.TR_PERSONAL_LIMPIEZA_TEXTO
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER TR_PERSONAL_LIMPIEZA_TEXTO
BEFORE INSERT ON personal
FOR EACH ROW
BEGIN
    SET NEW.Nombre = TRIM(NEW.Nombre);
    SET NEW.Apellido = TRIM(NEW.Apellido);
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Volcando estructura para disparador empresa_servicios.TR_PERSONAL_PLANTILLA_ESPECIALIDAD
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER TR_PERSONAL_PLANTILLA_ESPECIALIDAD
BEFORE INSERT ON personal
FOR EACH ROW
BEGIN
    IF NEW.Actividad = 'Plantilla' AND (NEW.Especialidad IS NULL OR NEW.Especialidad = '') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El personal de plantilla debe tener una especialidad asignada';
    END IF;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Volcando estructura para disparador empresa_servicios.TR_PRESUPUESTO_POSITIVO
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER TR_PRESUPUESTO_POSITIVO
BEFORE INSERT ON pro_desarrollo
FOR EACH ROW
BEGIN
    IF NEW.Presupuesto <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El presupuesto del proyecto debe ser mayor a 0';
    END IF;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Volcando estructura para disparador empresa_servicios.TR_PROYECTO_ESFUERZO_MINIMO
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER TR_PROYECTO_ESFUERZO_MINIMO
BEFORE INSERT ON proyecto
FOR EACH ROW
BEGIN
    IF NEW.Esfuerzo <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El esfuerzo estimado del proyecto debe ser mayor a cero';
    END IF;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Volcando estructura para disparador empresa_servicios.TR_SERVICIO_INSERT_INTEGRITY
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
DELIMITER //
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
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Volcando estructura para disparador empresa_servicios.TR_SERVICIO_PRECIO_POSITIVO
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER TR_SERVICIO_PRECIO_POSITIVO
BEFORE INSERT ON servicio
FOR EACH ROW
BEGIN
    IF NEW.Precio_mes <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El precio mensual del servicio debe ser un valor positivo';
    END IF;
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Volcando estructura para disparador empresa_servicios.TR_SERVICIO_UPDATE_INTEGRITY
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
DELIMITER //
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
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Eliminando tabla temporal y crear estructura final de VIEW
DROP TABLE IF EXISTS `vista_empresas_alto_valor`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vista_empresas_alto_valor` AS SELECT 
    e.NIF,
    e.Nombre AS Empresa,
    s.Codigo_servicio,
    s.Precio_mes,
    s.Tipo_servicio,
    pr.Nombre AS Proyecto
FROM servicio s
JOIN empresa e ON s.NIF_empresa = e.NIF
LEFT JOIN proyecto pr ON s.Cod_Proyecto = pr.Cod_Proyecto
WHERE s.Precio_mes > 50000
ORDER BY s.Precio_mes DESC 
;

-- Eliminando tabla temporal y crear estructura final de VIEW
DROP TABLE IF EXISTS `vista_empresas_num_servicios`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vista_empresas_num_servicios` AS SELECT 
    e.NIF,
    e.Nombre AS Empresa,
    e.Telefono,
    COUNT(s.Codigo_servicio) AS Num_servicios
FROM empresa e
LEFT JOIN servicio s ON e.NIF = s.NIF_empresa
GROUP BY e.NIF, e.Nombre, e.Telefono 
;

-- Eliminando tabla temporal y crear estructura final de VIEW
DROP TABLE IF EXISTS `vista_empresas_sin_servicios`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vista_empresas_sin_servicios` AS SELECT 
    e.NIF,
    e.Nombre,
    e.Telefono
FROM empresa e
LEFT JOIN servicio s ON e.NIF = s.NIF_empresa
WHERE s.NIF_empresa IS NULL 
;

-- Eliminando tabla temporal y crear estructura final de VIEW
DROP TABLE IF EXISTS `vista_jerarquia_directivos`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vista_jerarquia_directivos` AS SELECT 
    jefe.cod_Asignacion AS Cod_Directivo,
    jefe.Nombre AS Nombre_Directivo,
    jefe.Apellido AS Apellido_Directivo,
    empleado.cod_Asignacion AS Cod_Empleado,
    empleado.Nombre AS Nombre_Empleado,
    empleado.Apellido AS Apellido_Empleado,
    empleado.Especialidad
FROM directivo d
JOIN personal jefe ON d.cod_Asignacion = jefe.cod_Asignacion
JOIN personal empleado ON d.cod_Personal = empleado.cod_Asignacion 
;

-- Eliminando tabla temporal y crear estructura final de VIEW
DROP TABLE IF EXISTS `vista_participacion_proyectos`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vista_participacion_proyectos` AS SELECT 
    p.cod_Asignacion,
    p.Nombre,
    p.Apellido,
    p.Especialidad,
    pr.Nombre AS Nombre_Proyecto,
    pr.Esfuerzo,
    pa.Porcentaje_participacion
FROM participa pa
JOIN personal p ON pa.cod_Asignacion_personal = p.cod_Asignacion
JOIN proyecto pr ON pa.Cod_Proyecto = pr.Cod_Proyecto
ORDER BY pa.Porcentaje_participacion DESC 
;

-- Eliminando tabla temporal y crear estructura final de VIEW
DROP TABLE IF EXISTS `vista_participantes_por_proyecto`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vista_participantes_por_proyecto` AS SELECT 
    pr.Cod_Proyecto,
    pr.Nombre AS Nombre_proyecto,
    COUNT(pa.cod_Asignacion_personal) AS Num_participantes
FROM proyecto pr
LEFT JOIN participa pa ON pr.Cod_Proyecto = pa.Cod_Proyecto
GROUP BY pr.Cod_Proyecto, pr.Nombre 
;

-- Eliminando tabla temporal y crear estructura final de VIEW
DROP TABLE IF EXISTS `vista_precio_medio_servicios`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vista_precio_medio_servicios` AS SELECT 
    Tipo_servicio,
    COUNT(*) AS Num_servicios,
    ROUND(AVG(Precio_mes), 2) AS Precio_medio,
    MIN(Precio_mes) AS Precio_minimo,
    MAX(Precio_mes) AS Precio_maximo
FROM servicio
GROUP BY Tipo_servicio 
;

-- Eliminando tabla temporal y crear estructura final de VIEW
DROP TABLE IF EXISTS `vista_proyectos_desarrollo`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vista_proyectos_desarrollo` AS SELECT 
    pr.Cod_Proyecto,
    pr.Nombre AS Nombre_Proyecto,
    pr.Esfuerzo,
    pd.Presupuesto
FROM pro_desarrollo pd
JOIN proyecto pr ON pd.Cod_Proyecto = pr.Cod_Proyecto
ORDER BY pd.Presupuesto DESC 
;

-- Eliminando tabla temporal y crear estructura final de VIEW
DROP TABLE IF EXISTS `vista_proyectos_estrategicos`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vista_proyectos_estrategicos` AS SELECT 
    pr.Cod_Proyecto,
    pr.Nombre AS Nombre_Proyecto,
    pr.Esfuerzo,
    pe.Plazo_Ejecucion,
    p.Nombre AS Nombre_Directivo,
    p.Apellido AS Apellido_Directivo,
    p.Telefono AS Telefono_Directivo
FROM pro_estrategico pe
JOIN proyecto pr ON pe.Cod_Proyecto = pr.Cod_Proyecto
LEFT JOIN directivo d ON pe.cod_Directivo = d.cod_Asignacion
LEFT JOIN personal p ON d.cod_Asignacion = p.cod_Asignacion 
;

-- Eliminando tabla temporal y crear estructura final de VIEW
DROP TABLE IF EXISTS `vista_resumen_general`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vista_resumen_general` AS SELECT
    (SELECT COUNT(*) FROM empresa)        AS Total_empresas,
    (SELECT COUNT(*) FROM personal)       AS Total_personal,
    (SELECT COUNT(*) FROM personal 
     WHERE Actividad = 'Directivo')       AS Total_directivos,
    (SELECT COUNT(*) FROM personal 
     WHERE Actividad = 'Plantilla')       AS Total_plantilla,
    (SELECT COUNT(*) FROM proyecto)       AS Total_proyectos,
    (SELECT COUNT(*) FROM pro_desarrollo) AS Proyectos_desarrollo,
    (SELECT COUNT(*) FROM pro_estrategico)AS Proyectos_estrategicos,
    (SELECT COUNT(*) FROM servicio)       AS Total_servicios,
    (SELECT SUM(Precio_mes) FROM servicio)AS Facturacion_total 
;

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
