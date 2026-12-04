# Diagrama Entidad-Relación (Microsoft SQL Server — `itsm_helpdesk`)

```mermaid
erDiagram
    ROLES ||--o{ ROL_PERMISOS : tiene
    PERMISOS ||--o{ ROL_PERMISOS : asignado_a
    ROLES ||--o{ USUARIOS : clasifica
    OFICINAS ||--o{ OFICINAS : sub_unidad
    OFICINAS ||--o{ USUARIOS : pertenece
    USUARIOS ||--o| TECNICOS_PERFIL : perfil_soporte
    NIVELES_ATENCION ||--o{ TECNICOS_PERFIL : agrupa
    CALENDARIOS ||--o{ CALENDARIO_HORARIOS : define
    CALENDARIOS ||--o{ CALENDARIO_FERIADOS : excluye
    CALENDARIOS ||--o{ SLA_POLITICAS : rige
    SLA_POLITICAS ||--o{ TICKETS : regula
    USUARIOS ||--o{ TICKETS : solicita
    USUARIOS ||--o{ TICKETS : atiende
    OFICINAS ||--o{ TICKETS : origina
    CATEGORIAS ||--o{ TICKETS : clasifica
    NIVELES_ATENCION ||--o{ TICKETS : nivel_actual
    TICKETS ||--o{ TICKET_INTERACCIONES : registra
    TICKETS ||--o{ TICKET_ESCALAMIENTOS : escala
    TICKETS ||--o{ TICKET_SLA_PAUSAS : pausa
    TICKETS ||--o{ TICKET_ADJUNTOS : adjunta
    USUARIOS ||--o{ NOTIFICACIONES : recibe
    USUARIOS ||--o{ AUDITORIA_GLOBAL : ejecuta
```
