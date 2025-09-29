use DBErrores
go


use DBAlmacen
go
drop procedure dbo.sp_registrar_colab

select *  from TblErrores

select * from DBAlmacen..TblTipoDocumento
select * from DBAlmacen..tblDependencias
select * from DBAlmacen..TblEmpresa
select * from DBAlmacen..TblCargo
select * from DBAlmacen..TblEstado

select * from TblColaborador

alter table DBAlmacen..TblColaborador
alter column Telefono bigint

insert into DBAlmacen..tblDependencias(CodDep,Nombre,Telefono,Direccion,fk_NitAlmacen)
         values(1001,'PuntMercado Chapinero',6031245, 'Carrrera #78',12785584)


USE DBAlmacen;
GO
DROP PROCEDURE IF EXISTS dbo.sp_registrar_colab;
GO

USE DBAlmacen;
GO
EXEC sp_helptext 'dbo.sp_registrar_colab';


------ejecuciones---
use DBAlmacen
go
exec dbo.sp_registrar_colab
@tipoDoc =1,
@numeroDoc = 1007636,
@nombres = 'Ernys David',
@apellidos = 'Solano Cortes',
@fechaNac = '2001-04-12',
@telefono = 3217227895,
@correo = 'SAMU@GMAIL.COM',
@direccion = 'carrera 5 d este 98',
@codDep = 1001,
@nitEmpresa = 12785584,
@tipoCargo = 1100

use DBAlmacen
go
-- Relación entre Colaborador y Dependencias
ALTER TABLE TblColaborador
ADD CONSTRAINT FK_Colaborador_Dependencia
FOREIGN KEY (CodigoDependencia)
REFERENCES tblDependencias(CodDep);

-- Relación entre Colaborador y Empresa
ALTER TABLE TblColaborador
ADD CONSTRAINT FK_Colaborador_Empresa
FOREIGN KEY (nitEmpresa)
REFERENCES TblEmpresa(nit);