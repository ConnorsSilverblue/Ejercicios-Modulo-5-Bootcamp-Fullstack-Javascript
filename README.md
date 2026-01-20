# 🗄️ Portafolio Módulo 5: Bases de Datos (SQL)

¡Hola! 👋 En este repositorio guardo todo mi progreso del **Módulo 5** del Bootcamp. Aquí aprendí a dejar de guardar cosas en archivos sueltos y empezar a usar **Bases de Datos Relacionales** de verdad con **PostgreSQL**.

Partí desde cero hasta crear un sistema completo para una tienda online.

---

## 📚 ¿Qué hay en este repo?

### 🔹 Lección 1: Introducción
Aquí entendí qué es una Base de Datos y por qué Excel no sirve para todo.
* **Lo que hice:** Investigué sobre RDBMS, claves primarias (PK) y foráneas (FK).
* **Archivo:** `bases_datos_intro.md`

### 🔹 Lección 2: Consultas Básicas (Hablando con la Base)
Empecé a escribir mis primeras líneas de código SQL para pedirle datos a las tablas.
* **Lo que aprendí:** Usar `SELECT`, filtrar con `WHERE` y unir tablas con `JOIN`
* **Ejercicio:** Base de datos de Clientes y Pedidos.

### 🔹 Lección 3: Manipulación de Datos 
Aquí aprendí a modificar la información, no solo a leerla.
* **Lo que aprendí:**
    * `INSERT`: Agregar datos nuevos.
    * `UPDATE`: Arreglar datos.
    * `DELETE`: Borrar cosas.
    * **Transacciones:** Usar `ROLLBACK` para deshacer errores y `COMMIT` para guardar de verdad.

### 🔹 Lección 4: Construcción de Tablas (DDL)
En vez de solo usar tablas, aprendí a crearlas desde cero.
* **Lo que aprendí:** `CREATE TABLE`, `ALTER TABLE` para agregar columnas y la diferencia entre borrar un dato (`DELETE`) y formatear la tabla completa (`TRUNCATE`).
* **Ejercicio:** Sistema de Departamentos y Empleados.

### 🔹 Lección 5: Modelado 
 Aquí aprendí a hacer diagramas para entender cómo se conecta todo.
* **Lo que hice:**
    * Diagrama Entidad-Relación (E-R).
    * Solucionar relaciones de "Muchos a Muchos" con tablas intermedias.
    * Diccionario de datos.
* **Ejercicio:** Sistema de Matrículas de Universidad.

---

## 🏆 PROYECTO FINAL: E-commerce Simulado
 Tuve que aplicar **todo** lo anterior para simular la base de datos de una tienda online.

**¿Qué hace el script final?**
1.  Crea las tablas de Usuarios, Productos, Ventas y Detalle.
2.  Carga datos de prueba (Clientes y Stock).
3.  Simula ventas reales bajando el stock.
4.  Calcula totales, IVA y reportes de ventas mensuales.

---

## 🛠️ Herramientas que usé
* **PostgreSQL:** El motor de base de datos.
* **pgAdmin 4:** Para ver las tablas y ejecutar las queries.
* **VS Code:** Para escribir y ordenar el código.

---
*Este repositorio fue creado como parte de mi proceso de aprendizaje en el Bootcamp Full Stack.* 

Constanza Alegría.

