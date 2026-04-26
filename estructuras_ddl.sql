-- ==========================================
-- 1. CREACIÓN DE TABLAS
-- ==========================================

-- Tabla de Departamentos [cite: 64]
CREATE TABLE departamentos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

-- Tabla de Empleados [cite: 68]
CREATE TABLE empleados (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100),
    departamento_id INTEGER,
    FOREIGN KEY (departamento_id) REFERENCES departamentos (id) -- [cite: 73]
);

/* EXPLICACIONES TÉCNICAS[cite: 75]:
- Clave Primaria (PRIMARY KEY): Es un identificador único para cada registro. Se usa en 'id' para asegurar que no haya empleados o departamentos duplicados y facilitar las búsquedas[cite: 76].
- NOT NULL: Es una restricción que obliga a que el campo tenga un valor. No puede quedar vacío[cite: 77].
- Relación: Existe una relación de "Uno a Muchos"; un departamento puede tener muchos empleados, vinculados por 'departamento_id'[cite: 78].
*/

-- ==========================================
-- 2. MODIFICAR TABLAS EXISTENTES [cite: 81]
-- ==========================================

-- Agregar nuevas columnas [cite: 82]
ALTER TABLE empleados ADD COLUMN fecha_ingreso DATE; -- [cite: 83]
ALTER TABLE departamentos ADD COLUMN ubicacion VARCHAR(100); -- [cite: 84]

-- Modificar columna correo para que sea NOT NULL [cite: 85]
ALTER TABLE empleados ALTER COLUMN correo SET NOT NULL;

-- NOTA SOBRE CLAVE PRIMARIA[cite: 85]:
-- Si intentas modificar una PK que ya tiene relaciones (como departamentos.id), 
-- el sistema lanzará un error de integridad referencial porque romperías el vínculo con 'empleados'.

-- ==========================================
-- 3. ELIMINAR Y TRUNCAR [cite: 86]
-- ==========================================

-- Eliminar tabla empleados [cite: 87]
-- Al ser la tabla "hija" (la que tiene la FK), se puede borrar directamente sin afectar a departamentos.
DROP TABLE IF EXISTS empleados;

-- Tabla temporal y TRUNCATE [cite: 88]
CREATE TABLE prueba (id INT, dato TEXT);
INSERT INTO prueba VALUES (1, 'test'), (2, 'ejemplo');
TRUNCATE TABLE prueba; -- Vacía la tabla pero mantiene la estructura.

/*
DIFERENCIA DELETE vs TRUNCATE[cite: 89]:
- DELETE: Borra filas una por una y permite usar WHERE. Es más lento en tablas grandes.
- TRUNCATE: Borra todos los datos de la tabla de golpe reiniciando contadores. Es mucho más rápido pero no permite borrar filas específicas.
*/