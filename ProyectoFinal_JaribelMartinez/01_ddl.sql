CREATE DATABASE Farmacia;
GO

USE Farmacia;
GO

-- datos de clientes
CREATE TABLE Clientes (
    ID_Cliente INT IDENTITY(1,1) CONSTRAINT PK_Clientes PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Telefono NVARCHAR(20) NOT NULL
);
GO

-- datos de los empleados
CREATE TABLE Empleados (
    ID_Empleado INT IDENTITY(1,1) CONSTRAINT PK_Empleados PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Cargo NVARCHAR(60) NOT NULL
);
GO

-- categorias 
CREATE TABLE Categorias (
    ID_Categoria INT IDENTITY(1,1) CONSTRAINT PK_Categorias PRIMARY KEY,
    Nombre NVARCHAR(60) NOT NULL CONSTRAINT UQ_Categorias_Nombre UNIQUE
);
GO

-- proveedores que suministran 
CREATE TABLE Proveedores (
    ID_Proveedor INT IDENTITY(1,1) CONSTRAINT PK_Proveedores PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Telefono NVARCHAR(20) NOT NULL
);
GO

-- cada producto pertenece a una categoria y tiene su proveedor
CREATE TABLE Medicamentos (
    ID_Medicamento INT IDENTITY(1,1) CONSTRAINT PK_Medicamentos PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    ID_Categoria INT NOT NULL,
    ID_Proveedor INT NOT NULL,
    Precio DECIMAL(10,2) NOT NULL CONSTRAINT CK_Medicamentos_Precio CHECK (Precio > 0),

    -- los check evitan precios invalidos y existencias negativas
    Stock INT NOT NULL CONSTRAINT DF_Medicamentos_Stock DEFAULT 0
        CONSTRAINT CK_Medicamentos_Stock CHECK (Stock >= 0),
    CONSTRAINT FK_Medicamentos_Categorias FOREIGN KEY (ID_Categoria) REFERENCES Categorias(ID_Categoria),
    CONSTRAINT FK_Medicamentos_Proveedores FOREIGN KEY (ID_Proveedor) REFERENCES Proveedores(ID_Proveedor)
);
GO

-- la relacion de la venta y el cliente
CREATE TABLE Ventas (
    ID_Venta INT IDENTITY(1,1) CONSTRAINT PK_Ventas PRIMARY KEY,
    ID_Cliente INT NOT NULL,
    ID_Empleado INT NOT NULL,
    Fecha DATE NOT NULL CONSTRAINT DF_Ventas_Fecha DEFAULT GETDATE(),
    CONSTRAINT FK_Ventas_Clientes FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente),
    CONSTRAINT FK_Ventas_Empleados FOREIGN KEY (ID_Empleado) REFERENCES Empleados(ID_Empleado)
);
GO

-- tabla intermedia que resuelve la relacion muchos a muchos
-- la clave compuesta evita repetir un medicamento en la misma venta
-- el precio unitario conserva el precio que tenia al momento de venderse
CREATE TABLE Detalle_Venta (
    ID_Venta INT NOT NULL,
    ID_Medicamento INT NOT NULL,
    Cantidad INT NOT NULL CONSTRAINT CK_Detalle_Cantidad CHECK (Cantidad > 0),
    Precio_Unitario DECIMAL(10,2) NOT NULL CONSTRAINT CK_Detalle_Precio CHECK (Precio_Unitario > 0),
    CONSTRAINT PK_Detalle_Venta PRIMARY KEY (ID_Venta, ID_Medicamento),
    CONSTRAINT FK_Detalle_Ventas FOREIGN KEY (ID_Venta) REFERENCES Ventas(ID_Venta),
    CONSTRAINT FK_Detalle_Medicamentos FOREIGN KEY (ID_Medicamento) REFERENCES Medicamentos(ID_Medicamento)
);
GO

-- indices para facilitar las consultas por cliente y medicamento
CREATE INDEX IX_Ventas_Cliente ON Ventas(ID_Cliente);
CREATE INDEX IX_Detalle_Medicamento ON Detalle_Venta(ID_Medicamento);
GO