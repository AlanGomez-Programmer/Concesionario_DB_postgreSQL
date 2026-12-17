SELECT * FROM vehiculos
WHERE disponible = true; 


SELECT CL.nombre, CL.apellido, VH.marca, VH.modelo, VH.precio 
FROM ventas AS V
INNER JOIN clientes AS CL ON CL.id = V.clientes_id
INNER JOIN vehiculos AS VH ON VH.id = V.vehiculo_id
WHERE fecha_compra < NOW();

SELECT * FROM vehiculos AS V
INNER JOIN historial_servicios AS HS ON HS.vehiculo_id = V.id;