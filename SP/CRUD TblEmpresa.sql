/*****************************************/
/**  fecha creacion      31.08.2025    ***/
/**  nombre     Erneys Solano          ***/
/*****************************************/
/***      Aclaracion                    **/
/*** este este scrip se hace con la     **/
/*** intencion de solo practica         **/
/*****************************************/
/***      objetivo                      **/
/*** creacion de procedimiento almacenado
para CRUD de la tabla empesas TBL empresa*/
/*****************************************/

use DBAlmacen
GO

create procedure RegistrarEmpresa
@nit int,
@nombre varchar (20),
@dependencias int ,/* numero de dependencias registradas*/
@telefono int,
@direccion varchar (30)
AS
BEGIN
  
  SET NOCOUNT ON;

  INSERT INTO TblEmpresa(nit, Nombre,Dependencias,Telefono,Direccion)
                  values(@nit,@nombre,@dependencias,@telefono,@direccion)

  end
  GO
  /*
  *
  *
  /***buscar*/
  *
  */
create procedure BuscarEmpresa
@nit int
AS BEGIN
 SET NOCOUNT ON;
 
 select Nombre,Dependencias,Telefono,Direccion from TblEmpresa where nit = @nit
 END
 GO
   /*
  *
  *
  /***Actualizar*/
  *
  */
  create procedure ActualizarEmpresa
  @nit int,
  @nombre varchar (20),
  @dependencias int ,/* numero de dependencias registradas*/
  @telefono int,
  @direccion varchar (30)
  
AS 
BEGIN
   SET NOCOUNT ON;
   UPDATE TblEmpresa 
   SET    Nombre        = @nombre,
          Dependencias  = @dependencias,
          Telefono      = @telefono,
          Direccion     = @direccion
   WHERE  nit           = @nit
   
END
GO
  /*
  *
  *
  /***Actualizar*/
  *
  */
  CREATE PROCEDURE EliminarEmpresa
  @nit int
AS 
BEGIN
  DELETE FROM TblEmpresa WHERE nit = @nit

END
GO


