/*****************************************/
/** echa creacion      30.08.2025      ***/
/** nombre      Erneys Solano         ***/
/*****************************************/
/***      Aclaracion                    **/
/*** este este scrip se hace con la     **/
/*** intencion de solo practica         **/
/*****************************************/
/***      objetivo                      **/
/*** Practica de simulacion de regsitro **/
/*** de cajeros y creacion de horarios  **/
/*** y control de horas laboradas asi   **/
/*** como creacion de usuario           **/
/*****************************************/
/**        Logiaca                      **/
/** creacion tablas y conexiones        **/

use  DBAlmacen
go

/***crecacion tablas*/

create table TblEmpresa(
nit int  primary key not null,
Nombre varchar (20) not null,
Dependencias int  not null,
Telefono int not null,
Direccion varchar (30) not null
)

create table tblDependencias(
CodDep int primary key not null,
Nombre varchar (30) not null,
Telefono int not null,
Direccion varchar (30) not null,
fk_NitAlmacen int not null,
foreign key (fk_NitAlmacen) references TblEmpresa(nit),
)


create table TblTipoDocumento(
idTipoDoC int identity (1,1) primary key,
tipoDoc varchar (15)
)

create table TblCargo(
Codcargo int primary key not null,
nombre varchar (15) not null
)

create table TblEstado(
IdEstado int primary key not null,
Estado varchar (10)
)

create table TblColaborador(
CodColaborador int null,
TipoDocumento int not null,
NumeroDocumento int primary key not null,
Nombres varchar (30) not null,
Apellidos varchar (30) not null,
FechaNacimiento date not null,
edad int null,
Telefono int not null,
Correo varchar (30) not null,
Direccion varchar (40) not null,
Usuario varchar(15) null,
CodigoDependencia int not null,
nitEmpresa int not null,
TipoCargo int not null,
Fechaingreso datetime not null,
FechaSalida datetime null,
estado int not null
foreign key (TipoDocumento) references TblTipoDocumento(idTipoDoC),
foreign key (CodigoDependencia) references tblDependencias(CodDep),
foreign key (nitEmpresa) references TblEmpresa(nit),
foreign key (TipoCargo) references TblCargo(Codcargo),
foreign key (TipoCargo) references TblEstado(IdEstado)
)





/****IF OBJECT_ID('dbo.MiTabla', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.MiTabla (
        Id INT PRIMARY KEY,
        Nombre NVARCHAR(100),
        FechaCreacion DATETIME DEFAULT GETDATE()
    );
END

IF NOT EXISTS (
    SELECT 1
    FROM INFORMATION_SCHEMA.TABLES
    WHERE TABLE_SCHEMA = 'dbo'
      AND TABLE_NAME = 'MiTabla'
)
BEGIN
    CREATE TABLE dbo.MiTabla (
        Id INT PRIMARY KEY,
        Nombre NVARCHAR(100),
        FechaCreacion DATETIME DEFAULT GETDATE()
    );
END **/