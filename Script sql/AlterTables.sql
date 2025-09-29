use DBAlmacen
go



/*alter table TblEmpresa
Drop constraint PK__TblEmpre__DF97D0E5DB8A444F*/

/*alter table TblEmpresa
alter column nit Bigint not null;
go

alter table TblColaborador
alter column nitEmpresa Bigint not null;
go

alter table tblDependencias
alter column fk_NitAlmacen Bigint not null;
go
*/


alter table TblDependencias
add constraint fk_NitAlmacen foreign key (nit) references TblEmpresa(nit)

/*
alter table TblColaborador
add constraint CodigoDependencia foreign key (CodDep) references tblDependencias (CodDep)


alter table TblColaborador
add constraint nitEmpresa foreign key (nit) references TblEmpresa (nit)


*/






