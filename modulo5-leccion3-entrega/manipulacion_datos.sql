

-- Inserto 3 nuevos clientes
INSERT INTO clientes (nombre, ciudad) VALUES 
('Laura Vicuña', 'Rancagua'),
('Carlos Pinto', 'Santiago'),
('Ana Tijoux', 'Valparaíso');

-- Inserto 5 pedidos nuevos (usando IDs de clientes que ya existen)
INSERT INTO pedidos (cliente_id, fecha, total) VALUES
(1, '2024-03-15', 35000),
(2, '2024-03-16', 12500),
(2, '2024-03-17', 45000),
(3, '2024-03-18', 9000),
(4, '2024-03-19', 75000);




-- Cambio la ciudad del cliente con ID 2 a "Viña del Mar"
UPDATE clientes SET ciudad = 'Viña del Mar' WHERE id = 2;

-- Modifico el total de un pedido existente (el pedido ID 1)
UPDATE pedidos SET total = 160000 WHERE id = 1;



-- A) Eliminar un pedido por su ID (SI funciona)
DELETE FROM pedidos WHERE id = 3;

-- B) Intentar eliminar un cliente que tiene pedidos (Esto DA ERROR)

DELETE FROM clientes WHERE id = 1;



-- Ejercicio A: Usando ROLLBACK (Para deshacer cambios)
BEGIN;
UPDATE pedidos SET total = 0 WHERE id = 1;
ROLLBACK;
-- Resultado: El total vuelve a su valor original.

-- Ejercicio B: Usando COMMIT (Para confirmar cambios)
BEGIN;
DELETE FROM pedidos WHERE id = 2;
COMMIT;
-- Resultado: El pedido 2 se elimina permanentemente.