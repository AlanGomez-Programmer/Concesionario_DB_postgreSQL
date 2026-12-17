CREATE VIEW vw_departamento_ventas
AS
    SELECT 
        E.nombre AS "Nombre Vendedor",
		E.apellido AS "Apellido Vendedor",
        SUM(V.id) AS "N.ventas",
        SUM(V.precio*0.1) AS "Comisiones"   
    FROM ventas AS V
    INNER JOIN empleados AS E ON E.id = V.empleado_id
	GROUP BY E.nombre, E.apellido;

CREATE VIEW vw_departamento_servicios
AS
    SELECT 
        E.nombre AS "Nombre Vendedor",
		E.apellido AS "Apellido Vendedor",
        CS.nombre AS "Servicio Realizado",
        (E.horario_trabajo).entrada AS "Hora Entrada",
        (E.horario_trabajo).salida AS "Hora Salida" 
    FROM historial_servicios AS HS
    INNER JOIN 
        catalogo_servicios AS CS ON CS.id = HS.catalogo_servicio_id
    INNER JOIN empleados AS E ON E.id = HS.empleado_id;

CREATE VIEW vw_clientes_potenciales
AS
    SELECT * FROM clientes
    WHERE rol = 'Cliente Potencial';


SELECT * FROM vw_departamento_ventas;
SELECT * FROM vw_departamento_servicios;
SELECT * FROM vw_clientes_potenciales;
	