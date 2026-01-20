# Respuestas Teóricas

## 1. ¿Qué es un modelo de datos y para qué sirve en bases relacionales?
Un modelo de datos es como el plano de arquitectura de la base de datos. Sirve para definir qué información vamos a guardar (tablas), qué detalles tiene cada dato (columnas/atributos) y cómo se conectan entre sí (relaciones). Ayuda a que la información esté ordenada y sea lógica antes de empezar a escribir código.

## 2. ¿Qué es una clave foránea y qué garantiza?
Una clave foránea (Foreign Key) es una columna que crea un puente entre dos tablas. Apunta a la clave primaria de otra tabla. Lo que garantiza es la "Integridad Referencial": esto significa que no puedes crear un pedido para un cliente que no existe, evitando datos huérfanos o errores en la conexión de información.