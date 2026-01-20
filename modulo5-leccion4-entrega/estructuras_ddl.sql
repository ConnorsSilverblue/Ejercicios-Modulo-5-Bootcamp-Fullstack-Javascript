-- 1. CREACIÓN DE TABLAS

CREATE TABLE departamentos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE empleados (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100),
    departamento_id INTEGER,
    FOREIGN KEY (departamento_id) REFERENCES departamentos(id)
);

/* RESPUESTAS:
- Clave primaria: Es como el RUT del dato, sirve para que cada registro sea único y no se repita. Se usa en el ID para identificar a cada fila sin confundirse.
- NOT NULL: Significa que el dato es obligatorio, o sea, no puede quedar en blanco.
- Relación: Es de "uno a muchos". Un departamento puede tener hartos empleados, pero un empleado solo pertenece a un departamento.
*/


-- 2. MODIFICAR TABLAS EXISTENTES

-- Agregamos las columnas nuevas
ALTER TABLE empleados ADD COLUMN fecha_ingreso DATE;
ALTER TABLE departamentos ADD COLUMN ubicacion VARCHAR(100);

-- Cambiamos el correo para que sea obligatorio (NOT NULL)
ALTER TABLE empleados ALTER COLUMN correo SET NOT NULL;

-- Documentación sobre modificar la clave primaria:
-- Si intento cambiar el ID de un departamento que ya tiene empleados (ej: cambiar el ID 1 al 5),
-- la base de datos me tira un error. Esto pasa porque los empleados están "colgados" de ese ID, 
-- y si lo cambio, se pierde la conexión (integridad referencial).


-- 3. ELIMINAR Y TRUNCAR TABLAS

-- Eliminar la tabla empleados
DROP TABLE empleados;

-- Crear tabla temporal para probar TRUNCATE
CREATE TABLE tabla_prueba (
    id SERIAL PRIMARY KEY,
    dato VARCHAR(50)
);

INSERT INTO tabla_prueba (dato) VALUES ('Prueba 1'), ('Prueba 2');

-- Borrar todo con TRUNCATE
TRUNCATE TABLE tabla_prueba;

/* DIFERENCIA ENTRE DELETE Y TRUNCATE:
El DELETE va borrando fila por fila y es más lento, pero sirve si quiero borrar algo específico con un WHERE.
El TRUNCATE en cambio borra todo de una, es como formatear la tabla completa, mucho más rápido pero borra todo sí o sí.
*/