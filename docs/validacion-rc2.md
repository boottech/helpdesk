# RC2 — alcance y validación

- Escalamiento automático una vez por vencimiento de resolución: siguiente nivel activo, sin reiniciar SLA; queda sin asignar para revisión. Actor NULL significa sistema. No escala si no existe nivel superior.
- Alertas por objetivo: umbral de política limitado a 1–89%, 90% y vencimiento; deduplicación por ticket/objetivo/umbral. Aviso al agente y administradores. No se envían alertas preventivas retroactivas después del vencimiento.
- Copia de intervalos y feriados por ticket nuevo. Los tickets históricos sin copia usan calendario actual; no se reconstruye historia inexistente. No incluye editor de versiones ni sincronización transaccional entre cálculo inicial y captura de calendario.
- Reglas adicionales: ESTADO, ASIGNACION, ESCALAMIENTO, SLA_ALERTA y SLA_VENCIDO. Cola persistente, evaluación sobre estado actual del ticket, acciones NOTA y NOTIFICAR. No reasigna equipos en eventos posteriores ni soporta todos los operadores del prompt maestro.
- Navegación diferenciada, menú plegable y estilos compartidos. Se conserva Bootstrap CDN y las vistas originales; no se ha verificado visualmente en navegador. Color de marca fijo para evitar inyección CSS desde configuración.
- Cabeceras HTTP defensivas y configuración TLS segura por defecto. No equivale a auditoría completa de seguridad.

## Resultados
Compilación javac --release 17 de modelos, DAO, servicios sin Servlet, configuración y utilidades independientes: aprobada. SlaSmoke: 3 casos aprobados. CalendarioVersionSmoke: 4 casos aprobados. Maven, Jakarta Servlet API 6, Tomcat y SQL Server no disponibles: compilación integral, JSP, SQL, pruebas de autorización e integración no ejecutadas. No WAR.

## Validación local
1. Restaurar copia de respaldo como itsm_helpdesk_v2_test o instalar limpia. Ejecutar solo el script principal correspondiente.
2. Ejecutar database/pruebas/validar_rc2.sql en copia de pruebas. Revisar errores y restricciones.
3. Configurar JDBC externo y ejecutar mvn clean verify. Desplegar WAR nuevo en Tomcat 10.1.
4. Probar administrador/agente/solicitante, acceso directo a tickets ajenos, CSRF multipart, sesión desactivada y descarga de evidencias.
5. Crear tickets con SLA corto; verificar alertas antes del vencimiento, escalamiento único, historial Sistema, conservación de fechas y cola sin asignar. Repetir ciclo del scheduler y comprobar ausencia de duplicados.
6. Crear reglas para cada evento y verificar notas/notificaciones e historial de ejecución. Cambiar horario/feriado y comprobar que ticket nuevo y anterior conservan sus calendarios respectivos.
7. Revisar menús, modo oscuro, móvil y exportaciones. No promover a producción hasta completar estas pruebas.
