# NexusITSM 2.0

**Mesa de ayuda institucional y gestión de servicios de TI (ITSM)**

![Java](https://img.shields.io/badge/Java-17-orange) ![SQL Server](https://img.shields.io/badge/SQL_Server-T--SQL-red) ![Tomcat](https://img.shields.io/badge/Tomcat-10.1-yellow) ![Maven](https://img.shields.io/badge/Maven-WAR-blue) ![Versión](https://img.shields.io/badge/Versión-2.0.0--RC2-blue) ![Estado](https://img.shields.io/badge/Estado-En_validación-yellow)

NexusITSM es una aplicación web orientada a centralizar la atención de incidencias y requerimientos tecnológicos en instituciones con múltiples oficinas, departamentos y equipos de soporte. Busca facilitar el seguimiento de tickets, la atención escalonada N1/N2/N3, la gestión de acuerdos de nivel de servicio (SLA) y la generación de estadísticas para la toma de decisiones.

El proyecto evoluciona una aplicación Java MVC existente e incorpora conceptos funcionales de Faveo Helpdesk mediante implementaciones propias en Java. No requiere PHP, Laravel ni MySQL.

> **Estado:** candidato a versión estable RC2. La migración SQL, el arranque de Tomcat y el inicio de sesión administrativo fueron comprobados en una instalación local. La validación integral de funcionalidades, seguridad y rendimiento sigue pendiente. No se recomienda su uso en producción sin completar estas pruebas.

## Contenido

- [Funcionalidades](#funcionalidades)
- [Arquitectura y tecnologías](#arquitectura-y-tecnologías)
- [Base de datos](#base-de-datos)
- [Instalación](#instalación)
- [Pruebas y validación](#pruebas-y-validación)
- [Seguridad](#seguridad)
- [Roadmap](#roadmap)
- [Documentación](#documentación)

## Funcionalidades

| Módulo | Alcance actual RC2 |
|---|---|
| Autenticación | Inicio y cierre de sesión, contraseñas PBKDF2, restricción de acceso de solicitantes. |
| Administración | Gestión de usuarios, oficinas, categorías, personalización y configuración organizacional inicial. |
| Agentes | Entorno operativo y consulta de tickets asignados; dashboard personal básico. |
| Organización | Creación y listado de departamentos, equipos y miembros. CRUD integral pendiente. |
| Tickets | Registro en representación de solicitantes, clasificación, asignación, estados, interacciones y escalamiento. |
| Niveles de atención | N1, N2 y N3; registro del historial de escalamiento. |
| Catálogo de servicios | Servicios asociados a categorías y campos personalizados. |
| Formularios dinámicos | Campos de texto, número y fecha, globales o por servicio; validación de obligatoriedad y persistencia. |
| SLA | Primera respuesta efectiva, resolución, horarios partidos, feriados, pausas autorizadas y minutos hábiles. |
| Calendarios | Copia de intervalos y feriados para tickets nuevos; editor de versiones pendiente. |
| Automatizaciones | Reglas de creación con condiciones AND y acciones limitadas; eventos posteriores con notas y notificaciones. |
| Scheduler | Monitoreo periódico de SLA, alertas y escalamiento automático limitado. |
| Base de conocimientos | Creación, consulta, búsqueda, edición, publicación e historial de versiones de artículos. |
| Dashboard | Indicadores generales, gráficos por prioridad, nivel y oficina; panel personal inicial. |
| Reportes | Estadísticas por técnico, oficina y nivel; CSV, opción compatible con Excel y vista de impresión PDF. |
| Personalización | Nombre, identidad visual y tema; color de marca limitado en RC2. |
| Auditoría | Registros de actividad e historial; cobertura integral pendiente. |

### Modos de acceso

- **Administrador:** configuración y gestión centralizada, consulta general y cambio al entorno operativo.
- **Agente:** atención de tickets según permisos, escalamiento y consulta de conocimiento técnico.
- **Solicitante:** registro asociado a una incidencia, sin portal autenticado.

Los roles históricos de coordinador y técnicos N1/N2/N3 se conservan. Los niveles de atención no son portales independientes. La separación visual de los modos todavía requiere ajustes.

### Flujo de atención

```mermaid
flowchart TD
    A[Solicitud de soporte] --> B[Registro por agente]
    B --> C[Clasificación y política SLA]
    C --> D[Asignación y atención N1]
    D --> E{¿Requiere escalamiento?}
    E -->|Sí| F[Atención N2 o N3]
    E -->|No| G[Resolución]
    F --> G
    G --> H[Cierre e historial]
```

### Motor SLA y automatizaciones

- Selección de políticas por criterios del ticket y cálculo en horarios hábiles.
- Objetivos de primera respuesta y resolución; registro explícito de comunicación efectiva.
- Alertas por umbral de política, 90 % y vencimiento, con deduplicación por ticket, objetivo y umbral.
- Escalamiento automático una vez por vencimiento de resolución al siguiente nivel activo, sin reiniciar SLA. El ticket queda sin asignar para revisión; no escala si no existe nivel superior.
- Copia de horarios y feriados para tickets nuevos. Los tickets históricos sin copia utilizan el calendario actual.
- Eventos de automatización: `CREACION`, `ESTADO`, `ASIGNACION`, `ESCALAMIENTO`, `SLA_ALERTA` y `SLA_VENCIDO`.
- En eventos posteriores a la creación, las acciones disponibles se limitan a notas y notificaciones. No existe todavía un motor general de acciones y operadores.

## Arquitectura y tecnologías

Aplicación monolítica modular con arquitectura MVC, programación orientada a objetos y acceso a datos mediante DAO y JDBC.

| Tecnología | Versión o uso |
|---|---|
| Java | 17 |
| Jakarta Servlet | 6.0.0 |
| JSP / JSTL | JSTL 3.0 |
| Microsoft SQL Server | T-SQL |
| Microsoft JDBC Driver | 13.6.0.jre8 (según POM) |
| Gson | 2.11.0 |
| Maven | Empaquetado WAR |
| Apache Tomcat | 10.1; arranque local observado con 10.1.30 |
| Cargo Maven Plugin | 1.10.15 |
| Frontend | HTML5, CSS3, JavaScript, Bootstrap y gráficos web |

```mermaid
flowchart LR
    U[Navegador] --> F[AuthFilter]
    F --> C[Servlets / Controller]
    C --> S[Service]
    C --> D[DAO]
    S --> D
    D --> J[JDBC / DatabaseConfig]
    J --> DB[(SQL Server)]
    C --> V[JSP / View]
    V --> U
    T[Scheduler SLA] --> S
```

### Estructura del repositorio

```text
NexusITSM-2.0/
├── pom.xml
├── README.md
├── THIRD_PARTY_NOTICES.md
├── config/
│   └── db.properties.example
├── database/
│   ├── NEXUSITSM_2_FULL.sql
│   ├── NEXUSITSM_1_TO_2.sql
│   └── pruebas/validar_rc2.sql
├── docs/
├── src/
│   ├── main/
│   │   ├── java/com/itsm/helpdesk/
│   │   │   ├── config/
│   │   │   ├── controller/
│   │   │   ├── dao/
│   │   │   ├── filter/
│   │   │   ├── model/
│   │   │   ├── service/
│   │   │   └── util/
│   │   └── webapp/
│   │       ├── assets/
│   │       └── WEB-INF/views/
│   └── test/java/
```

Clases principales: `DatabaseConfig`, `AuthFilter`, `TicketServlet`, `AdminServlet`, `OrganizacionServlet`, `ExtensionServlet`, `DashboardServlet`, `TicketDAO`, `UsuarioDAO`, `CatalogoDAO`, `OrganizacionDAO`, `ExtensionDAO`, `TicketWorkflowService`, `SlaCalculatorService`, `SlaMonitor`, `SlaScheduler`, `CalendarioVersion` y `DashboardReportService`.

## Base de datos

La migración conserva la estructura original y añade tablas para organización, conocimiento, formularios, servicios, reglas, alertas y versiones de calendario.

En la instalación local validada, el esquema pasó de **22 a 41 tablas**. Se observaron registros de las cuatro versiones acumulativas: `2.0-preview`, `2.0-beta`, `2.0-rc1` y `2.0-rc2`.

| Script | Propósito |
|---|---|
| [`NEXUSITSM_2_FULL.sql`](database/NEXUSITSM_2_FULL.sql) | Instalación limpia en una base nueva `itsm_helpdesk_v2_test`. |
| [`NEXUSITSM_1_TO_2.sql`](database/NEXUSITSM_1_TO_2.sql) | Migración acumulativa de una base existente compatible. |
| [`validar_rc2.sql`](database/pruebas/validar_rc2.sql) | Comprobaciones de estructura e integridad. |

## Instalación

### 1. Requisitos

- JDK 17 y Maven (o Maven integrado en IntelliJ IDEA).
- Microsoft SQL Server con autenticación SQL y TCP/IP habilitado.
- SQL Server Management Studio (SSMS).
- Tomcat 10.1, externo o embebido mediante Cargo.
- Acceso a las dependencias Maven y recursos frontend CDN durante las pruebas.

### 2. Preparar SQL Server

Elige **solo una** modalidad:

**Instalación limpia:** ejecuta `database/NEXUSITSM_2_FULL.sql` desde SSMS. La base `itsm_helpdesk_v2_test` no debe existir previamente.

**Migración:** respalda la base existente y los archivos adjuntos; preferentemente restaura una copia de pruebas. Selecciona `itsm_helpdesk_v2_test` o, si autorizas actualizar directamente la instalación original, `itsm_helpdesk`. Ejecuta el script `database/NEXUSITSM_1_TO_2.sql` completo. No ejecutes ambos scripts sobre la misma base.

Para la instalación existente que ya fue migrada a RC2, no es necesario repetir la migración.

Verificación (ajusta el nombre si utilizas la copia de pruebas):

```sql
USE [itsm_helpdesk];
GO
SELECT * FROM dbo.esquema_versiones;
SELECT COUNT(*) AS TotalTablas FROM sys.tables;
SELECT COUNT(*) AS TotalUsuarios FROM dbo.usuarios;
SELECT COUNT(*) AS TotalTickets FROM dbo.tickets;
DBCC CHECKCONSTRAINTS WITH ALL_CONSTRAINTS;
```

### 3. Configurar JDBC

Copia `config/db.properties.example` a `%USERPROFILE%\nexus-db.properties` en Windows. En Linux, utiliza `~/nexus-db.properties`. El archivo debe quedar fuera del repositorio.

```properties
db.host=localhost
db.port=1433
db.name=itsm_helpdesk
db.user=nexus_app
db.password=CONFIGURAR_CLAVE
db.encrypt=true
db.trustServerCertificate=false
```

Cambia `db.name` a `itsm_helpdesk_v2_test` si elegiste la instalación limpia. Crea previamente la cuenta SQL de aplicación y concédele únicamente los permisos necesarios. Para pruebas locales con certificado autofirmado puede utilizarse temporalmente `db.trustServerCertificate=true`; no es una configuración recomendada para producción.

La ubicación también puede especificarse mediante la propiedad JVM `-Dnexus.config=RUTA_DEL_ARCHIVO`.

### 4. Compilar

Abre el `pom.xml` en IntelliJ IDEA como proyecto Maven, selecciona JDK 17 y ejecuta desde la raíz:

```bash
mvn clean verify
```

El WAR esperado es `target/itsm-helpdesk-pro.war`.

### 5. Administrador inicial

En una migración, utiliza una cuenta administrativa existente. Para una instalación limpia, ejecuta en una consola interactiva de Windows:

```bat
mvn dependency:copy-dependencies
java -cp "target/classes;target/dependency/*" com.itsm.helpdesk.util.InicializarAdmin
```

Sigue las indicaciones de la utilidad. No publiques credenciales ni contraseñas iniciales.

### 6. Ejecutar la aplicación

Con Tomcat embebido:

```bash
mvn cargo:run
```

También puedes ejecutar el objetivo `cargo:run` desde el panel Maven de IntelliJ IDEA, después de compilar. Mantén el proceso activo.

Con Tomcat externo, copia el WAR a `webapps/` e inicia el servidor.

Accede a [http://localhost:8080/itsm-helpdesk-pro/](http://localhost:8080/itsm-helpdesk-pro/).

### Solución de problemas

| Síntoma | Acción |
|---|---|
| HTTP 500 / `Could not initialize class DatabaseConfig` | Verificar que `nexus-db.properties` existe en el perfil del usuario que ejecuta Tomcat, que no tiene extensión `.txt` y que contiene los parámetros correctos. Reiniciar Tomcat. |
| Error de autenticación SQL | Revisar usuario, contraseña y permisos en la base seleccionada. |
| Error de conexión | Verificar servicio SQL Server, TCP/IP, puerto y certificado. |
| HTTP 404 | Comprobar el contexto del WAR y el despliegue de la aplicación. |
| Puerto 8080 ocupado | Detener el proceso anterior o configurar otro puerto en Cargo. |
| IntelliSense muestra errores tras migrar | Actualizar caché con Ctrl+Shift+R y revisar los mensajes reales de ejecución. |

## Pruebas y validación

| Comprobación | Estado |
|---|---|
| Compilación parcial Java 17 | Aprobada según informe RC2. |
| Pruebas SLA y calendario | 7 casos aprobados según informe RC2. |
| Migración SQL de la instalación existente | Ejecutada localmente; 41 tablas y cuatro versiones registradas. |
| Tomcat y Cargo | Arranque local comprobado. |
| Conexión JDBC e inicio de sesión administrativo | Comprobados localmente. |
| Dashboard general | Visualización de datos reales comprobada. |
| Dashboard personal y navegación | Disponibles; mejoras visuales y funcionales pendientes. |
| Instalación limpia, seguridad integral y pruebas end-to-end | Pendientes de validación completa. |

Los archivos `SlaSmoke.java` y `CalendarioVersionSmoke.java` contienen pruebas ejecutables de comprobación básica. No constituyen una suite integral de pruebas automatizadas ni debe asumirse que Maven Surefire las ejecuta automáticamente.

## Seguridad

El proyecto incluye hash PBKDF2, configuración JDBC externa, comprobaciones de permisos, protección CSRF y cabeceras HTTP defensivas. Estos controles requieren pruebas adicionales, especialmente acceso directo a tickets, archivos adjuntos, solicitudes multipart y sesiones desactivadas.

Antes de publicar el repositorio, excluye credenciales, respaldos, datos personales, evidencias y archivos de compilación. Ejemplo para `.gitignore`:

```gitignore
/target/
/.idea/
*.iml
*.war
*.bak
*.mdf
*.ldf
nexus-db.properties
**/db.properties
.env
/uploads/
```

Verifica también que no existan secretos en el historial de Git. No utilices `sa` como cuenta permanente de aplicación. Mantén TLS y certificados válidos en producción.

## Roadmap

### Evolución

- **Preview:** organización inicial, configuración externa y separación de acceso.
- **Beta:** SLA con horarios partidos, campos dinámicos y conocimiento inicial.
- **RC1:** catálogo de servicios, reglas de creación, versiones de artículos y scheduler.
- **RC2:** alertas preventivas, escalamiento automático limitado, copia de calendarios, eventos adicionales y navegación diferenciada.

### Próxima versión (RC3, propuesta)

- [ ] Dashboard operativo con indicadores, bandejas y estados vacíos.
- [ ] Corregir persistencia del modo administrador/agente y reorganizar menús.
- [ ] Separar agentes, solicitantes, oficinas, departamentos y equipos en módulos independientes.
- [ ] Completar CRUD organizacional y permisos por equipo.
- [ ] Mejorar gráficos, filtros, paginación y búsqueda.
- [ ] Validar fórmulas SLA, cumplimiento histórico y atribución por agente.
- [ ] Completar motor de reglas, acciones y editor de versiones de calendarios.
- [ ] Exportaciones XLSX y PDF nativas; recursos frontend locales.
- [ ] Auditoría de seguridad, pruebas de integración y documentación actualizada.

## Documentación

- [Validación RC2](docs/validacion-rc2.md)
- [Validación RC1](docs/validacion-rc1.md)
- [Validación Beta](docs/validacion-beta.md)
- [Validación Preview](docs/validacion-preview.md)
- [Diagrama entidad-relación](docs/diagrama_er.md)
- [Diagrama UML](docs/diagrama_uml.md)
- [Diccionario de datos](docs/diccionario_datos.md)
- [Casos de prueba](docs/casos_prueba.md)

Los diagramas y el diccionario heredados describen principalmente el núcleo original; requieren actualización para cubrir todas las ampliaciones RC2.

## Referencias y licenciamiento

Faveo Helpdesk se utiliza como referencia conceptual para la gestión de servicios, departamentos, equipos y flujos de trabajo. No se incorpora su aplicación PHP. Consulta [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) y las licencias de las dependencias declaradas en `pom.xml`.

La licencia propia de NexusITSM no está definida en el paquete RC2. Antes de publicar o distribuir el proyecto, el titular debe determinar los derechos de distribución, revisar las obligaciones de terceros y agregar el archivo `LICENSE` correspondiente. No se presume una licencia MIT ni otra licencia abierta.

---

**NexusITSM 2.0 · Gestión de servicios TI, soporte técnico y mejora continua.**
