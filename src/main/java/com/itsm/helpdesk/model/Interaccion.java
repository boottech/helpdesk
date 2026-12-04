package com.itsm.helpdesk.model;

import java.time.LocalDateTime;

public class Interaccion {
    private int idInteraccion;
    private int idTicket;
    private int idUsuario;
    private String usuarioNombre;
    private String rolNombre;
    private String tipoInteraccion;
    private String mensaje;
    private boolean esPrivado;
    private LocalDateTime fechaRegistro;

    public int getIdInteraccion() { return idInteraccion; }
    public void setIdInteraccion(int idInteraccion) { this.idInteraccion = idInteraccion; }
    public int getIdTicket() { return idTicket; }
    public void setIdTicket(int idTicket) { this.idTicket = idTicket; }
    public int getIdUsuario() { return idUsuario; }
    public void setIdUsuario(int idUsuario) { this.idUsuario = idUsuario; }
    public String getUsuarioNombre() { return usuarioNombre; }
    public void setUsuarioNombre(String usuarioNombre) { this.usuarioNombre = usuarioNombre; }
    public String getRolNombre() { return rolNombre; }
    public void setRolNombre(String rolNombre) { this.rolNombre = rolNombre; }
    public String getTipoInteraccion() { return tipoInteraccion; }
    public void setTipoInteraccion(String tipoInteraccion) { this.tipoInteraccion = tipoInteraccion; }
    public String getMensaje() { return mensaje; }
    public void setMensaje(String mensaje) { this.mensaje = mensaje; }
    public boolean isEsPrivado() { return esPrivado; }
    public void setEsPrivado(boolean esPrivado) { this.esPrivado = esPrivado; }
    public LocalDateTime getFechaRegistro() { return fechaRegistro; }
    public void setFechaRegistro(LocalDateTime fechaRegistro) { this.fechaRegistro = fechaRegistro; }
}
