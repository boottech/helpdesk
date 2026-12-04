# Validación y riesgos
- Archivos ZIP originales y esquema SQL inspeccionados; BAK disponible pero no restaurado.
- Faveo: se revisaron los métodos de TeamController y DepartmentController como referencia de gestión de grupos. No se reutilizó código PHP.
- Maven, API Jakarta Servlet 6 y SQL Server no disponibles para compilación integral y pruebas. No se entrega WAR.
- Revisar en copia: conteos de usuarios/tickets antes y después, DBCC CHECKCONSTRAINTS, inicio de sesión, bloqueo de solicitantes, acceso directo a rutas admin, creación de ticket, creación de equipo y membresía, repetición de migración.
- Recuperación: descartar la copia de pruebas y restaurar el respaldo original con otro nombre. No aplicar a producción sin pruebas.
- El código heredado aún requiere auditoría de XSS, CSRF de login/logout, control de último administrador, transacciones de tickets y exportaciones.
