USE Farmacia;
GO

-- primero insertamos las tablas padres porque no dependen de otras tablas
INSERT INTO Clientes (Nombre, Telefono) VALUES
(N'Ana Perez','809-555-0101'),(N'Luis Garcia','809-555-0102'),
(N'Maria Santos','809-555-0103'),(N'Jose Lopez','809-555-0104'),
(N'Laura Reyes','809-555-0105'),(N'Carlos Diaz','809-555-0106'),
(N'Elena Cruz','809-555-0107'),(N'Pedro Ruiz','809-555-0108'),
(N'Sofia Mora','809-555-0109'),(N'Miguel Lara','809-555-0110');

INSERT INTO Empleados (Nombre, Cargo) VALUES
(N'Rosa Gil',N'Cajera'),(N'Juan Leon',N'Cajero'),
(N'Paula Vega',N'Farmaceutica'),(N'David Arias',N'Cajero'),
(N'Clara Soto',N'Cajera'),(N'Luis Rojas',N'Cajero'),
(N'Emma Luna',N'Farmaceutica'),(N'Mario Paz',N'Cajero'),
(N'Lina Sol',N'Cajera'),(N'Rafael Cano',N'Cajero');

INSERT INTO Categorias (Nombre) VALUES
(N'Higiene bucal'),(N'Cuidado de la piel'),(N'Primeros auxilios'),
(N'Higiene personal'),(N'Cuidado infantil'),(N'Accesorios medicos'),
(N'Cuidado ojos'),(N'Cuidado nasal'),(N'Proteccion solar'),(N'Cuidado de manos');

INSERT INTO Proveedores (Nombre, Telefono) VALUES
(N'Distribuidora A','809-555-0201'),(N'Distribuidora Botanica','809-555-0202'),
(N'Distribuidora C','809-555-0203'),(N'Distribuidora Dalni','809-565-0204'),
(N'Distribuidora E','809-555-0205'),(N'Distribuidora Falme','809-578-0206'),
(N'Distribuidora G','809-555-0207'),(N'Distribuidora H & M','809-235-0208'),
(N'Distribuidora I','809-555-0209'),(N'Distribuidora Jarbew','809-674-0210');
GO

-- tablas hijas usando los ID generados anteriormente
-- el stock representa las existencias actuales despues de las ventas historicas
INSERT INTO Medicamentos (Nombre, ID_Categoria, ID_Proveedor, Precio, Stock) VALUES
(N'Cepillo dental',1,1,120,30), (N'Crema hidratante',2,2,350,15),
(N'Curitas',3,3,90,40), (N'Jabon neutro',4,4,100,25),
(N'Toallitas infantiles',5,5,180,20), (N'Termometro digital',6,6,450,4),
(N'Compresa ocular',7,7,200,8), (N'Pañuelos desechables',8,8,80,3),
(N'Protector solar',9,9,650,12), (N'Crema de manos',10,10,250,18);

INSERT INTO Ventas (ID_Cliente, ID_Empleado, Fecha) VALUES
(1,1,'20261101'),(2,2,'20261101'),(3,3,'20261102'),
(4,4,'20261102'),(5,5,'20261103'),(6,6,'20261103'),
(7,7,'20261104'),(8,8,'20261104'),(9,9,'20261105'),(10,10,'20261105');

-- una venta puede incluir varios productos y un producto puede estar en varias ventas
INSERT INTO Detalle_Venta (ID_Venta, ID_Medicamento, Cantidad, Precio_Unitario) VALUES
(1,1,2,120),(1,3,1,90),(2,2,1,350),(3,3,2,90),
(4,4,1,100),(5,5,2,180),(6,6,1,450),(7,7,1,200),
(8,8,3,80),(9,9,1,650),(10,10,2,250),(10,1,1,120);
GO