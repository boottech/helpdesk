# Diccionario de Datos — Base de Datos `itsm_helpdesk` (T-SQL)

| Tabla | Columna Clave | Tipo T-SQL | Descripción |
| :--- | :--- | :--- | :--- |
| `roles` | `id_rol` | `INT IDENTITY(1,1)` | Rol RBAC del sistema (Admin, Coordinador, N1, N2, N3, Solicitante). |
| `permisos` | `id_permiso` | `INT IDENTITY(1,1)` | Permiso granular por módulo (`TICKET_ESCALAR`, `ADMIN_SLA`, etc.). |
| `oficinas` | `id_oficina` | `INT IDENTITY(1,1)` | Unidad orgánica con autorreferencia `id_padre` para árbol jerárquico. |
| `usuarios` | `id_usuario` | `INT IDENTITY(1,1)` | Cuenta de acceso con `password_hash` y `password_salt` (PBKDF2). |
| `niveles_atencion` | `id_nivel` | `INT IDENTITY(1,1)` | Niveles escalonados de soporte (`N1`, `N2`, `N3`). |
| `tecnicos_perfil` | `id_tecnico_perfil` | `INT IDENTITY(1,1)` | Especialidad, nivel asignado y disponibilidad del técnico. |
| `sla_politicas` | `id_sla` | `INT IDENTITY(1,1)` | Tiempos máximos de primera respuesta y resolución en minutos hábiles. |
| `tickets` | `id_ticket` | `INT IDENTITY(1,1)` | Incidencia o requerimiento con código único `TK-YYYY-NNNN` y límites SLA. |
| `ticket_escalamientos` | `id_escalamiento` | `INT IDENTITY(1,1)` | Registro de transferencias entre niveles con tiempo invertido por nivel. |
| `ticket_sla_pausas` | `id_pausa` | `INT IDENTITY(1,1)` | Auditoría de pausas y reanudaciones del reloj SLA. |
| `auditoria_global` | `id_auditoria` | `BIGINT IDENTITY(1,1)` | Bitácora inmutable de acciones críticas del sistema. |
