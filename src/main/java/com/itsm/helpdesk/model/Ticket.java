package com.itsm.helpdesk.model;

import java.time.Duration;
import java.time.LocalDateTime;

public class Ticket {
 private Integer reglaAplicada; public Integer getReglaAplicada(){return reglaAplicada;} public void setReglaAplicada(Integer x){reglaAplicada=x;} private Integer idServicio; public Integer getIdServicio(){return idServicio;} public void setIdServicio(Integer v){idServicio=v;}

    private int idTicket;
    private String codigoTicket;
    private String titulo;
    private String descripcion;
    private String tipo;
    private String impacto;
    private String urgencia;
    private String prioridad;
    private String estado;
    private int idSolicitante;
    private String solicitanteNombre;
    private int idOficina;
    private String oficinaNombre;
    private int idCategoria;
    private String categoriaNombre;
    private Integer idSubcategoria;
    private String subcategoriaNombre;
    private int idNivelActual;
    private String nivelCodigo;
    private String nivelNombre;
    private Integer idTecnicoAsignado;
    private String tecnicoNombre;
    private int idSla;
    private String slaNombre;
    private LocalDateTime fechaRegistro;
    private LocalDateTime fechaPrimeraRespuesta;
    private LocalDateTime fechaAsignacion;
    private LocalDateTime fechaResolucion;
    private LocalDateTime fechaCierre;
    private LocalDateTime fechaLimiteRespuesta;
    private LocalDateTime fechaLimiteResolucion;
    private int minutosPausados;
    private boolean slaPausado;
    private String solucionFinal;

    public String getEstadoSlaVisual() {
        if ("RESUELTO".equals(estado) || "CERRADO".equals(estado)) {
            if (fechaResolucion != null && fechaLimiteResolucion != null && fechaResolucion.isAfter(fechaLimiteResolucion)) {
                return "VENCIDO";
            }
            return "CUMPLIDO";
        }
        if (slaPausado) return "PAUSADO";
        if (fechaLimiteResolucion == null) return "CUMPLIDO";
        LocalDateTime ahora = LocalDateTime.now();
        if (ahora.isAfter(fechaLimiteResolucion)) return "VENCIDO";
        long minRestantes = Duration.between(ahora, fechaLimiteResolucion).toMinutes();
        if (minRestantes <= 45) return "PROXIMO_VENCER";
        return "EN_TIEMPO";
    }

    public int getIdTicket() { return idTicket; }
    public void setIdTicket(int idTicket) { this.idTicket = idTicket; }
    public String getCodigoTicket() { return codigoTicket; }
    public void setCodigoTicket(String codigoTicket) { this.codigoTicket = codigoTicket; }
    public String getTitulo() { return titulo; }
    public void setTitulo(String titulo) { this.titulo = titulo; }
    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }
    public String getTipo() { return tipo; }
    public void setTipo(String tipo) { this.tipo = tipo; }
    public String getImpacto() { return impacto; }
    public void setImpacto(String impacto) { this.impacto = impacto; }
    public String getUrgencia() { return urgencia; }
    public void setUrgencia(String urgencia) { this.urgencia = urgencia; }
    public String getPrioridad() { return prioridad; }
    public void setPrioridad(String prioridad) { this.prioridad = prioridad; }
    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }
    public int getIdSolicitante() { return idSolicitante; }
    public void setIdSolicitante(int idSolicitante) { this.idSolicitante = idSolicitante; }
    public String getSolicitanteNombre() { return solicitanteNombre; }
    public void setSolicitanteNombre(String solicitanteNombre) { this.solicitanteNombre = solicitanteNombre; }
    public int getIdOficina() { return idOficina; }
    public void setIdOficina(int idOficina) { this.idOficina = idOficina; }
    public String getOficinaNombre() { return oficinaNombre; }
    public void setOficinaNombre(String oficinaNombre) { this.oficinaNombre = oficinaNombre; }
    public int getIdCategoria() { return idCategoria; }
    public void setIdCategoria(int idCategoria) { this.idCategoria = idCategoria; }
    public String getCategoriaNombre() { return categoriaNombre; }
    public void setCategoriaNombre(String categoriaNombre) { this.categoriaNombre = categoriaNombre; }
    public Integer getIdSubcategoria() { return idSubcategoria; }
    public void setIdSubcategoria(Integer idSubcategoria) { this.idSubcategoria = idSubcategoria; }
    public String getSubcategoriaNombre() { return subcategoriaNombre; }
    public void setSubcategoriaNombre(String subcategoriaNombre) { this.subcategoriaNombre = subcategoriaNombre; }
    public int getIdNivelActual() { return idNivelActual; }
    public void setIdNivelActual(int idNivelActual) { this.idNivelActual = idNivelActual; }
    public String getNivelCodigo() { return nivelCodigo; }
    public void setNivelCodigo(String nivelCodigo) { this.nivelCodigo = nivelCodigo; }
    public String getNivelNombre() { return nivelNombre; }
    public void setNivelNombre(String nivelNombre) { this.nivelNombre = nivelNombre; }
    public Integer getIdTecnicoAsignado() { return idTecnicoAsignado; }
    public void setIdTecnicoAsignado(Integer idTecnicoAsignado) { this.idTecnicoAsignado = idTecnicoAsignado; }
    public String getTecnicoNombre() { return tecnicoNombre; }
    public void setTecnicoNombre(String tecnicoNombre) { this.tecnicoNombre = tecnicoNombre; }
    public int getIdSla() { return idSla; }
    public void setIdSla(int idSla) { this.idSla = idSla; }
    public String getSlaNombre() { return slaNombre; }
    public void setSlaNombre(String slaNombre) { this.slaNombre = slaNombre; }
    public LocalDateTime getFechaRegistro() { return fechaRegistro; }
    public void setFechaRegistro(LocalDateTime fechaRegistro) { this.fechaRegistro = fechaRegistro; }
    public LocalDateTime getFechaPrimeraRespuesta() { return fechaPrimeraRespuesta; }
    public void setFechaPrimeraRespuesta(LocalDateTime fechaPrimeraRespuesta) { this.fechaPrimeraRespuesta = fechaPrimeraRespuesta; }
    public LocalDateTime getFechaAsignacion() { return fechaAsignacion; }
    public void setFechaAsignacion(LocalDateTime fechaAsignacion) { this.fechaAsignacion = fechaAsignacion; }
    public LocalDateTime getFechaResolucion() { return fechaResolucion; }
    public void setFechaResolucion(LocalDateTime fechaResolucion) { this.fechaResolucion = fechaResolucion; }
    public LocalDateTime getFechaCierre() { return fechaCierre; }
    public void setFechaCierre(LocalDateTime fechaCierre) { this.fechaCierre = fechaCierre; }
    public LocalDateTime getFechaLimiteRespuesta() { return fechaLimiteRespuesta; }
    public void setFechaLimiteRespuesta(LocalDateTime fechaLimiteRespuesta) { this.fechaLimiteRespuesta = fechaLimiteRespuesta; }
    public LocalDateTime getFechaLimiteResolucion() { return fechaLimiteResolucion; }
    public void setFechaLimiteResolucion(LocalDateTime fechaLimiteResolucion) { this.fechaLimiteResolucion = fechaLimiteResolucion; }
    public int getMinutosPausados() { return minutosPausados; }
    public void setMinutosPausados(int minutosPausados) { this.minutosPausados = minutosPausados; }
    public boolean isSlaPausado() { return slaPausado; }
    public void setSlaPausado(boolean slaPausado) { this.slaPausado = slaPausado; }
    public String getSolucionFinal() { return solucionFinal; }
    public void setSolucionFinal(String solucionFinal) { this.solucionFinal = solucionFinal; }
}
