-- 1. Búsquedas de personal por apellido
CREATE INDEX idx_personal_apellido 
ON personal(Apellido);

-- 2. Filtrar personal por tipo de actividad (Directivo / Plantilla)
CREATE INDEX idx_personal_actividad 
ON personal(Actividad);

-- 3. Búsquedas de personal por especialidad
CREATE INDEX idx_personal_especialidad 
ON personal(Especialidad);

-- 4. Búsquedas de empresa por nombre
CREATE INDEX idx_empresa_nombre 
ON empresa(Nombre);

-- 5. Filtrar servicios por tipo (Personal / Proyectos)
CREATE INDEX idx_servicio_tipo 
ON servicio(Tipo_servicio);

-- 6. Filtrar servicios por precio (ordenaciones y rangos)
CREATE INDEX idx_servicio_precio 
ON servicio(Precio_mes);

-- 7. Búsquedas de servicios por empresa
CREATE INDEX idx_servicio_nif_empresa 
ON servicio(NIF_empresa);

-- 8. Búsquedas de proyectos por nombre
CREATE INDEX idx_proyecto_nombre 
ON proyecto(Nombre);

-- 9. Búsquedas en desarrollo por presupuesto
CREATE INDEX idx_pro_desarrollo_presupuesto 
ON pro_desarrollo(Presupuesto);

-- 10. Búsquedas en proyectos estratégicos por directivo responsable
CREATE INDEX idx_pro_estrategico_directivo 
ON pro_estrategico(cod_Directivo);