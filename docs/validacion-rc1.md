# Candidato 2.0 RC1

Se amplió la beta: reglas de creación con condiciones AND y acciones de nota/notificación además de asignación a equipo; registro de ejecución; catálogo de servicios y campos por servicio; búsqueda y edición de artículos con historial; snapshot de parámetros SLA para tickets nuevos; pausa en minutos hábiles; scheduler de vencimientos cada minuto; dashboard personal separado del global.

Validado: javac --release 17 para modelos, DAO y servicios sin dependencia Servlet; SlaSmoke: 3 pruebas aprobadas. No se ejecutó SQL Server, Maven, JSP ni Tomcat. No se incluye WAR. Los scripts son acumulativos y requieren validación en una copia restaurada. El snapshot no congela horarios/feriados; las reglas solo se ejecutan al crear, con igualdad AND y primera coincidencia elegible; el scheduler registra vencimientos, no alertas preventivas ni escalamiento automático. La edición y el cambio de publicación registran versiones. No hay rediseño integral ni pruebas de seguridad completas. No es una versión certificada para producción.

Ejecutar únicamente NEXUSITSM_2_FULL.sql para instalación nueva, o NEXUSITSM_1_TO_2.sql seleccionando explícitamente la copia itsm_helpdesk_v2_test para migrar. Respaldar archivos adjuntos y datos. No ejecutar ambos. Ver README para configuración externa y compilación.
