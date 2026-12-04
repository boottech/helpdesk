package com.itsm.helpdesk.model;

import java.time.LocalDateTime;
import java.util.HashSet;
import java.util.Set;

public class Usuario {
    private int idUsuario;
    private int idRol;
    private String rolNombre;
    private int idOficina;
    private String oficinaNombre;
    private String nombres;
    private String apellidos;
    private String username;
    private String email;
    private String telefono;
    private String passwordHash;
    private String passwordSalt;
    private boolean activo;
    private LocalDateTime ultimoAcceso;
    private Set<String> permisos = new HashSet<>();

    public String getNombreCompleto() { return nombres + " " + apellidos; }
    public boolean isAdministrador() { return "Administrador del Sistema".equals(rolNombre); }
    public boolean isAgente() { return isAdministrador() || tienePermiso("TICKET_ATENDER"); }
    public boolean tienePermiso(String codigoPermiso) { return permisos != null && permisos.contains(codigoPermiso); }

    public int getIdUsuario() { return idUsuario; }
    public void setIdUsuario(int idUsuario) { this.idUsuario = idUsuario; }
    public int getIdRol() { return idRol; }
    public void setIdRol(int idRol) { this.idRol = idRol; }
    public String getRolNombre() { return rolNombre; }
    public void setRolNombre(String rolNombre) { this.rolNombre = rolNombre; }
    public int getIdOficina() { return idOficina; }
    public void setIdOficina(int idOficina) { this.idOficina = idOficina; }
    public String getOficinaNombre() { return oficinaNombre; }
    public void setOficinaNombre(String oficinaNombre) { this.oficinaNombre = oficinaNombre; }
    public String getNombres() { return nombres; }
    public void setNombres(String nombres) { this.nombres = nombres; }
    public String getApellidos() { return apellidos; }
    public void setApellidos(String apellidos) { this.apellidos = apellidos; }
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getTelefono() { return telefono; }
    public void setTelefono(String telefono) { this.telefono = telefono; }
    public String getPasswordHash() { return passwordHash; }
    public void setPasswordHash(String passwordHash) { this.passwordHash = passwordHash; }
    public String getPasswordSalt() { return passwordSalt; }
    public void setPasswordSalt(String passwordSalt) { this.passwordSalt = passwordSalt; }
    public boolean isActivo() { return activo; }
    public void setActivo(boolean activo) { this.activo = activo; }
    public LocalDateTime getUltimoAcceso() { return ultimoAcceso; }
    public void setUltimoAcceso(LocalDateTime ultimoAcceso) { this.ultimoAcceso = ultimoAcceso; }
    public Set<String> getPermisos() { return permisos; }
    public void setPermisos(Set<String> permisos) { this.permisos = permisos; }
}
