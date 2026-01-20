# Transacciones y Propiedades ACID

## 1. ¿Qué es una transacción y por qué es importante?
Una transacción es una secuencia de operaciones en la base de datos que se tratan como una sola unidad lógica. Es importante porque asegura que, si algo falla en el proceso (ej: se corta la luz a mitad de una transferencia bancaria), no queden datos a medias. O se hace todo, o no se hace nada.

## 2. Propiedades ACID
* **Atomicidad:** "Todo o nada". Si una parte de la transacción falla, se cancela todo el proceso.
* **Consistencia:** La base de datos debe seguir las reglas (como tipos de datos o llaves únicas) antes y después de la transacción.
* **Aislamiento:** Múltiples transacciones pueden ocurrir al mismo tiempo sin interferir entre ellas.
* **Durabilidad:** Una vez que se confirma una transacción (commit), los cambios son permanentes y no se pierden aunque el sistema falle.

## 3. Diferencia entre ROLLBACK y COMMIT
En el ejercicio realizado noté la siguiente diferencia:
* **ROLLBACK:** Actúa como un "deshacer". Aunque ejecuté la actualización, al poner ROLLBACK la base de datos volvió a su estado original como si nada hubiera pasado.
* **COMMIT:** Actúa como un "guardar". Confirma los cambios permanentemente y ya no se pueden deshacer con un simple comando.