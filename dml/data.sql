INSERT INTO vehiculos(marca, modelo, anio, precio, estado) VALUES
('Toyota', 'Corolla', 2025, 75000.00, 'Nuevo'),
('Honda', 'Civic', 2017, 105000.00, 'Nuevo');

SELECT * FROM vehiculos;

INSERT INTO clientes(nombre, apellido, documento, correo, rol) VALUES
('Alan', 'Gòmez', '4075467891234', 'alan@gmail.com', 'Comprador'),
('Henry', 'Morales', '1234567894561', 'henry@gmail.com', 'Cliente Potencial');

INSERT INTO empleados(nombre, apellido, documento, correo, rol, horario_trabajo, fecha_contratacion) VALUES
('Natanael', 'Cano', '7894561237894', 'nata.cano@gmail.com', 'Vendedor', ('8:00', '17:00'), '2026-01-01'),
('Enrique', 'Castro', '4561237894561', 'enriquecas@gmail.com', 'Mecanico', ('7:30', '16:30'), '2026-01-01');

INSERT INTO proveedores(nombre, correo) VALUES 
('El mejor de todos', 'el.mejor@gmail.com'),
('carfix', 'carfix@gmail.com');

INSERT INTO productos(nombre, tipo_producto, caracteristicas, precio_venta, stock) VALUES
('Aceite Motul', 'Consumibles', ARRAY['sintetcio', 'Menos impurezas'], 130.00, 10),
('Freno de disco', 'Consumibles', ARRAY['Disipa mejor el calor'], 200.00, 5),
('Bumper para Honda Civic 2025', 'Carrocería', ARRAY['polipropileno', 'absorve mejor los golpes'], 3000, 2);

INSERT INTO ventas(vehiculo_id, clientes_id, empleado_id, precio, fecha_compra) VALUES
(1, 2, 1, 105000.00, '2026-01-10');
-- (2,1,1, 75000.00,  '2026-02-10');

INSERT INTO catalogo_servicios(nombre, descripcion, tipo_servicio, precio) VALUES 
('Servicio General', 'Cambio de aceite, revisiòn de motor, revisiòn de llantas, etc.', 'Mantinimiento', 1500),
('Servicio Menor', 'Cambio de aceite, llantas', 'Mantinimiento', 800),
('Reparaciòn carroceria', 'Cambio de partes de la carreceria', 500);

INSERT INTO proveedor_producto(proveedor_id, producto_id) VALUES
(1, 1),
(1, 2),
(2, 3);

INSERT INTO historial_servicios(catalogo_servicio_id, vehiculo_id, empleado_id, 
                                fecha_ingreso, fecha_salida, precio) VALUES
(1, 2, 2, '2026-02-12 9:00:00', '2026-02-12 15:00:03', 2430),
(3, 2, 2, '2026-12-12 9:15:00', '2026-02-12 15:00:03', 3500);



INSERT INTO detalle_servicio_realizado(servicio_id, producto_id, cantidad_producto) VALUES
(1, 1, 1),
(1, 2, 4),
(2, 3, 1);