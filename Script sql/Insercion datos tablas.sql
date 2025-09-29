/*****************************************/
/**  fecha creacion      31.08.2025    ***/
/**  nombre     Erneys Solano          ***/
/*****************************************/
/***      Aclaracion                    **/
/*** este este scrip se hace con la     **/
/*** intencion de solo practica         **/
/*****************************************/
/***      objetivo                      **/
/*** Insercion de informacion para puestos,
Tipode identacion estado y etc           */
/*****************************************/






use DBAlmacen
go

insert into TblEstado(IdEstado,Estado)values(0101,'Activo'),(0102,'retirado')

insert into  TblCargo(Codcargo,nombre)values (1100,'Cajer@ Junior'),(1101,'Cajer@ Senior'),(1102,'Supervisor'),(1103,'Coordinador'),(1104,'Jefe de Tienda'),
                                             (1201,'Surtidor Junior') ,(1202,'Surtidor Senior') 
                                             
insert into TblTipoDocumento(tipoDoc) values ('CC'),('CE'),('PST'),('PT') /*PT -> Permiso de tarabajo*/


