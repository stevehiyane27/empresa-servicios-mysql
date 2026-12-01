USE empresa_servicios;

-- Servicios contratados y coste mensual por empresa
SELECT e.Nombre, COUNT(s.codigo_Servicio) AS Total_Servicios, SUM(s.Precio_mes) AS Coste_Total
FROM empresa e
JOIN servicio s ON e.NIF = s.NIF_Empresa
GROUP BY e.NIF;

-- Empleados por cada directivo
SELECT p.Nombre,p.Apellido, COUNT(d.cod_Personal) AS Total_Subordinados
FROM personal p
JOIN directivo d ON d.cod_Asignacion = p.cod_Asignacion
GROUP BY d.cod_Asignacion, p.Nombre, p.Apellido;

-- Presupuesto total de proyectos de desarrollo por empresa
SELECT e.Nombre, SUM(pd.Presupuesto) AS Presupuesto_Total
FROM empresa e
JOIN servicio s ON e.NIF = s.NIF_empresa
JOIN pro_desarrollo pd ON s.cod_Proyecto = pd.cod_Proyecto
GROUP BY e.NIF;

-- Proyecto de desarrollo con presupuesto más alto
SELECT p.Nombre, pd.Presupuesto
FROM proyecto p 
JOIN pro_desarrollo pd ON p.Cod_Proyecto = pd.Cod_Proyecto
WHERE pd.Presupuesto = (SELECT MAX(Presupuesto) FROM pro_desarrollo);

-- Total precio_mes de servicios tipo 'Personal'
SELECT SUM(Precio_mes) AS Gasto_Total_Personal
FROM servicio
WHERE Tipo_servicio = 'Personal';

-- Servicio de proyecto con precio mensual más alto
SELECT * 
FROM servicio 
WHERE Tipo_servicio = 'Proyectos' 
AND Precio_mes = (
					SELECT MAX(Precio_mes) 
					FROM servicio 
					WHERE Tipo_servicio = 'Proyectos'
);

-- Importe promedio del Precio_mes de servicios 'Personal'
SELECT AVG(Precio_mes) AS Promedio_Personal
FROM servicio
WHERE Tipo_servicio = 'Personal';

-- Gasto promedio en servicios por cada empresa
SELECT e.Nombre, AVG(s.Precio_mes) AS promedio_por_empresa
FROM empresa e
JOIN servicio s ON e.NIF = s.NIF_empresa
GROUP BY e.NIF
ORDER BY promedio_por_empresa DESC;

-- Presupuesto medio de los proyectos de desarrollo
SELECT AVG(Presupuesto) AS presupuesto_medio FROM pro_desarrollo;

-- Empleados en servicios con precio mensual > 100.000 €
SELECT p.Nombre, p.Apellido
FROM personal p
JOIN servicio s ON p.cod_Asignacion = s.cod_Asignacion
WHERE s.Precio_mes > 3100;

-- Especialidad de 'Sandra Lorenzo' y su directivo líder
SELECT p.Especialidad, j.Nombre AS NombreJefe, j.Apellido AS ApellidoJefe
FROM personal p
JOIN personal j ON p.cod_Asignacion = j.cod_Asignacion
WHERE p.Nombre = 'Sandra' AND p.Apellido = 'Lorenzo';

-- Cantidad de empleados con especialidad 'Ciberseguridad'
SELECT COUNT(*) AS Total_Redes
FROM personal
WHERE Especialidad = 'Ciberseguridad';

-- Empleados con menos de 2 proyectos (incluye 0)
SELECT p.cod_Asignacion, p.Nombre, COUNT(pa.cod_Proyecto) AS Num_Proyectos
FROM personal p
LEFT JOIN participa pa ON p.cod_Asignacion = pa.cod_Asignacion_personal
GROUP BY p.cod_Asignacion, p.Nombre
HAVING COUNT(pa.cod_Asignacion_personal) < 2;

-- Especialistas Recursos Humanos con carga > 50%
SELECT p.Nombre, pa.Porcentaje_participacion
FROM personal p
JOIN participa pa ON p.cod_Asignacion = pa.cod_Asignacion_personal
WHERE p.Especialidad LIKE 'Recursos Humanos' AND pa.Porcentaje_participacion > 50;

-- Empleados con participación del 100%
SELECT p.Nombre, pa.Cod_Proyecto
FROM personal p
JOIN participa pa ON p.cod_Asignacion = pa.cod_Asignacion_personal
WHERE pa.Porcentaje_participacion = 100;

-- Empresas con 'Personal' pero sin 'Proyecto'
SELECT Nombre
FROM empresa 
WHERE NIF IN (SELECT NIF_empresa
					FROM servicio
					WHERE Tipo_servicio = 'Personal')
AND NIF NOT IN (SELECT NIF_Empresa 
					FROM servicio WHERE Tipo_servicio = 'Proyecto');
					
-- Clientes con más de 5 servicios
SELECT e.Nombre, COUNT(s.Codigo_servicio) 
FROM empresa e
JOIN servicio s ON e.NIF = s.NIF_empresa
GROUP BY e.NIF
HAVING COUNT(s.Codigo_servicio) > 5;

-- Empleados 'Análisis de Datos' y 'Infraestructura Cloud'
SELECT Nombre, Apellido, Especialidad
FROM personal
WHERE Especialidad IN ('Análisis de Datos', 'Infraestructura Cloud');

-- Empleado con participación al 100%
SELECT p.Nombre, p.Apellido, p.Especialidad
FROM personal p
JOIN participa pa ON p.cod_Asignacion = pa.cod_Asignacion_personal
WHERE p.Especialidad IN ('Ciberseguridad', 'Infraestructura Cloud') 
AND pa.Porcentaje_participacion = 100;

-- Directivos de proyectos estratégicos
SELECT DISTINCT p.Nombre, p.Apellido
FROM personal p
JOIN pro_estrategico pe ON p.cod_Asignacion = pe.cod_Directivo;



