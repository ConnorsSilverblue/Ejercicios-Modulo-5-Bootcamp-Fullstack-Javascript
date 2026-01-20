# Actividad 1: Fundamentos de Bases de Datos Relacionales

## 1. El rol de una base de datos
**Propósito:**
El rol principal de una base de datos relacional en una organización es servir como un almacén centralizado y seguro de información. Permite guardar datos de manera ordenada, evitando duplicados y asegurando que la información sea consistente. Además, permite que varios usuarios o aplicaciones accedan a los datos al mismo tiempo sin conflictos.

**3 Ejemplos de uso:**
1.  **Sistema de Ventas (Retail):** Para registrar cada producto vendido, controlar el stock en tiempo real y emitir boletas.
2.  **Gestión Bancaria:** Para almacenar cuentas de clientes, saldos y el historial de transferencias.
3.  **Hospitales:** Para gestionar fichas de pacientes, historial médico y asignación de camas o doctores.

---

## 2. Características de un RDBMS
**Definición:**
Un RDBMS (Sistema de Gestión de Bases de Datos Relacionales) es el software que nos permite interactuar con la base de datos. Es el intermediario que recibe nuestras instrucciones y las ejecuta sobre los datos.

**3 Características clave:**
1.  **Estructura Relacional:** Los datos se organizan en Tablas (filas y columnas) que se relacionan entre sí.
2.  **Integridad de Datos (ACID):** Garantiza que las transacciones se completen correctamente o se cancelen, evitando datos "a medias".
3.  **Uso de SQL:** Utilizan el lenguaje estándar SQL para realizar consultas y modificaciones.

**3 RDBMS usados en la industria:**
1.  **PostgreSQL:** Muy popular por ser potente, gratuito y manejar grandes volúmenes de datos.
2.  **MySQL:** El estándar para desarrollo web (usado en WordPress, Facebook, etc.).
3.  **Microsoft SQL Server:** Muy común en grandes empresas que utilizan el ecosistema de Microsoft.

---

## 3. Herramientas y objetos
**Herramientas para consultar:**
* **Gráficas (GUI):** pgAdmin 4, DBeaver.
* **Línea de comandos:** psql (para PostgreSQL).

**Definición de objetos:**
* **Tabla:** Es el objeto principal donde se guardan los datos en filas y columnas.
* **Vista:** Es una "tabla virtual" creada a partir de una consulta guardada. No almacena datos propios, solo muestra información seleccionada.
* **Índice:** Funciona como el índice de un libro; ayuda a encontrar datos rápidamente sin leer toda la tabla.
* **Llave primaria (PK):** Es un identificador único para cada fila (ej: el RUT). No se puede repetir ni dejar vacío.
* **Llave foránea (FK):** Es un campo que conecta una tabla con la Llave Primaria de otra tabla, creando la "relación".

