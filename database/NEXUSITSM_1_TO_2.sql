SET XACT_ABORT ON;
SET NOCOUNT ON;
IF DB_NAME() NOT IN (N'itsm_helpdesk',N'itsm_helpdesk_v2_test') THROW 51000, 'Base no autorizada', 1;
IF OBJECT_ID('dbo.usuarios','U') IS NULL OR OBJECT_ID('dbo.tickets','U') IS NULL OR OBJECT_ID('dbo.roles','U') IS NULL THROW 51001, 'Esquema incompatible', 1;
BEGIN TRY
BEGIN TRAN;
IF OBJECT_ID('dbo.departamentos','U') IS NULL CREATE TABLE dbo.departamentos(id_departamento int IDENTITY PRIMARY KEY,nombre nvarchar(120) NOT NULL UNIQUE,activo bit NOT NULL DEFAULT 1);
IF OBJECT_ID('dbo.equipos','U') IS NULL CREATE TABLE dbo.equipos(id_equipo int IDENTITY PRIMARY KEY,id_departamento int NOT NULL REFERENCES dbo.departamentos(id_departamento),nombre nvarchar(120) NOT NULL,activo bit NOT NULL DEFAULT 1, UNIQUE(id_departamento,nombre));
IF OBJECT_ID('dbo.equipo_agentes','U') IS NULL CREATE TABLE dbo.equipo_agentes(id_equipo int NOT NULL REFERENCES dbo.equipos(id_equipo),id_usuario int NOT NULL REFERENCES dbo.usuarios(id_usuario),PRIMARY KEY(id_equipo,id_usuario));
IF OBJECT_ID('dbo.esquema_versiones','U') IS NULL CREATE TABLE dbo.esquema_versiones(version nvarchar(40) PRIMARY KEY,fecha datetime2 NOT NULL DEFAULT SYSDATETIME());
IF NOT EXISTS(SELECT 1 FROM dbo.esquema_versiones WHERE version=N'2.0-preview') INSERT dbo.esquema_versiones(version) VALUES(N'2.0-preview');

IF OBJECT_ID('dbo.kb_articulos','U') IS NULL CREATE TABLE dbo.kb_articulos(id int IDENTITY PRIMARY KEY,titulo nvarchar(180) NOT NULL,contenido nvarchar(max) NOT NULL,autor int NOT NULL REFERENCES dbo.usuarios(id_usuario),publicado bit NOT NULL DEFAULT 0,fecha datetime2 NOT NULL DEFAULT SYSDATETIME());
IF OBJECT_ID('dbo.workflows','U') IS NULL CREATE TABLE dbo.workflows(id int IDENTITY PRIMARY KEY,nombre nvarchar(120) NOT NULL,prioridad nvarchar(20) NOT NULL,id_equipo int NOT NULL REFERENCES dbo.equipos(id_equipo),activo bit NOT NULL DEFAULT 1);
IF OBJECT_ID('dbo.formulario_campos','U') IS NULL CREATE TABLE dbo.formulario_campos(id int IDENTITY PRIMARY KEY,etiqueta nvarchar(120) NOT NULL,tipo nvarchar(15) NOT NULL CHECK(tipo IN ('texto','numero','fecha')),obligatorio bit NOT NULL DEFAULT 0,activo bit NOT NULL DEFAULT 1);
IF OBJECT_ID('dbo.ticket_campos_valores','U') IS NULL CREATE TABLE dbo.ticket_campos_valores(id_ticket int NOT NULL REFERENCES dbo.tickets(id_ticket),id_campo int NOT NULL REFERENCES dbo.formulario_campos(id),etiqueta nvarchar(120) NOT NULL,valor nvarchar(1000) NOT NULL,PRIMARY KEY(id_ticket,id_campo));
IF NOT EXISTS(SELECT 1 FROM dbo.esquema_versiones WHERE version=N'2.0-beta') INSERT dbo.esquema_versiones(version) VALUES(N'2.0-beta');


IF OBJECT_ID('dbo.servicios','U') IS NULL CREATE TABLE dbo.servicios(id int IDENTITY PRIMARY KEY,nombre nvarchar(120) NOT NULL UNIQUE,id_categoria int NOT NULL REFERENCES dbo.categorias(id_categoria),activo bit NOT NULL DEFAULT 1);
IF COL_LENGTH('dbo.formulario_campos','id_servicio') IS NULL ALTER TABLE dbo.formulario_campos ADD id_servicio int NULL REFERENCES dbo.servicios(id);
IF COL_LENGTH('dbo.tickets','id_servicio') IS NULL ALTER TABLE dbo.tickets ADD id_servicio int NULL REFERENCES dbo.servicios(id);
IF OBJECT_ID('dbo.kb_versiones','U') IS NULL CREATE TABLE dbo.kb_versiones(id bigint IDENTITY PRIMARY KEY,id_articulo int NOT NULL REFERENCES dbo.kb_articulos(id),titulo nvarchar(180) NOT NULL,contenido nvarchar(max) NOT NULL,publicado bit NOT NULL,editor int NOT NULL REFERENCES dbo.usuarios(id_usuario),fecha datetime2 NOT NULL DEFAULT SYSDATETIME());
IF OBJECT_ID('dbo.workflow_condiciones','U') IS NULL CREATE TABLE dbo.workflow_condiciones(id int IDENTITY PRIMARY KEY,id_regla int NOT NULL REFERENCES dbo.workflows(id),campo nvarchar(20) NOT NULL CHECK(campo IN ('tipo','oficina','categoria','servicio','nivel')),valor nvarchar(100) NOT NULL);
IF OBJECT_ID('dbo.workflow_acciones','U') IS NULL CREATE TABLE dbo.workflow_acciones(id int IDENTITY PRIMARY KEY,id_regla int NOT NULL REFERENCES dbo.workflows(id),accion nvarchar(20) NOT NULL CHECK(accion IN ('NOTIFICAR','NOTA')),valor nvarchar(500) NOT NULL);
IF OBJECT_ID('dbo.workflow_ejecuciones','U') IS NULL CREATE TABLE dbo.workflow_ejecuciones(id_ticket int NOT NULL REFERENCES dbo.tickets(id_ticket),id_regla int NOT NULL REFERENCES dbo.workflows(id),fecha datetime2 NOT NULL DEFAULT SYSDATETIME(),PRIMARY KEY(id_ticket,id_regla));
IF OBJECT_ID('dbo.ticket_sla_snapshot','U') IS NULL CREATE TABLE dbo.ticket_sla_snapshot(id_ticket int PRIMARY KEY REFERENCES dbo.tickets(id_ticket),id_sla int NOT NULL REFERENCES dbo.sla_politicas(id_sla),id_calendario int NOT NULL REFERENCES dbo.calendarios(id_calendario),respuesta_min int NOT NULL,resolucion_min int NOT NULL,permite_pausa bit NOT NULL,porcentaje_alerta int NOT NULL,fecha datetime2 NOT NULL DEFAULT SYSDATETIME());
IF OBJECT_ID('dbo.sla_alertas','U') IS NULL CREATE TABLE dbo.sla_alertas(id_ticket int NOT NULL REFERENCES dbo.tickets(id_ticket),objetivo varchar(12) NOT NULL,umbral int NOT NULL,fecha datetime2 NOT NULL DEFAULT SYSDATETIME(),PRIMARY KEY(id_ticket,objetivo,umbral));
IF NOT EXISTS(SELECT 1 FROM dbo.esquema_versiones WHERE version=N'2.0-rc1') INSERT dbo.esquema_versiones(version) VALUES(N'2.0-rc1');

ALTER TABLE dbo.ticket_escalamientos ALTER COLUMN id_usuario_ejecutor int NULL;
IF COL_LENGTH('dbo.workflows','evento') IS NULL ALTER TABLE dbo.workflows ADD evento varchar(25) NOT NULL DEFAULT 'CREACION';
IF OBJECT_ID('dbo.sla_calendario_versiones','U') IS NULL CREATE TABLE dbo.sla_calendario_versiones(id bigint IDENTITY PRIMARY KEY,id_calendario int NOT NULL REFERENCES dbo.calendarios(id_calendario),contenido nvarchar(max) NOT NULL,fecha datetime2 NOT NULL DEFAULT SYSDATETIME());
IF OBJECT_ID('dbo.ticket_calendario_version','U') IS NULL CREATE TABLE dbo.ticket_calendario_version(id_ticket int PRIMARY KEY REFERENCES dbo.tickets(id_ticket),id_version bigint NOT NULL REFERENCES dbo.sla_calendario_versiones(id));
IF OBJECT_ID('dbo.workflow_eventos','U') IS NULL CREATE TABLE dbo.workflow_eventos(id bigint IDENTITY PRIMARY KEY,id_ticket int NOT NULL REFERENCES dbo.tickets(id_ticket),evento varchar(25) NOT NULL,fecha datetime2 NOT NULL DEFAULT SYSDATETIME(),procesado bit NOT NULL DEFAULT 0);
IF OBJECT_ID('dbo.workflow_evento_ejecuciones','U') IS NULL CREATE TABLE dbo.workflow_evento_ejecuciones(id_evento bigint NOT NULL REFERENCES dbo.workflow_eventos(id),id_regla int NOT NULL REFERENCES dbo.workflows(id),PRIMARY KEY(id_evento,id_regla));
IF NOT EXISTS(SELECT 1 FROM dbo.esquema_versiones WHERE version='2.0-rc2') INSERT dbo.esquema_versiones(version) VALUES('2.0-rc2');

COMMIT;
END TRY
BEGIN CATCH
IF @@TRANCOUNT>0 ROLLBACK;
THROW;
END CATCH;
