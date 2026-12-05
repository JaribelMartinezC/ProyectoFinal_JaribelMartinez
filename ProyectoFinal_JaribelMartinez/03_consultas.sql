USE Farmacia;
GO
-- las ventas y quienes las realizaron
-- inner join une las ventas con sus clientes y empleados

SELECT Ventas.ID_Venta, Ventas.Fecha, Clientes.Nombre AS Cliente,
    Empleados.Nombre AS Empleado

FROM Ventas

INNER JOIN Clientes ON Ventas.ID_Cliente = Clientes.ID_Cliente
INNER JOIN Empleados ON Ventas.ID_Empleado = Empleados.ID_Empleado;
GO

-- para saber a que categoria y proveedor pertenecen los productos
SELECT Medicamentos.Nombre AS Producto, Categorias.Nombre AS Categoria,
    Proveedores.Nombre AS Proveedor
FROM Medicamentos
INNER JOIN Categorias ON Medicamentos.ID_Categoria = Categorias.ID_Categoria
INNER JOIN Proveedores ON Medicamentos.ID_Proveedor = Proveedores.ID_Proveedor;
GO

-- que productos se incluyeron en cada venta
SELECT Detalle_Venta.ID_Venta, Medicamentos.Nombre,
    Detalle_Venta.Cantidad, Detalle_Venta.Precio_Unitario
FROM Detalle_Venta
INNER JOIN Medicamentos ON Detalle_Venta.ID_Medicamento = Medicamentos.ID_Medicamento;
GO

-- cuanto dinero se obtuvo en cada venta
-- SUM  y GROUP BY agrupa por venta  y suma los subtotales 
SELECT ID_Venta, SUM(Cantidad * Precio_Unitario) AS Total
FROM Detalle_Venta
GROUP BY ID_Venta;
GO

-- cual es el precio promedio de los productos
SELECT AVG(Precio) AS Precio_Promedio
FROM Medicamentos;
GO

-- cuales productos cuestan mas que el precio promedio
SELECT Nombre, Precio
FROM Medicamentos
WHERE Precio > (SELECT AVG(Precio) FROM Medicamentos);
GO