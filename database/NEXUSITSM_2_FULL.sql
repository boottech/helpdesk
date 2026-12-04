USE master;
IF DB_ID(N'itsm_helpdesk_v2_test') IS NOT NULL THROW 51000, 'Base ya existe', 1;
CREATE DATABASE itsm_helpdesk_v2_test;
BEGIN TRY
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[auditoria_global] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[auditoria_global](
	[id_auditoria] [bigint] IDENTITY(1,1) NOT NULL,
	[id_usuario] [int] NULL,
	[entidad] [nvarchar](60) NOT NULL,
	[id_registro] [nvarchar](40) NOT NULL,
	[accion] [nvarchar](60) NOT NULL,
	[detalle] [nvarchar](max) NULL,
	[ip_origen] [nvarchar](60) NULL,
	[fecha_evento] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_auditoria] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[calendario_feriados] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[calendario_feriados](
	[id_feriado] [int] IDENTITY(1,1) NOT NULL,
	[id_calendario] [int] NOT NULL,
	[fecha] [date] NOT NULL,
	[descripcion] [nvarchar](120) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_feriado] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[calendario_horarios] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[calendario_horarios](
	[id_horario] [int] IDENTITY(1,1) NOT NULL,
	[id_calendario] [int] NOT NULL,
	[dia_semana] [int] NOT NULL,
	[hora_inicio] [time](7) NOT NULL,
	[hora_fin] [time](7) NOT NULL,
	[es_laboral] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_horario] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[calendarios] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[calendarios](
	[id_calendario] [int] IDENTITY(1,1) NOT NULL,
	[nombre] [nvarchar](100) NOT NULL,
	[descripcion] [nvarchar](255) NULL,
	[es_default] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_calendario] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[categorias] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[categorias](
	[id_categoria] [int] IDENTITY(1,1) NOT NULL,
	[id_padre] [int] NULL,
	[nombre] [nvarchar](100) NOT NULL,
	[descripcion] [nvarchar](255) NULL,
	[id_nivel_default] [int] NULL,
	[activo] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_categoria] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[configuracion_sistema] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[configuracion_sistema](
	[clave] [nvarchar](80) NOT NULL,
	[valor] [nvarchar](500) NOT NULL,
	[descripcion] [nvarchar](255) NULL,
PRIMARY KEY CLUSTERED 
(
	[clave] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[niveles_atencion] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[niveles_atencion](
	[id_nivel] [int] IDENTITY(1,1) NOT NULL,
	[codigo] [nvarchar](10) NOT NULL,
	[nombre] [nvarchar](80) NOT NULL,
	[descripcion] [nvarchar](255) NULL,
	[orden_escalamiento] [int] NOT NULL,
	[activo] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_nivel] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[codigo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[notificaciones] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[notificaciones](
	[id_notificacion] [int] IDENTITY(1,1) NOT NULL,
	[id_usuario_destino] [int] NOT NULL,
	[id_ticket] [int] NULL,
	[titulo] [nvarchar](140) NOT NULL,
	[mensaje] [nvarchar](350) NOT NULL,
	[leida] [bit] NOT NULL,
	[fecha_creacion] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_notificacion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[oficinas] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[oficinas](
	[id_oficina] [int] IDENTITY(1,1) NOT NULL,
	[id_padre] [int] NULL,
	[codigo] [nvarchar](30) NOT NULL,
	[nombre] [nvarchar](120) NOT NULL,
	[tipo_unidad] [nvarchar](50) NOT NULL,
	[ubicacion_fisica] [nvarchar](180) NULL,
	[activo] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_oficina] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[codigo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[permisos] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[permisos](
	[id_permiso] [int] IDENTITY(1,1) NOT NULL,
	[codigo] [nvarchar](60) NOT NULL,
	[modulo] [nvarchar](50) NOT NULL,
	[descripcion] [nvarchar](200) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_permiso] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[codigo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[plantillas_respuesta] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[plantillas_respuesta](
	[id_plantilla] [int] IDENTITY(1,1) NOT NULL,
	[titulo] [nvarchar](120) NOT NULL,
	[contenido] [nvarchar](max) NOT NULL,
	[activo] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_plantilla] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[rol_permisos] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[rol_permisos](
	[id_rol] [int] NOT NULL,
	[id_permiso] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_rol] ASC,
	[id_permiso] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[roles] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[roles](
	[id_rol] [int] IDENTITY(1,1) NOT NULL,
	[nombre] [nvarchar](80) NOT NULL,
	[descripcion] [nvarchar](255) NULL,
	[es_sistema] [bit] NOT NULL,
	[activo] [bit] NOT NULL,
	[fecha_creacion] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_rol] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[nombre] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[sesiones_actividad] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[sesiones_actividad](
	[id_sesion] [int] IDENTITY(1,1) NOT NULL,
	[id_usuario] [int] NOT NULL,
	[accion] [nvarchar](80) NOT NULL,
	[ip_origen] [nvarchar](60) NULL,
	[user_agent] [nvarchar](255) NULL,
	[fecha_evento] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_sesion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[sla_politicas] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[sla_politicas](
	[id_sla] [int] IDENTITY(1,1) NOT NULL,
	[nombre] [nvarchar](100) NOT NULL,
	[prioridad] [nvarchar](20) NOT NULL,
	[id_categoria] [int] NULL,
	[id_oficina] [int] NULL,
	[tipo_ticket] [nvarchar](20) NULL,
	[tiempo_respuesta_min] [int] NOT NULL,
	[tiempo_resolucion_min] [int] NOT NULL,
	[porcentaje_alerta] [int] NOT NULL,
	[permite_pausa] [bit] NOT NULL,
	[id_calendario] [int] NOT NULL,
	[activo] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_sla] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[tecnicos_perfil] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[tecnicos_perfil](
	[id_tecnico_perfil] [int] IDENTITY(1,1) NOT NULL,
	[id_usuario] [int] NOT NULL,
	[id_nivel] [int] NOT NULL,
	[especialidad] [nvarchar](150) NOT NULL,
	[estado_disponibilidad] [nvarchar](20) NOT NULL,
	[max_tickets_simultaneos] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_tecnico_perfil] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[id_usuario] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[ticket_adjuntos] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[ticket_adjuntos](
	[id_adjunto] [int] IDENTITY(1,1) NOT NULL,
	[id_ticket] [int] NOT NULL,
	[id_usuario] [int] NOT NULL,
	[nombre_original] [nvarchar](200) NOT NULL,
	[nombre_guardado] [nvarchar](200) NOT NULL,
	[tipo_mime] [nvarchar](100) NOT NULL,
	[tamano_bytes] [bigint] NOT NULL,
	[fecha_subida] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_adjunto] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[ticket_escalamientos] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[ticket_escalamientos](
	[id_escalamiento] [int] IDENTITY(1,1) NOT NULL,
	[id_ticket] [int] NOT NULL,
	[id_nivel_origen] [int] NOT NULL,
	[id_nivel_destino] [int] NOT NULL,
	[id_tecnico_origen] [int] NULL,
	[id_tecnico_destino] [int] NULL,
	[id_usuario_ejecutor] [int] NOT NULL,
	[motivo] [nvarchar](max) NOT NULL,
	[minutos_en_nivel_origen] [int] NOT NULL,
	[fecha_escalamiento] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_escalamiento] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[ticket_interacciones] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[ticket_interacciones](
	[id_interaccion] [int] IDENTITY(1,1) NOT NULL,
	[id_ticket] [int] NOT NULL,
	[id_usuario] [int] NOT NULL,
	[tipo_interaccion] [nvarchar](30) NOT NULL,
	[mensaje] [nvarchar](max) NOT NULL,
	[es_privado] [bit] NOT NULL,
	[fecha_registro] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_interaccion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[ticket_sla_pausas] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[ticket_sla_pausas](
	[id_pausa] [int] IDENTITY(1,1) NOT NULL,
	[id_ticket] [int] NOT NULL,
	[id_usuario] [int] NOT NULL,
	[motivo] [nvarchar](255) NOT NULL,
	[fecha_inicio] [datetime2](7) NOT NULL,
	[fecha_fin] [datetime2](7) NULL,
	[minutos_duracion] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_pausa] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[tickets] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[tickets](
	[id_ticket] [int] IDENTITY(1,1) NOT NULL,
	[codigo_ticket] [nvarchar](25) NOT NULL,
	[titulo] [nvarchar](180) NOT NULL,
	[descripcion] [nvarchar](max) NOT NULL,
	[tipo] [nvarchar](20) NOT NULL,
	[impacto] [nvarchar](20) NOT NULL,
	[urgencia] [nvarchar](20) NOT NULL,
	[prioridad] [nvarchar](20) NOT NULL,
	[estado] [nvarchar](30) NOT NULL,
	[id_solicitante] [int] NOT NULL,
	[id_oficina] [int] NOT NULL,
	[id_categoria] [int] NOT NULL,
	[id_subcategoria] [int] NULL,
	[id_nivel_actual] [int] NOT NULL,
	[id_tecnico_asignado] [int] NULL,
	[id_sla] [int] NOT NULL,
	[fecha_registro] [datetime2](7) NOT NULL,
	[fecha_primera_respuesta] [datetime2](7) NULL,
	[fecha_asignacion] [datetime2](7) NULL,
	[fecha_resolucion] [datetime2](7) NULL,
	[fecha_cierre] [datetime2](7) NULL,
	[fecha_limite_respuesta] [datetime2](7) NOT NULL,
	[fecha_limite_resolucion] [datetime2](7) NOT NULL,
	[minutos_pausados] [int] NOT NULL,
	[sla_pausado] [bit] NOT NULL,
	[solucion_final] [nvarchar](max) NULL,
PRIMARY KEY CLUSTERED 
(
	[id_ticket] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[codigo_ticket] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Table [dbo].[usuarios] Fecha de script: 4/12/2026 10:56:23 ******/
SET ANSI_NULLS ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET QUOTED_IDENTIFIER ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'CREATE TABLE [dbo].[usuarios](
	[id_usuario] [int] IDENTITY(1,1) NOT NULL,
	[id_rol] [int] NOT NULL,
	[id_oficina] [int] NOT NULL,
	[nombres] [nvarchar](100) NOT NULL,
	[apellidos] [nvarchar](100) NOT NULL,
	[username] [nvarchar](60) NOT NULL,
	[email] [nvarchar](120) NOT NULL,
	[telefono] [nvarchar](30) NULL,
	[password_hash] [nvarchar](256) NOT NULL,
	[password_salt] [nvarchar](128) NOT NULL,
	[token_recuperacion] [nvarchar](128) NULL,
	[token_expiracion] [datetime2](7) NULL,
	[activo] [bit] NOT NULL,
	[ultimo_acceso] [datetime2](7) NULL,
	[fecha_creacion] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_usuario] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[username] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Index [IX_Auditoria_Fecha] Fecha de script: 4/12/2026 10:56:24 ******/
CREATE NONCLUSTERED INDEX [IX_Auditoria_Fecha] ON [dbo].[auditoria_global]
(
	[fecha_evento] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Index [IX_Notif_UsuarioLeida] Fecha de script: 4/12/2026 10:56:24 ******/
CREATE NONCLUSTERED INDEX [IX_Notif_UsuarioLeida] ON [dbo].[notificaciones]
(
	[id_usuario_destino] ASC,
	[leida] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET ANSI_PADDING ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Index [IX_Tickets_Estado] Fecha de script: 4/12/2026 10:56:24 ******/
CREATE NONCLUSTERED INDEX [IX_Tickets_Estado] ON [dbo].[tickets]
(
	[estado] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Index [IX_Tickets_FechaRegistro] Fecha de script: 4/12/2026 10:56:24 ******/
CREATE NONCLUSTERED INDEX [IX_Tickets_FechaRegistro] ON [dbo].[tickets]
(
	[fecha_registro] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Index [IX_Tickets_Nivel] Fecha de script: 4/12/2026 10:56:24 ******/
CREATE NONCLUSTERED INDEX [IX_Tickets_Nivel] ON [dbo].[tickets]
(
	[id_nivel_actual] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Index [IX_Tickets_Oficina] Fecha de script: 4/12/2026 10:56:24 ******/
CREATE NONCLUSTERED INDEX [IX_Tickets_Oficina] ON [dbo].[tickets]
(
	[id_oficina] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET ANSI_PADDING ON';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Index [IX_Tickets_Prioridad] Fecha de script: 4/12/2026 10:56:24 ******/
CREATE NONCLUSTERED INDEX [IX_Tickets_Prioridad] ON [dbo].[tickets]
(
	[prioridad] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'/****** Objeto: Index [IX_Tickets_Tecnico] Fecha de script: 4/12/2026 10:56:24 ******/
CREATE NONCLUSTERED INDEX [IX_Tickets_Tecnico] ON [dbo].[tickets]
(
	[id_tecnico_asignado] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[auditoria_global] ADD  DEFAULT (sysdatetime()) FOR [fecha_evento]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[calendario_horarios] ADD  DEFAULT ((1)) FOR [es_laboral]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[calendarios] ADD  DEFAULT ((0)) FOR [es_default]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[categorias] ADD  DEFAULT ((1)) FOR [activo]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[niveles_atencion] ADD  DEFAULT ((1)) FOR [activo]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[notificaciones] ADD  DEFAULT ((0)) FOR [leida]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[notificaciones] ADD  DEFAULT (sysdatetime()) FOR [fecha_creacion]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[oficinas] ADD  DEFAULT ((1)) FOR [activo]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[plantillas_respuesta] ADD  DEFAULT ((1)) FOR [activo]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[roles] ADD  DEFAULT ((0)) FOR [es_sistema]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[roles] ADD  DEFAULT ((1)) FOR [activo]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[roles] ADD  DEFAULT (sysdatetime()) FOR [fecha_creacion]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[sesiones_actividad] ADD  DEFAULT (sysdatetime()) FOR [fecha_evento]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[sla_politicas] ADD  DEFAULT ((80)) FOR [porcentaje_alerta]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[sla_politicas] ADD  DEFAULT ((1)) FOR [permite_pausa]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[sla_politicas] ADD  DEFAULT ((1)) FOR [activo]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tecnicos_perfil] ADD  DEFAULT (''DISPONIBLE'') FOR [estado_disponibilidad]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tecnicos_perfil] ADD  DEFAULT ((8)) FOR [max_tickets_simultaneos]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_adjuntos] ADD  DEFAULT (sysdatetime()) FOR [fecha_subida]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_escalamientos] ADD  DEFAULT ((0)) FOR [minutos_en_nivel_origen]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_escalamientos] ADD  DEFAULT (sysdatetime()) FOR [fecha_escalamiento]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_interacciones] ADD  DEFAULT ((0)) FOR [es_privado]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_interacciones] ADD  DEFAULT (sysdatetime()) FOR [fecha_registro]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_sla_pausas] ADD  DEFAULT (sysdatetime()) FOR [fecha_inicio]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_sla_pausas] ADD  DEFAULT ((0)) FOR [minutos_duracion]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets] ADD  DEFAULT (''NUEVO'') FOR [estado]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets] ADD  DEFAULT (sysdatetime()) FOR [fecha_registro]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets] ADD  DEFAULT ((0)) FOR [minutos_pausados]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets] ADD  DEFAULT ((0)) FOR [sla_pausado]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[usuarios] ADD  DEFAULT ((1)) FOR [activo]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[usuarios] ADD  DEFAULT (sysdatetime()) FOR [fecha_creacion]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[auditoria_global]  WITH CHECK ADD  CONSTRAINT [FK_Auditoria_Usuario] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[usuarios] ([id_usuario])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[auditoria_global] CHECK CONSTRAINT [FK_Auditoria_Usuario]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[calendario_feriados]  WITH CHECK ADD  CONSTRAINT [FK_Feriado_Calendario] FOREIGN KEY([id_calendario])
REFERENCES [dbo].[calendarios] ([id_calendario])
ON DELETE CASCADE';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[calendario_feriados] CHECK CONSTRAINT [FK_Feriado_Calendario]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[calendario_horarios]  WITH CHECK ADD  CONSTRAINT [FK_Horario_Calendario] FOREIGN KEY([id_calendario])
REFERENCES [dbo].[calendarios] ([id_calendario])
ON DELETE CASCADE';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[calendario_horarios] CHECK CONSTRAINT [FK_Horario_Calendario]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[categorias]  WITH CHECK ADD  CONSTRAINT [FK_Categoria_Nivel] FOREIGN KEY([id_nivel_default])
REFERENCES [dbo].[niveles_atencion] ([id_nivel])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[categorias] CHECK CONSTRAINT [FK_Categoria_Nivel]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[categorias]  WITH CHECK ADD  CONSTRAINT [FK_Categoria_Padre] FOREIGN KEY([id_padre])
REFERENCES [dbo].[categorias] ([id_categoria])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[categorias] CHECK CONSTRAINT [FK_Categoria_Padre]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[notificaciones]  WITH CHECK ADD  CONSTRAINT [FK_Notif_Ticket] FOREIGN KEY([id_ticket])
REFERENCES [dbo].[tickets] ([id_ticket])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[notificaciones] CHECK CONSTRAINT [FK_Notif_Ticket]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[notificaciones]  WITH CHECK ADD  CONSTRAINT [FK_Notif_Usuario] FOREIGN KEY([id_usuario_destino])
REFERENCES [dbo].[usuarios] ([id_usuario])
ON DELETE CASCADE';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[notificaciones] CHECK CONSTRAINT [FK_Notif_Usuario]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[oficinas]  WITH CHECK ADD  CONSTRAINT [FK_Oficina_Padre] FOREIGN KEY([id_padre])
REFERENCES [dbo].[oficinas] ([id_oficina])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[oficinas] CHECK CONSTRAINT [FK_Oficina_Padre]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[rol_permisos]  WITH CHECK ADD  CONSTRAINT [FK_RolPermisos_Permiso] FOREIGN KEY([id_permiso])
REFERENCES [dbo].[permisos] ([id_permiso])
ON DELETE CASCADE';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[rol_permisos] CHECK CONSTRAINT [FK_RolPermisos_Permiso]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[rol_permisos]  WITH CHECK ADD  CONSTRAINT [FK_RolPermisos_Rol] FOREIGN KEY([id_rol])
REFERENCES [dbo].[roles] ([id_rol])
ON DELETE CASCADE';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[rol_permisos] CHECK CONSTRAINT [FK_RolPermisos_Rol]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[sesiones_actividad]  WITH CHECK ADD  CONSTRAINT [FK_Sesion_Usuario] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[usuarios] ([id_usuario])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[sesiones_actividad] CHECK CONSTRAINT [FK_Sesion_Usuario]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[sla_politicas]  WITH CHECK ADD  CONSTRAINT [FK_Sla_Calendario] FOREIGN KEY([id_calendario])
REFERENCES [dbo].[calendarios] ([id_calendario])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[sla_politicas] CHECK CONSTRAINT [FK_Sla_Calendario]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[sla_politicas]  WITH CHECK ADD  CONSTRAINT [FK_Sla_Categoria] FOREIGN KEY([id_categoria])
REFERENCES [dbo].[categorias] ([id_categoria])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[sla_politicas] CHECK CONSTRAINT [FK_Sla_Categoria]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[sla_politicas]  WITH CHECK ADD  CONSTRAINT [FK_Sla_Oficina] FOREIGN KEY([id_oficina])
REFERENCES [dbo].[oficinas] ([id_oficina])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[sla_politicas] CHECK CONSTRAINT [FK_Sla_Oficina]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tecnicos_perfil]  WITH CHECK ADD  CONSTRAINT [FK_Tecnico_Nivel] FOREIGN KEY([id_nivel])
REFERENCES [dbo].[niveles_atencion] ([id_nivel])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tecnicos_perfil] CHECK CONSTRAINT [FK_Tecnico_Nivel]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tecnicos_perfil]  WITH CHECK ADD  CONSTRAINT [FK_Tecnico_Usuario] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[usuarios] ([id_usuario])
ON DELETE CASCADE';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tecnicos_perfil] CHECK CONSTRAINT [FK_Tecnico_Usuario]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_adjuntos]  WITH CHECK ADD  CONSTRAINT [FK_Adjunto_Ticket] FOREIGN KEY([id_ticket])
REFERENCES [dbo].[tickets] ([id_ticket])
ON DELETE CASCADE';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_adjuntos] CHECK CONSTRAINT [FK_Adjunto_Ticket]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_adjuntos]  WITH CHECK ADD  CONSTRAINT [FK_Adjunto_Usuario] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[usuarios] ([id_usuario])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_adjuntos] CHECK CONSTRAINT [FK_Adjunto_Usuario]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_escalamientos]  WITH CHECK ADD  CONSTRAINT [FK_Escalamiento_Ejecutor] FOREIGN KEY([id_usuario_ejecutor])
REFERENCES [dbo].[usuarios] ([id_usuario])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_escalamientos] CHECK CONSTRAINT [FK_Escalamiento_Ejecutor]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_escalamientos]  WITH CHECK ADD  CONSTRAINT [FK_Escalamiento_NivelDest] FOREIGN KEY([id_nivel_destino])
REFERENCES [dbo].[niveles_atencion] ([id_nivel])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_escalamientos] CHECK CONSTRAINT [FK_Escalamiento_NivelDest]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_escalamientos]  WITH CHECK ADD  CONSTRAINT [FK_Escalamiento_NivelOrig] FOREIGN KEY([id_nivel_origen])
REFERENCES [dbo].[niveles_atencion] ([id_nivel])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_escalamientos] CHECK CONSTRAINT [FK_Escalamiento_NivelOrig]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_escalamientos]  WITH CHECK ADD  CONSTRAINT [FK_Escalamiento_Ticket] FOREIGN KEY([id_ticket])
REFERENCES [dbo].[tickets] ([id_ticket])
ON DELETE CASCADE';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_escalamientos] CHECK CONSTRAINT [FK_Escalamiento_Ticket]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_interacciones]  WITH CHECK ADD  CONSTRAINT [FK_Interaccion_Ticket] FOREIGN KEY([id_ticket])
REFERENCES [dbo].[tickets] ([id_ticket])
ON DELETE CASCADE';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_interacciones] CHECK CONSTRAINT [FK_Interaccion_Ticket]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_interacciones]  WITH CHECK ADD  CONSTRAINT [FK_Interaccion_Usuario] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[usuarios] ([id_usuario])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_interacciones] CHECK CONSTRAINT [FK_Interaccion_Usuario]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_sla_pausas]  WITH CHECK ADD  CONSTRAINT [FK_Pausa_Ticket] FOREIGN KEY([id_ticket])
REFERENCES [dbo].[tickets] ([id_ticket])
ON DELETE CASCADE';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_sla_pausas] CHECK CONSTRAINT [FK_Pausa_Ticket]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_sla_pausas]  WITH CHECK ADD  CONSTRAINT [FK_Pausa_Usuario] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[usuarios] ([id_usuario])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[ticket_sla_pausas] CHECK CONSTRAINT [FK_Pausa_Usuario]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets]  WITH CHECK ADD  CONSTRAINT [FK_Ticket_Categoria] FOREIGN KEY([id_categoria])
REFERENCES [dbo].[categorias] ([id_categoria])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets] CHECK CONSTRAINT [FK_Ticket_Categoria]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets]  WITH CHECK ADD  CONSTRAINT [FK_Ticket_Nivel] FOREIGN KEY([id_nivel_actual])
REFERENCES [dbo].[niveles_atencion] ([id_nivel])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets] CHECK CONSTRAINT [FK_Ticket_Nivel]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets]  WITH CHECK ADD  CONSTRAINT [FK_Ticket_Oficina] FOREIGN KEY([id_oficina])
REFERENCES [dbo].[oficinas] ([id_oficina])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets] CHECK CONSTRAINT [FK_Ticket_Oficina]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets]  WITH CHECK ADD  CONSTRAINT [FK_Ticket_Sla] FOREIGN KEY([id_sla])
REFERENCES [dbo].[sla_politicas] ([id_sla])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets] CHECK CONSTRAINT [FK_Ticket_Sla]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets]  WITH CHECK ADD  CONSTRAINT [FK_Ticket_Solicitante] FOREIGN KEY([id_solicitante])
REFERENCES [dbo].[usuarios] ([id_usuario])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets] CHECK CONSTRAINT [FK_Ticket_Solicitante]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets]  WITH CHECK ADD  CONSTRAINT [FK_Ticket_Subcategoria] FOREIGN KEY([id_subcategoria])
REFERENCES [dbo].[categorias] ([id_categoria])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets] CHECK CONSTRAINT [FK_Ticket_Subcategoria]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets]  WITH CHECK ADD  CONSTRAINT [FK_Ticket_Tecnico] FOREIGN KEY([id_tecnico_asignado])
REFERENCES [dbo].[usuarios] ([id_usuario])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets] CHECK CONSTRAINT [FK_Ticket_Tecnico]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[usuarios]  WITH CHECK ADD  CONSTRAINT [FK_Usuario_Oficina] FOREIGN KEY([id_oficina])
REFERENCES [dbo].[oficinas] ([id_oficina])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[usuarios] CHECK CONSTRAINT [FK_Usuario_Oficina]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[usuarios]  WITH CHECK ADD  CONSTRAINT [FK_Usuario_Rol] FOREIGN KEY([id_rol])
REFERENCES [dbo].[roles] ([id_rol])';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[usuarios] CHECK CONSTRAINT [FK_Usuario_Rol]';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[calendario_horarios]  WITH CHECK ADD CHECK  (([dia_semana]>=(1) AND [dia_semana]<=(7)))';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[sla_politicas]  WITH CHECK ADD CHECK  (([prioridad]=''BAJA'' OR [prioridad]=''MEDIA'' OR [prioridad]=''ALTA'' OR [prioridad]=''CRITICA''))';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[sla_politicas]  WITH CHECK ADD CHECK  (([tipo_ticket]=''REQUERIMIENTO'' OR [tipo_ticket]=''INCIDENTE''))';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tecnicos_perfil]  WITH CHECK ADD CHECK  (([estado_disponibilidad]=''INACTIVO'' OR [estado_disponibilidad]=''OCUPADO'' OR [estado_disponibilidad]=''DISPONIBLE''))';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets]  WITH CHECK ADD CHECK  (([estado]=''CANCELADO'' OR [estado]=''REABIERTO'' OR [estado]=''CERRADO'' OR [estado]=''RESUELTO'' OR [estado]=''ESCALADO'' OR [estado]=''EN_ESPERA_TERCEROS'' OR [estado]=''EN_ESPERA_USUARIO'' OR [estado]=''EN_ATENCION'' OR [estado]=''ASIGNADO'' OR [estado]=''PENDIENTE_ASIGNACION'' OR [estado]=''NUEVO''))';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets]  WITH CHECK ADD CHECK  (([impacto]=''BAJO'' OR [impacto]=''MEDIO'' OR [impacto]=''ALTO''))';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets]  WITH CHECK ADD CHECK  (([prioridad]=''BAJA'' OR [prioridad]=''MEDIA'' OR [prioridad]=''ALTA'' OR [prioridad]=''CRITICA''))';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets]  WITH CHECK ADD CHECK  (([tipo]=''REQUERIMIENTO'' OR [tipo]=''INCIDENTE''))';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'ALTER TABLE [dbo].[tickets]  WITH CHECK ADD CHECK  (([urgencia]=''BAJA'' OR [urgencia]=''MEDIA'' OR [urgencia]=''ALTA''))';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'INSERT INTO roles (nombre, descripcion, es_sistema) VALUES
(''Administrador del Sistema'', ''Control total de configuración, seguridad, SLA y catálogos'', 1),
(''Coordinador de Mesa de Ayuda'', ''Supervisión de tickets, asignaciones, SLA y reportes gerenciales'', 1),
(''Técnico N1'', ''Soporte de primera línea, triaje y resolución de incidencias comunes'', 1),
(''Técnico N2'', ''Soporte especializado en redes, sistemas operativos y servidores'', 1),
(''Técnico N3'', ''Especialista de infraestructura crítica, bases de datos y proveedores'', 1),
(''Usuario Solicitante'', ''Registro y seguimiento de incidencias y requerimientos propios'', 1);';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'INSERT INTO permisos (codigo, modulo, descripcion) VALUES
(''DASHBOARD_VER'', ''Dashboard'', ''Visualizar panel de métricas y gráficos''),
(''TICKET_CREAR'', ''Tickets'', ''Registrar nuevos tickets''),
(''TICKET_VER_TODOS'', ''Tickets'', ''Ver todos los tickets de la institución''),
(''TICKET_ATENDER'', ''Tickets'', ''Responder, cambiar estado y resolver tickets''),
(''TICKET_ASIGNAR'', ''Tickets'', ''Asignar y reasignar tickets entre técnicos''),
(''TICKET_ESCALAR'', ''Tickets'', ''Escalar tickets entre niveles N1, N2 y N3''),
(''REPORTES_VER'', ''Reportes'', ''Consultar y exportar reportes estadísticos''),
(''ADMIN_USUARIOS'', ''Administración'', ''Gestionar usuarios, técnicos y roles''),
(''ADMIN_SLA'', ''Administración'', ''Configurar políticas SLA, horarios y feriados''),
(''ADMIN_CONFIG'', ''Administración'', ''Personalizar identidad visual, oficinas y categorías'');';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'INSERT INTO rol_permisos (id_rol, id_permiso)
SELECT 1, id_permiso FROM permisos;

INSERT INTO rol_permisos (id_rol, id_permiso)
SELECT 2, id_permiso FROM permisos WHERE codigo IN (''DASHBOARD_VER'',''TICKET_CREAR'',''TICKET_VER_TODOS'',''TICKET_ATENDER'',''TICKET_ASIGNAR'',''TICKET_ESCALAR'',''REPORTES_VER'');

INSERT INTO rol_permisos (id_rol, id_permiso)
SELECT r.id_rol, p.id_permiso FROM roles r CROSS JOIN permisos p
WHERE r.id_rol IN (3, 4, 5) AND p.codigo IN (''DASHBOARD_VER'',''TICKET_CREAR'',''TICKET_VER_TODOS'',''TICKET_ATENDER'',''TICKET_ESCALAR'',''REPORTES_VER'');

INSERT INTO rol_permisos (id_rol, id_permiso)
SELECT 6, id_permiso FROM permisos WHERE codigo IN (''DASHBOARD_VER'',''TICKET_CREAR'');';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'INSERT INTO oficinas (id_padre, codigo, nombre, tipo_unidad, ubicacion_fisica) VALUES
(NULL, ''OG-01'', ''Sede Central Institucional'', ''Oficina General'', ''Av. Principal 100 - Pabellón A''),
(1, ''DR-01'', ''Dirección Regional de Administración'', ''Dirección Regional'', ''Pabellón A - Piso 2''),
(1, ''DR-02'', ''Dirección Regional de Operaciones'', ''Dirección Regional'', ''Pabellón B - Piso 1''),
(2, ''UO-01'', ''Unidad de Tecnologías de la Información'', ''Unidad Orgánica'', ''Pabellón A - Sótano Técnico''),
(2, ''UO-02'', ''Unidad de Logística y Abastecimiento'', ''Unidad Orgánica'', ''Pabellón A - Piso 2''),
(3, ''AR-01'', ''Área de Atención al Ciudadano'', ''Área'', ''Pabellón B - Hall Principal'');';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'INSERT INTO niveles_atencion (codigo, nombre, descripcion, orden_escalamiento) VALUES
(''N1'', ''Nivel 1 - Mesa de Servicio'', ''Recepción, diagnóstico inicial, accesos y soporte ofimático'', 1),
(''N2'', ''Nivel 2 - Soporte Especializado'', ''Redes LAN/WAN, sistemas empresariales, hardware complejo y servidores'', 2),
(''N3'', ''Nivel 3 - Infraestructura Crítica'', ''Bases de datos, datacenter, seguridad perimetral y proveedores'', 3);';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'INSERT INTO categorias (id_padre, nombre, descripcion, id_nivel_default) VALUES
(NULL, ''Hardware y Equipos'', ''Computadoras, laptops, impresoras y periféricos'', 1),
(NULL, ''Software y Sistemas'', ''Aplicaciones institucionales, correo y ofimática'', 1),
(NULL, ''Redes y Conectividad'', ''Internet, Wi-Fi, VPN, puntos de red y switches'', 2),
(NULL, ''Servidores y Base de Datos'', ''Servicios críticos, respaldos y motores SQL'', 3),
(1, ''Falla de Impresora / Plotter'', ''Atascos, tóner, red de impresión'', 1),
(1, ''Falla de PC / Laptop'', ''No enciende, lentitud extrema, pantalla'', 1),
(2, ''Restablecimiento de Credenciales'', ''Bloqueo de cuenta o cambio de clave'', 1),
(3, ''Sin acceso a Red / Internet'', ''Falla de enlace o puerto de red'', 2),
(4, ''Rendimiento de Base de Datos'', ''Consultas lentas o caída de instancia'', 3);';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'INSERT INTO calendarios (nombre, descripcion, es_default) VALUES
(''Horario Administrativo Estándar (L-V 08:00 a 17:00)'', ''Jornada laboral institucional de lunes a viernes'', 1);';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'INSERT INTO calendario_horarios (id_calendario, dia_semana, hora_inicio, hora_fin, es_laboral) VALUES
(1, 1, ''08:00:00'', ''17:00:00'', 1),
(1, 2, ''08:00:00'', ''17:00:00'', 1),
(1, 3, ''08:00:00'', ''17:00:00'', 1),
(1, 4, ''08:00:00'', ''17:00:00'', 1),
(1, 5, ''08:00:00'', ''17:00:00'', 1),
(1, 6, ''00:00:00'', ''00:00:00'', 0),
(1, 7, ''00:00:00'', ''00:00:00'', 0);';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'INSERT INTO calendario_feriados (id_calendario, fecha, descripcion) VALUES
(1, ''2026-12-08'', ''Inmaculada Concepción''),
(1, ''2026-12-25'', ''Navidad''),
(1, ''2027-01-01'', ''Año Nuevo'');';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'INSERT INTO sla_politicas (nombre, prioridad, tiempo_respuesta_min, tiempo_resolucion_min, porcentaje_alerta, permite_pausa, id_calendario) VALUES
(''SLA Crítico - Atención Inmediata'', ''CRITICA'', 15, 120, 75, 1, 1),
(''SLA Alto - Prioridad Alta'', ''ALTA'', 30, 240, 80, 1, 1),
(''SLA Estándar - Prioridad Media'', ''MEDIA'', 60, 480, 80, 1, 1),
(''SLA Básico - Prioridad Baja'', ''BAJA'', 120, 960, 85, 1, 1);';
EXEC itsm_helpdesk_v2_test.sys.sp_executesql N'SET XACT_ABORT ON;
SET NOCOUNT ON;
IF DB_NAME() NOT IN (N''itsm_helpdesk'',N''itsm_helpdesk_v2_test'') THROW 51000, ''Base no autorizada'', 1;
IF OBJECT_ID(''dbo.usuarios'',''U'') IS NULL OR OBJECT_ID(''dbo.tickets'',''U'') IS NULL OR OBJECT_ID(''dbo.roles'',''U'') IS NULL THROW 51001, ''Esquema incompatible'', 1;
BEGIN TRY
BEGIN TRAN;
IF OBJECT_ID(''dbo.departamentos'',''U'') IS NULL CREATE TABLE dbo.departamentos(id_departamento int IDENTITY PRIMARY KEY,nombre nvarchar(120) NOT NULL UNIQUE,activo bit NOT NULL DEFAULT 1);
IF OBJECT_ID(''dbo.equipos'',''U'') IS NULL CREATE TABLE dbo.equipos(id_equipo int IDENTITY PRIMARY KEY,id_departamento int NOT NULL REFERENCES dbo.departamentos(id_departamento),nombre nvarchar(120) NOT NULL,activo bit NOT NULL DEFAULT 1, UNIQUE(id_departamento,nombre));
IF OBJECT_ID(''dbo.equipo_agentes'',''U'') IS NULL CREATE TABLE dbo.equipo_agentes(id_equipo int NOT NULL REFERENCES dbo.equipos(id_equipo),id_usuario int NOT NULL REFERENCES dbo.usuarios(id_usuario),PRIMARY KEY(id_equipo,id_usuario));
IF OBJECT_ID(''dbo.esquema_versiones'',''U'') IS NULL CREATE TABLE dbo.esquema_versiones(version nvarchar(40) PRIMARY KEY,fecha datetime2 NOT NULL DEFAULT SYSDATETIME());
IF NOT EXISTS(SELECT 1 FROM dbo.esquema_versiones WHERE version=N''2.0-preview'') INSERT dbo.esquema_versiones(version) VALUES(N''2.0-preview'');

IF OBJECT_ID(''dbo.kb_articulos'',''U'') IS NULL CREATE TABLE dbo.kb_articulos(id int IDENTITY PRIMARY KEY,titulo nvarchar(180) NOT NULL,contenido nvarchar(max) NOT NULL,autor int NOT NULL REFERENCES dbo.usuarios(id_usuario),publicado bit NOT NULL DEFAULT 0,fecha datetime2 NOT NULL DEFAULT SYSDATETIME());
IF OBJECT_ID(''dbo.workflows'',''U'') IS NULL CREATE TABLE dbo.workflows(id int IDENTITY PRIMARY KEY,nombre nvarchar(120) NOT NULL,prioridad nvarchar(20) NOT NULL,id_equipo int NOT NULL REFERENCES dbo.equipos(id_equipo),activo bit NOT NULL DEFAULT 1);
IF OBJECT_ID(''dbo.formulario_campos'',''U'') IS NULL CREATE TABLE dbo.formulario_campos(id int IDENTITY PRIMARY KEY,etiqueta nvarchar(120) NOT NULL,tipo nvarchar(15) NOT NULL CHECK(tipo IN (''texto'',''numero'',''fecha'')),obligatorio bit NOT NULL DEFAULT 0,activo bit NOT NULL DEFAULT 1);
IF OBJECT_ID(''dbo.ticket_campos_valores'',''U'') IS NULL CREATE TABLE dbo.ticket_campos_valores(id_ticket int NOT NULL REFERENCES dbo.tickets(id_ticket),id_campo int NOT NULL REFERENCES dbo.formulario_campos(id),etiqueta nvarchar(120) NOT NULL,valor nvarchar(1000) NOT NULL,PRIMARY KEY(id_ticket,id_campo));
IF NOT EXISTS(SELECT 1 FROM dbo.esquema_versiones WHERE version=N''2.0-beta'') INSERT dbo.esquema_versiones(version) VALUES(N''2.0-beta'');


IF OBJECT_ID(''dbo.servicios'',''U'') IS NULL CREATE TABLE dbo.servicios(id int IDENTITY PRIMARY KEY,nombre nvarchar(120) NOT NULL UNIQUE,id_categoria int NOT NULL REFERENCES dbo.categorias(id_categoria),activo bit NOT NULL DEFAULT 1);
IF COL_LENGTH(''dbo.formulario_campos'',''id_servicio'') IS NULL ALTER TABLE dbo.formulario_campos ADD id_servicio int NULL REFERENCES dbo.servicios(id);
IF COL_LENGTH(''dbo.tickets'',''id_servicio'') IS NULL ALTER TABLE dbo.tickets ADD id_servicio int NULL REFERENCES dbo.servicios(id);
IF OBJECT_ID(''dbo.kb_versiones'',''U'') IS NULL CREATE TABLE dbo.kb_versiones(id bigint IDENTITY PRIMARY KEY,id_articulo int NOT NULL REFERENCES dbo.kb_articulos(id),titulo nvarchar(180) NOT NULL,contenido nvarchar(max) NOT NULL,publicado bit NOT NULL,editor int NOT NULL REFERENCES dbo.usuarios(id_usuario),fecha datetime2 NOT NULL DEFAULT SYSDATETIME());
IF OBJECT_ID(''dbo.workflow_condiciones'',''U'') IS NULL CREATE TABLE dbo.workflow_condiciones(id int IDENTITY PRIMARY KEY,id_regla int NOT NULL REFERENCES dbo.workflows(id),campo nvarchar(20) NOT NULL CHECK(campo IN (''tipo'',''oficina'',''categoria'',''servicio'',''nivel'')),valor nvarchar(100) NOT NULL);
IF OBJECT_ID(''dbo.workflow_acciones'',''U'') IS NULL CREATE TABLE dbo.workflow_acciones(id int IDENTITY PRIMARY KEY,id_regla int NOT NULL REFERENCES dbo.workflows(id),accion nvarchar(20) NOT NULL CHECK(accion IN (''NOTIFICAR'',''NOTA'')),valor nvarchar(500) NOT NULL);
IF OBJECT_ID(''dbo.workflow_ejecuciones'',''U'') IS NULL CREATE TABLE dbo.workflow_ejecuciones(id_ticket int NOT NULL REFERENCES dbo.tickets(id_ticket),id_regla int NOT NULL REFERENCES dbo.workflows(id),fecha datetime2 NOT NULL DEFAULT SYSDATETIME(),PRIMARY KEY(id_ticket,id_regla));
IF OBJECT_ID(''dbo.ticket_sla_snapshot'',''U'') IS NULL CREATE TABLE dbo.ticket_sla_snapshot(id_ticket int PRIMARY KEY REFERENCES dbo.tickets(id_ticket),id_sla int NOT NULL REFERENCES dbo.sla_politicas(id_sla),id_calendario int NOT NULL REFERENCES dbo.calendarios(id_calendario),respuesta_min int NOT NULL,resolucion_min int NOT NULL,permite_pausa bit NOT NULL,porcentaje_alerta int NOT NULL,fecha datetime2 NOT NULL DEFAULT SYSDATETIME());
IF OBJECT_ID(''dbo.sla_alertas'',''U'') IS NULL CREATE TABLE dbo.sla_alertas(id_ticket int NOT NULL REFERENCES dbo.tickets(id_ticket),objetivo varchar(12) NOT NULL,umbral int NOT NULL,fecha datetime2 NOT NULL DEFAULT SYSDATETIME(),PRIMARY KEY(id_ticket,objetivo,umbral));
IF NOT EXISTS(SELECT 1 FROM dbo.esquema_versiones WHERE version=N''2.0-rc1'') INSERT dbo.esquema_versiones(version) VALUES(N''2.0-rc1'');

ALTER TABLE dbo.ticket_escalamientos ALTER COLUMN id_usuario_ejecutor int NULL;
IF COL_LENGTH(''dbo.workflows'',''evento'') IS NULL ALTER TABLE dbo.workflows ADD evento varchar(25) NOT NULL DEFAULT ''CREACION'';
IF OBJECT_ID(''dbo.sla_calendario_versiones'',''U'') IS NULL CREATE TABLE dbo.sla_calendario_versiones(id bigint IDENTITY PRIMARY KEY,id_calendario int NOT NULL REFERENCES dbo.calendarios(id_calendario),contenido nvarchar(max) NOT NULL,fecha datetime2 NOT NULL DEFAULT SYSDATETIME());
IF OBJECT_ID(''dbo.ticket_calendario_version'',''U'') IS NULL CREATE TABLE dbo.ticket_calendario_version(id_ticket int PRIMARY KEY REFERENCES dbo.tickets(id_ticket),id_version bigint NOT NULL REFERENCES dbo.sla_calendario_versiones(id));
IF OBJECT_ID(''dbo.workflow_eventos'',''U'') IS NULL CREATE TABLE dbo.workflow_eventos(id bigint IDENTITY PRIMARY KEY,id_ticket int NOT NULL REFERENCES dbo.tickets(id_ticket),evento varchar(25) NOT NULL,fecha datetime2 NOT NULL DEFAULT SYSDATETIME(),procesado bit NOT NULL DEFAULT 0);
IF OBJECT_ID(''dbo.workflow_evento_ejecuciones'',''U'') IS NULL CREATE TABLE dbo.workflow_evento_ejecuciones(id_evento bigint NOT NULL REFERENCES dbo.workflow_eventos(id),id_regla int NOT NULL REFERENCES dbo.workflows(id),PRIMARY KEY(id_evento,id_regla));
IF NOT EXISTS(SELECT 1 FROM dbo.esquema_versiones WHERE version=''2.0-rc2'') INSERT dbo.esquema_versiones(version) VALUES(''2.0-rc2'');

COMMIT;
END TRY
BEGIN CATCH
IF @@TRANCOUNT>0 ROLLBACK;
THROW;
END CATCH;
';
END TRY BEGIN CATCH THROW; END CATCH;
