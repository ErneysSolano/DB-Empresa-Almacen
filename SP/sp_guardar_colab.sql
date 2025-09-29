/**----------------------------------------**
     Fecha: 28.09.2025
     Autor: Erneys Solano
     Func : sp_registrar_colab
---------------------------------------------
          funcion del SP
     ** Realizar registro del ingreso
     del colaborador a la empresa **
------------------------------------------**/
use DBAlmacen
go

IF OBJECT_ID('DBAlmacen..dbo.sp_registrar_colab', 'p') IS NOT NULL
   DROP PROCEDURE dbo.sp_registrar_colab
GO

create procedure dbo.sp_registrar_colab
@tipoDoc int,
@numeroDoc int,
@nombres varchar(30),
@apellidos varchar(30),
@fechaNac date,
@telefono bigint,
@correo varchar(30),
@direccion varchar(40),
@codDep int,
@nitEmpresa bigint,
@tipoCargo int
AS
BEGIN

  BEGIN TRY ----empieza bloque de validacion de errores
     DECLARE @codColab int
     DECLARE @usuario varchar(15)
     DECLARE @primerApellido varchar(50)
     DECLARE @edad int
     SET @codColab = RIGHT('000000' + CAST(ABS(CHECKSUM(NEWID())) % 1000000 AS VARCHAR(6)), 6);---generacion codigo unico colaborador

     ----creacion de usuario----
     -- Obtener solo el primer apellido (todo antes del primer espacio)--
     SET @primerApellido = CASE
                      WHEN CHARINDEX(' ',@apellidos) > 0
                      THEN LEFT(@apellidos,CHARINDEX(' ',@apellidos) -1)
                      ELSE @apellidos
                      END;
     -- Crear el nombre de usuario (2 primeras letras del nombre + primer apellido)
     SET @usuario = LEFT(@nombres,2) + @primerApellido;

     SET @edad  =  DATEDIFF(YEAR,@fechaNac,GETDATE());

     IF(MONTH(@fechaNac) > MONTH(GETDATE()))
        OR (MONTH(@fechaNac) = MONTH(GETDATE()) AND DAY (@fechaNac) > DAY(GETDATE()))
         BEGIN 
           SET @edad = @edad - 1;
         END;
       



     INSERT INTO TblColaborador(CodColaborador,TipoDocumento,NumeroDocumento,Nombres,Apellidos,FechaNacimiento,edad,Telefono,Correo,Direccion,Usuario,CodigoDependencia,
                           nitEmpresa,TipoCargo,Fechaingreso,estado) 
           VALUES(@codColab,@tipoDoc,@numeroDoc,@nombres,@apellidos,@fechaNac,@edad,@telefono,@correo,@direccion,@usuario,@codDep,@nitEmpresa,@tipoCargo,GETDATE(),101)


     SELECT 
       e.codigoError,
       e.descripcion
     FROM DBErrores..TblErrores e
     WHERE e.codigoError = 947511;

END TRY ---- Fin bloque validacion

BEGIN CATCH -- bloque de capturar error
    DECLARE @ErrorMensaje VARCHAR(40) = ERROR_MESSAGE();
    SELECT
       e.codigoError,
       e.descripcion + ' : ' + @ErrorMensaje AS  descripcion
       FROM DBErrores..TblErrores e
       WHERE e.codigoError = 372882;

END CATCH

END;
GO
