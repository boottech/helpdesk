# Casos de Prueba Funcionales y de Seguridad

| ID | Módulo | Caso de Prueba | Resultado Esperado |
| :--- | :--- | :--- | :--- |
| CP-01 | Seguridad / Login | Ingresar con `admin` / `Admin@2026` | Validación PBKDF2 exitosa, creación de sesión y redirección a `/dashboard`. |
| CP-02 | Control de Acceso | Iniciar sesión como `usuario1` e intentar entrar a `/admin` | El filtro `AuthFilter` bloquea el acceso con HTTP `403 Forbidden`. |
| CP-03 | Tickets + SLA | Crear incidente con Impacto `ALTO` y Urgencia `ALTA` | Prioridad calculada `CRITICA`, asignación automática a técnico N1 y cálculo de vencimiento laboral. |
| CP-04 | Pausas SLA | Cambiar ticket a `EN_ESPERA_USUARIO` y luego a `EN_ATENCION` | Se registra pausa en `ticket_sla_pausas` y se extienden los minutos pausados en `fecha_limite_resolucion`. |
| CP-05 | Escalamiento N1→N2 | Escalar ticket desde N1 hacia `tecnico2` (N2) con motivo | Se guarda historial en `ticket_escalamientos`, cambia nivel a `N2` y notifica al técnico destino. |
| CP-06 | Reportes | Hacer clic en **Exportar CSV** o **Exportar Excel** | Descarga inmediata del archivo con todos los tickets y estados SLA reales de SQL Server. |
| CP-07 | Personalización | Cambiar nombre del sistema y color institucional en `/admin` | Se actualiza `configuracion_sistema` mediante `MERGE` T-SQL y se refleja en toda la interfaz. |
