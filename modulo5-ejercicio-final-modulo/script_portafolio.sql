-- =============================================
-- 1. CREACIÓN DE TABLAS (DDL)
-- =============================================

-- Tabla de Usuarios (Clientes)
CREATE TABLE usuarios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(50) NOT NULL
);

-- Tabla de Productos (Stock)
CREATE TABLE productos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    precio INTEGER NOT NULL,
    stock INTEGER NOT NULL CHECK (stock >= 0)
);

-- Tabla de Ventas (Cabecera de la boleta)
CREATE TABLE ventas (
    id SERIAL PRIMARY KEY,
    usuario_id INTEGER,
    fecha DATE NOT NULL,
    total_final INTEGER,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Tabla Detalle_Venta (Qué productos llevó en cada venta)
CREATE TABLE detalle_venta (
    id SERIAL PRIMARY KEY,
    venta_id INTEGER,
    producto_id INTEGER,
    cantidad INTEGER NOT NULL,
    precio_unitario INTEGER NOT NULL,
    subtotal INTEGER NOT NULL,
    FOREIGN KEY (venta_id) REFERENCES ventas(id),
    FOREIGN KEY (producto_id) REFERENCES productos(id)
);


-- =============================================
-- 2. INSERTAR DATOS (DML - Mínimo 5 registros)
-- =============================================

-- Insertar 5 Usuarios
INSERT INTO usuarios (nombre, apellido, email, password) VALUES
('Coni', 'Alegría', 'coni@email.com', '12345'),
('Juan', 'Pérez', 'juan@email.com', 'abcde'),
('Maria', 'González', 'maria@email.com', 'pass1'),
('Pedro', 'Pascal', 'pedro@email.com', 'mando'),
('Ana', 'Tijoux', 'ana@email.com', 'rap123');

-- Insertar 5 Productos (Algunos con stock bajo para el ejercicio)
INSERT INTO productos (nombre, categoria, precio, stock) VALUES
('Polera Estampada Rock', 'Ropa', 15000, 20),
('Tazón Personalizado', 'Hogar', 5000, 4), -- Stock Crítico
('Llavero Acrílico', 'Accesorios', 2000, 50),
('Polerón Oversize', 'Ropa', 25000, 3), -- Stock Crítico
('Mousepad Gamer', 'Tecnología', 8000, 10);

-- Insertar 5 Ventas históricas (Fechas de 2025)
INSERT INTO ventas (usuario_id, fecha, total_final) VALUES
(1, '2025-11-05', 30000), -- Venta Noviembre
(2, '2025-11-15', 5000),  -- Venta Noviembre
(1, '2025-12-01', 45000),
(3, '2025-05-10', 8000),
(1, '2025-11-20', 20000); -- Venta Noviembre (Usuario 1 compra harto)

-- Insertar el detalle de esas ventas
INSERT INTO detalle_venta (venta_id, producto_id, cantidad, precio_unitario, subtotal) VALUES
(1, 1, 2, 15000, 30000),
(2, 2, 1, 5000, 5000),
(3, 1, 3, 15000, 45000),
(4, 5, 1, 8000, 8000),
(5, 3, 10, 2000, 20000);


-- =============================================
-- 3. CONSULTAS SOLICITADAS
-- =============================================

-- A) Actualizar el precio de todos los productos (-20% Oferta de Verano)
UPDATE productos SET precio = precio * 0.8;
-- (Nota: Esto bajará el precio original de 15.000 a 12.000, etc.)


-- B) Listar productos con stock crítico (Menor o igual a 5 unidades)
SELECT nombre, stock 
FROM productos 
WHERE stock <= 5;


-- C) Simular la compra de al menos 3 productos, calcular subtotal, IVA y Total
-- Simularemos que el usuario 4 compra 3 productos distintos.
-- Precios actuales con descuento: Polera(12.000), Tazón(4.000), Llavero(1.600)

SELECT 
    'Compra Simulada' as operacion,
    SUM(precio * cantidad_simulada) as subtotal_neto,
    ROUND(SUM(precio * cantidad_simulada) * 0.19) as iva,
    ROUND(SUM(precio * cantidad_simulada) * 1.19) as total_con_iva
FROM (
    -- Subconsulta: Simulamos una canasta de compras
    SELECT precio, 1 as cantidad_simulada FROM productos WHERE id = 1 -- 1 Polera
    UNION ALL
    SELECT precio, 2 as cantidad_simulada FROM productos WHERE id = 2 -- 2 Tazones
    UNION ALL
    SELECT precio, 1 as cantidad_simulada FROM productos WHERE id = 3 -- 1 Llavero
) as carrito_compras;


-- D) Mostrar el total de ventas del mes de noviembre de 2025
SELECT SUM(total_final) as total_ventas_noviembre 
FROM ventas 
WHERE fecha BETWEEN '2025-11-01' AND '2025-11-30';


-- E) Listar el comportamiento de compra del usuario que más compras realizó en 2025
-- Primero identificamos quién compró más y mostramos sus datos
SELECT u.nombre, u.apellido, COUNT(v.id) as cantidad_compras, SUM(v.total_final) as monto_total_gastado
FROM usuarios u
JOIN ventas v ON u.id = v.usuario_id
WHERE v.fecha BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY u.id, u.nombre, u.apellido
ORDER BY monto_total_gastado DESC
LIMIT 1;