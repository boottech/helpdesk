package com.itsm.helpdesk.model;

public class SlaPolitica {
    private int idSla;
    private String nombre;
    private String prioridad;
    private int tiempoRespuestaMin;
    private int tiempoResolucionMin;
    private int porcentajeAlerta;
    private boolean permitePausa;
    private int idCalendario;
    private boolean activo;

    public int getIdSla() { return idSla; }
    public void setIdSla(int idSla) { this.idSla = idSla; }
    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    public String getPrioridad() { return prioridad; }
    public void setPrioridad(String prioridad) { this.prioridad = prioridad; }
    public int getTiempoRespuestaMin() { return tiempoRespuestaMin; }
    public void setTiempoRespuestaMin(int tiempoRespuestaMin) { this.tiempoRespuestaMin = tiempoRespuestaMin; }
    public int getTiempoResolucionMin() { return tiempoResolucionMin; }
    public void setTiempoResolucionMin(int tiempoResolucionMin) { this.tiempoResolucionMin = tiempoResolucionMin; }
    public int getPorcentajeAlerta() { return porcentajeAlerta; }
    public void setPorcentajeAlerta(int porcentajeAlerta) { this.porcentajeAlerta = porcentajeAlerta; }
    public boolean isPermitePausa() { return permitePausa; }
    public void setPermitePausa(boolean permitePausa) { this.permitePausa = permitePausa; }
    public int getIdCalendario() { return idCalendario; }
    public void setIdCalendario(int idCalendario) { this.idCalendario = idCalendario; }
    public boolean isActivo() { return activo; }
    public void setActivo(boolean activo) { this.activo = activo; }
}
