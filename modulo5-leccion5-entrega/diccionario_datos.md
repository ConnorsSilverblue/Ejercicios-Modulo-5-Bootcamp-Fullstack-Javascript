# Diccionario de Datos

## Entidad: Estudiantes
| Campo  | Tipo de Dato | Permite Nulos | Clave Primaria | Clave Foránea | Observaciones |
| :--- | :--- | :--- | :--- | :--- | :--- |
| rut | VARCHAR(12) | No | Sí | No | Identificador único del estudiante (RUT). |
| nombre | VARCHAR(100) | No | No | No | Nombre completo del alumno. |
| correo | VARCHAR(100) | Sí | No | No | Email de contacto. |

## Entidad: Cursos
| Campo  | Tipo de Dato | Permite Nulos | Clave Primaria | Clave Foránea | Observaciones |
| :--- | :--- | :--- | :--- | :--- | :--- |
| codigo | VARCHAR(20) | No | Sí | No | Código interno del curso (ej: BIO-101). |
| nombre | VARCHAR(100) | No | No | No | Nombre de la asignatura. |
| docente_responsable | VARCHAR(100) | Sí | No | No | Nombre del profesor a cargo. |

## Entidad: Matriculas
| Campo  | Tipo de Dato | Permite Nulos | Clave Primaria | Clave Foránea | Observaciones |
| :--- | :--- | :--- | :--- | :--- | :--- |
| id | SERIAL | No | Sí | No | Identificador autogenerado de la matrícula. |
| estudiante_rut | VARCHAR(12) | Sí | No | Sí | RUT del estudiante que se inscribe. |
| curso_codigo | VARCHAR(20) | Sí | No | Sí | Código del curso al que se inscribe. |
| fecha | DATE | No | No | No | Fecha exacta del registro. |
| anio | INTEGER | No | No | No | Año académico de la matrícula. |

---

# Reflexión

**1. ¿Cuál fue la mayor dificultad al transformar el modelo conceptual al relacional?**
La parte más compleja suele ser identificar las relaciones de "Muchos a Muchos". En el dibujo conceptual se ve como una línea simple entre Estudiante y Curso, pero al pasarlo a SQL (relacional), no se pueden conectar directamente; es obligatorio crear una tercera tabla intermedia ("Matrículas") para guardar esas conexiones.

**2. ¿Qué ventajas tiene normalizar una base de datos? ¿Y cuándo conviene desnormalizarla?**
* **Ventajas de Normalizar:** Evita que repitamos datos (redundancia) y protege la información para que no haya errores de lógica. Mantiene todo ordenado y eficiente.
* **Cuándo Desnormalizar:** A veces, cuando se necesita mucha velocidad para leer datos en reportes gigantes (Big Data), conviene juntar tablas y repetir datos para no tener que hacer tantos cruces (JOINs), aunque ocupe más espacio.