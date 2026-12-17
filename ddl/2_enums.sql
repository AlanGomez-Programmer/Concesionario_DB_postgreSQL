CREATE TYPE marcas AS ENUM (
    'Toyota',
    'Honda',
    'Mitsubishi',
    'BMW',
    'Mercedes Benz'
);

CREATE TYPE estado_vehiculo AS ENUM(
    'Nuevo',
    'Usado',
    'Semi-Usado'
);

CREATE TYPE roles AS ENUM(
    'Gerente General',
    'Vendedor',
    'Mecanico'
);

CREATE TYPE rol_cliente AS ENUM(
    'Comprador',
    'Cliente Potencial'
);

CREATE TYPE tipo_producto AS ENUM(
    'Consumibles',
    'Carrocería'
);

CREATE TYPE tipo_servicio AS ENUM( 
    'Mantinimiento',
    'Reparacion'
);