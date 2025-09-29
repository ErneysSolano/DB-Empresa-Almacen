/*****************************************/
/** echa creacion      30.08.2025      ***/
/**  nombre     Erneys Solano          ***/
/*****************************************/
/***      Aclaracion                    **/
/*** este este scrip se hace con la     **/
/*** intencion de solo practica         **/
/*****************************************/
/***      objetivo                      **/
/**** se altera el procedimiento alamcenado
RegistrarEmpresa y se procede a colocarsele 
una funcion que cree usuario y contraseña
asi mismo alterar la tabla y aghregarle los
campos a la tabla TblEmpresa*/
/*****************************************/
/***    edicion  procedimiento y tabala */
/**     fecha c     30.08.2025          */ 
/**    nombr    Erneys Solano           */
/* Se cambia el tipo de dato de el campo 
telefono y se coloca varchar y se latera
el procedimiento nuevamente             */

use DBAlmacen
GO



Alter table TblEmpresa
Alter Column telefono varchar (12)

go

ALTER PROCEDURE RegistrarEmpresa
@nit bigint,
@nombre varchar (20),
@dependencias int ,/* numero de dependencias registradas*/
@telefono varchar (12),
@direccion varchar (30),
@Usuarrio varchar (20)

AS
BEGIN
  
  SET NOCOUNT ON;
   
   Declare @Contrasena varchar (50) = '';

   ;WITH Digits AS (
         SELECT CHAR(ABS(CHECKSUM(NEWID())) % 10 + 48) AS ch 
         UNION ALL 
         SELECT CHAR(ABS(CHECKSUM(NEWID())) % 26 + 65 )
         UNION ALL 
         SELECT CHAR(ABS(CHECKSUM(NEWID())) % 26 + 97 )

    ) /**FIN AS*/
    SELECT TOP 10 @Contrasena =  @Contrasena + c1.ch
    FROM Digits c1 CROSS JOIN Digits c2
    ORDER BY NEWID();



  INSERT INTO TblEmpresa(nit, Nombre,Dependencias,Telefono,Direccion,Usuario,Contraseña)
                  values(@nit,@nombre,@dependencias,@telefono,@direccion,@Usuarrio,@Contrasena)


  end
  GO

  /* ALTER TABLE TblEmpresa
ADD Usuario varchar (20),
    Contraseña varchar (20)
GO*/