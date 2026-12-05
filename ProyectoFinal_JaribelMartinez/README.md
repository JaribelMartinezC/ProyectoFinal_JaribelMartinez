Base de datos de una farmacia

Descripcion del negocio

Este proyecto consiste en una base de datos para una farmacia que permite gestionar clientes, empleados, proveedores, medicamentos, categorias y ventas. Tambien permite llevar el control del stock y los precios de los productos.

La base de datos cuenta con 7 tablas y esta normalizada hasta la tercera forma normal (3FN). Se utiliza la tabla Detalle_Venta para resolver la relacion de muchos a muchos entre Ventas y Medicamentos.

Orden de ejecucion de los scripts

1. 01_ddl.sql: crea la base de datos, las tablas, restricciones e indices.
2. 02_datos.sql: inserta los registros en cada tabla, comenzando por las tablas padres.
3. 03_consultas.sql: contiene las consultas con JOIN, agregaciones y subconsultas.
4. 04_objetos.sql: crea una vista, un procedimiento almacenado con validaciones y un trigger para controlar el stock.

Diagrama entidad relacion

El archivo der.png contiene el diagrama de la base de datos, donde se representan las entidades, sus atributos y las relaciones entre ellas.
