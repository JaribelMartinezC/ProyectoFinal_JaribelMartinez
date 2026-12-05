USE Farmacia;
GO
-- la vista, que permite consultar el total de cada venta sin repetir la consulta
CREATE VIEW vw_Total_Ventas AS
SELECT Ventas.ID_Venta, Ventas.Fecha,
    COALESCE(SUM(Detalle_Venta.Cantidad * Detalle_Venta.Precio_Unitario), 0) AS Total
FROM Ventas
LEFT JOIN Detalle_Venta ON Ventas.ID_Venta = Detalle_Venta.ID_Venta
GROUP BY Ventas.ID_Venta, Ventas.Fecha;
GO

-- procedure actualiza el precio de un producto con validaciones
CREATE PROCEDURE sp_ActualizarPrecio
    @ID_Medicamento INT,
    @NuevoPrecio DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;
    -- se comprueba que el precio sea valido
    IF @NuevoPrecio IS NULL OR @NuevoPrecio <= 0
        THROW 50001, 'El precio debe ser mayor que cero.', 1;

    UPDATE Medicamentos
    SET Precio = @NuevoPrecio
    WHERE ID_Medicamento = @ID_Medicamento;

    -- si no se actualizo ninguna fila, el producto no existe
    IF @ROWCOUNT = 0
        THROW 50002, 'El producto no existe.', 1;
END;
GO

-- trigger, ajusta el stock cuando se agregan, cambian o eliminan detalles
-- el inserted contiene los datos nuevos y deleted los datos anteriores
-- agrupamos las cantidades para que funcione con varias filas a la vez
CREATE TRIGGER TR_Detalle_Stock
ON Detalle_Venta
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- calcular el cambio neto de stock por producto
    -- las cantidades nuevas se restan y las anteriores se devuelven
    ;WITH Movimientos AS (
        SELECT ID_Medicamento, -CAST(Cantidad AS BIGINT) AS Cambio FROM inserted
        UNION ALL
        SELECT ID_Medicamento, CAST(Cantidad AS BIGINT) AS Cambio FROM deleted
    ), Cambios AS (
        SELECT ID_Medicamento, SUM(Cambio) AS Cambio
        FROM Movimientos
        GROUP BY ID_Medicamento
    )
    UPDATE Medicamentos
    SET Stock = Medicamentos.Stock + Cambios.Cambio
    FROM Medicamentos
    INNER JOIN Cambios ON Medicamentos.ID_Medicamento = Cambios.ID_Medicamento;

    -- el CHECK CK_Medicamentos_Stock impide que el stock quede negativo
    -- y si pasa, SQL Server rechaza la operacion del trigger
END;
GO

-- se revierte aqui para no modificar los datos originales
SELECT * FROM vw_Total_Ventas;
GO
BEGIN TRAN;
    EXEC sp_ActualizarPrecio @ID_Medicamento = 1, @NuevoPrecio = 130;
    SELECT ID_Medicamento, Precio FROM Medicamentos WHERE ID_Medicamento = 1;
ROLLBACK;
GO

-- dos filas del mismo producto en ventas diferentes
-- el stock del producto 1 debe disminuir en 5 y luego volver a su valor inicial
BEGIN TRAN;
    SELECT ID_Medicamento, Stock FROM Medicamentos WHERE ID_Medicamento = 1;
    INSERT INTO Detalle_Venta (ID_Venta, ID_Medicamento, Cantidad, Precio_Unitario)
    VALUES (2,1,2,120),(3,1,3,120);
    SELECT ID_Medicamento, Stock FROM Medicamentos WHERE ID_Medicamento = 1;
ROLLBACK;
GO