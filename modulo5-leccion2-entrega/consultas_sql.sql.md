CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    ciudad VARCHAR(50)
);

CREATE TABLE pedidos (
    id SERIAL PRIMARY KEY,
    cliente_id INTEGER,
    fecha DATE,
    total NUMERIC,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

INSERT INTO clientes (nombre, ciudad) VALUES
('Constanza Alegría', 'Santiago'),
('Juanito Pérez', 'Valparaíso'),
('Pepito Los Palotes', 'Concepción'),
('Paz González', 'Valparaíso'),
('Pedro Soto', 'Santiago');

INSERT INTO pedidos (cliente_id, fecha, total) VALUES
(1, '2024-01-10', 150000),
(1, '2024-02-05', 50000),
(2, '2024-01-15', 20000),
(3, '2024-03-01', 8500),
(4, '2024-03-10', 120000);

SELECT * FROM clientes;

SELECT nombre, ciudad FROM clientes WHERE ciudad = 'Valparaíso';

SELECT * FROM clientes WHERE id = 3;

SELECT COUNT(*) FROM clientes;

SELECT DISTINCT ciudad FROM clientes;

SELECT ciudad, COUNT(*) FROM clientes GROUP BY ciudad;

SELECT pedidos.id, pedidos.fecha, pedidos.total, clientes.nombre FROM pedidos INNER JOIN clientes ON pedidos.cliente_id = clientes.id;

SELECT pedidos.* FROM pedidos INNER JOIN clientes ON pedidos.cliente_id = clientes.id WHERE clientes.ciudad = 'Santiago';

SELECT clientes.nombre, SUM(pedidos.total) FROM clientes INNER JOIN pedidos ON clientes.id = pedidos.cliente_id GROUP BY clientes.nombre;

SELECT clientes.nombre, pedidos.id, pedidos.total FROM clientes LEFT JOIN pedidos ON clientes.id = pedidos.cliente_id;

SELECT clientes.nombre FROM clientes WHERE id IN (SELECT cliente_id FROM pedidos GROUP BY cliente_id HAVING SUM(total) > 100000);