CREATE TABLE vehiculos(
    id SERIAL PRIMARY KEY,
    marca marcas NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    anio SMALLINT NOT NULL,
    precio NUMERIC(10, 2) NOT NULL CHECK(precio >= 0),
    estado estado_vehiculo NOT NULL,
    disponible BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE clientes(
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    documento VARCHAR(20) NOT NULL UNIQUE,
    correo VARCHAR(100) NOT NULL UNIQUE,
    rol rol_cliente NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE empleados(
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    documento VARCHAR(20) NOT NULL UNIQUE,
    correo VARCHAR(100) NOT NULL UNIQUE,
    rol roles NOT NULL,
    horario_trabajo horarios_trabajo NOT NULL,
    fecha_contratacion DATE NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE proveedores(
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    activo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE productos(
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tipo_producto tipo_producto NOT NULL,
    caracteristicas TEXT[],
    precio_venta NUMERIC(10, 2) NOT NULL CHECK(precio_venta >= 0),
    stock INT NOT NULL CHECK(stock >= 0),
    activo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE ventas(
    id SERIAL PRIMARY KEY,
    vehiculo_id INT NOT NULL REFERENCES vehiculos(id),
    clientes_id INT NOT NULL REFERENCES clientes(id),
    empleado_id INT NOT NULL REFERENCES empleados(id),
    fecha_compra TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    precio NUMERIC(10, 2) NOT NULL
);

CREATE TABLE catalogo_servicios(
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion VARCHAR(100),
    tipo_servicio tipo_servicio NOT NULL,
    precio NUMERIC(10, 2) NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE
); 

CREATE TABLE proveedor_producto(
    id SERIAL PRIMARY KEY,
    proveedor_id INT NOT NULL REFERENCES proveedores(id),
    producto_id INT NOT NULL REFERENCES productos(id)
);


CREATE TABLE historial_servicios(
    id SERIAL PRIMARY KEY,
    catalogo_servicio_id INT NOT NULL REFERENCES catalogo_servicios(id),
    vehiculo_id INT NOT NULL REFERENCES vehiculos(id),
    empleado_id INT NOT NULL REFERENCES empleados(id),
    fecha_ingreso TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fecha_salida TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    precio NUMERIC(10, 2) NOT NULL CHECK(precio >= 0),
    descripcion VARCHAR(200)
);

CREATE TABLE detalle_servicio_realizado(
    id SERIAL PRIMARY KEY,
    servicio_id INT NOT NULL REFERENCES historial_servicios(id),
    producto_id INT NOT NULL REFERENCES productos(id),
    cantidad_producto INT NOT NULL CHECK(cantidad_producto > 0)
);