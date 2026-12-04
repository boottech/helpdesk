package com.itsm.helpdesk.service;

import com.itsm.helpdesk.config.DatabaseConfig;
import com.itsm.helpdesk.dao.CatalogoDAO;
import com.itsm.helpdesk.dao.TicketDAO;
import com.itsm.helpdesk.dao.UsuarioDAO;
import com.itsm.helpdesk.model.SlaPolitica;
import com.itsm.helpdesk.model.Ticket;

import java.sql.*;
import java.time.Duration;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

public class TicketWorkflowService {
    private final TicketDAO ticketDAO = new TicketDAO();
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();
    private final CatalogoDAO catalogoDAO = new CatalogoDAO();
    private final SlaCalculatorService slaService = new SlaCalculatorService();

    public int registrarNuevoTicket(Ticket t, boolean autoAsignar, String ip, int ejecutor, java.util.Map<Integer,String[]> campos) throws SQLException {
        int correlativo = ticketDAO.generarSiguienteCorrelativo();
        t.setCodigoTicket(String.format("TK-%d-%04d", java.time.Year.now().getValue(), correlativo));
        t.setPrioridad(slaService.calcularPrioridadITIL(t.getImpacto(), t.getUrgencia()));

        SlaPolitica sla = slaService.seleccionarPoliticaSla(t.getPrioridad(),t.getIdCategoria(),t.getIdOficina(),t.getTipo());
        t.setIdSla(sla.getIdSla());

        LocalDateTime ahora = LocalDateTime.now();
        t.setFechaLimiteRespuesta(slaService.calcularVencimientoLaboral(ahora, sla.getTiempoRespuestaMin(), sla.getIdCalendario()));
        t.setFechaLimiteResolucion(slaService.calcularVencimientoLaboral(ahora, sla.getTiempoResolucionMin(), sla.getIdCalendario()));

        if (t.getIdNivelActual() == 0) t.setIdNivelActual(1);
        t.setEstado("PENDIENTE_ASIGNACION");

        Integer elegido=new com.itsm.helpdesk.dao.ExtensionDAO().agente(t);
        if(elegido!=null){t.setIdTecnicoAsignado(elegido);t.setEstado("ASIGNADO");t.setFechaAsignacion(ahora);}
        else if (autoAsignar) {
            List<Map<String, Object>> tecnicos = usuarioDAO.listarTecnicosActivos();
            for (Map<String, Object> tec : tecnicos) {
                if ((int) tec.get("idNivel") == t.getIdNivelActual()) {
                    t.setIdTecnicoAsignado((int) tec.get("idUsuario"));
                    t.setEstado("ASIGNADO");
                    t.setFechaAsignacion(ahora);
                    break;
                }
            }
        }

        int idGenerado = ticketDAO.crearTicket(t,campos);
        ticketDAO.agregarInteraccion(idGenerado, ejecutor, "COMENTARIO", "Ticket registrado en la plataforma.", false);

        if (t.getIdTecnicoAsignado() != null) {
            crearNotificacion(t.getIdTecnicoAsignado(), idGenerado,
                "Nuevo ticket asignado: " + t.getCodigoTicket(),
                "Se te ha asignado el ticket '" + t.getTitulo() + "' con prioridad " + t.getPrioridad() + ".");
        }

        catalogoDAO.registrarAuditoria(ejecutor, "tickets", String.valueOf(idGenerado),
            "CREAR_TICKET", "Código: " + t.getCodigoTicket() + " | Prioridad: " + t.getPrioridad(), ip);
        return idGenerado;
    }

    public void cambiarEstadoTicket(int idTicket, String nuevoEstado, String comentario, int idUsuarioEjecutor, String ip) throws SQLException {
        Ticket actual = ticketDAO.buscarPorId(idTicket);
        if (actual == null) throw new SQLException("Ticket no encontrado");

        try (Connection conn = DatabaseConfig.getConnection()) {
            conn.setAutoCommit(false);
            try {
                boolean permitePausa=false; int calendario=0; 
                try(PreparedStatement ps=conn.prepareStatement("SELECT permite_pausa,id_calendario FROM ticket_sla_snapshot WHERE id_ticket=? UNION ALL SELECT permite_pausa,id_calendario FROM sla_politicas WHERE id_sla=? AND NOT EXISTS(SELECT 1 FROM ticket_sla_snapshot WHERE id_ticket=?)")){ps.setInt(1,idTicket);ps.setInt(2,actual.getIdSla());ps.setInt(3,idTicket);try(ResultSet rs=ps.executeQuery()){if(rs.next()){permitePausa=rs.getBoolean(1);calendario=rs.getInt(2);}}}
                boolean debePausar = permitePausa && ("EN_ESPERA_USUARIO".equals(nuevoEstado) || "EN_ESPERA_TERCEROS".equals(nuevoEstado));
                if(debePausar && (comentario==null || comentario.isBlank()))throw new SQLException("Justificación requerida");
                if (debePausar && !actual.isSlaPausado()) {
                    try (PreparedStatement psPausa = conn.prepareStatement(
                        "INSERT INTO ticket_sla_pausas (id_ticket, id_usuario, motivo) VALUES (?, ?, ?)")) {
                        psPausa.setInt(1, idTicket);
                        psPausa.setInt(2, idUsuarioEjecutor);
                        psPausa.setString(3, comentario);
                        psPausa.executeUpdate();
                    }
                    try (PreparedStatement psUpd = conn.prepareStatement(
                        "UPDATE tickets SET estado = ?, sla_pausado = 1 WHERE id_ticket = ?")) {
                        psUpd.setString(1, nuevoEstado);
                        psUpd.setInt(2, idTicket);
                        psUpd.executeUpdate();
                    }
                } else if (!debePausar && actual.isSlaPausado()) {
                    int minPausa = 0;
                    try (PreparedStatement psGet = conn.prepareStatement(
                        "SELECT TOP 1 id_pausa, fecha_inicio FROM ticket_sla_pausas WHERE id_ticket = ? AND fecha_fin IS NULL ORDER BY id_pausa DESC")) {
                        psGet.setInt(1, idTicket);
                        try (ResultSet rs = psGet.executeQuery()) {
                            if (rs.next()) {
                                int idPausa = rs.getInt("id_pausa");
                                LocalDateTime fIni = rs.getTimestamp("fecha_inicio").toLocalDateTime();
                                minPausa = CalendarioVersion.ticket(conn,idTicket,calendario).minutos(fIni,LocalDateTime.now()); if(actual.getFechaLimiteResolucion()!=null && !fIni.isBefore(actual.getFechaLimiteResolucion()))minPausa=0;
                                try (PreparedStatement psClosePausa = conn.prepareStatement(
                                    "UPDATE ticket_sla_pausas SET fecha_fin = SYSDATETIME(), minutos_duracion = ? WHERE id_pausa = ?")) {
                                    psClosePausa.setInt(1, minPausa);
                                    psClosePausa.setInt(2, idPausa);
                                    psClosePausa.executeUpdate();
                                }
                            }
                        }
                    }
                    try (PreparedStatement psReanudar = conn.prepareStatement(
                        "UPDATE tickets SET estado = ?, sla_pausado = 0, minutos_pausados = minutos_pausados + ?, " +
                        "fecha_limite_resolucion = ? WHERE id_ticket = ?")) {
                        psReanudar.setString(1, nuevoEstado);
                        psReanudar.setInt(2, minPausa);
                        psReanudar.setTimestamp(3,Timestamp.valueOf(CalendarioVersion.ticket(conn,idTicket,calendario).vencer(actual.getFechaLimiteResolucion(),minPausa)));
                        psReanudar.setInt(4, idTicket);
                        psReanudar.executeUpdate();
                    }
                } else {
                    String extraSql = "";
                    if ("RESUELTO".equals(nuevoEstado)) {
                        extraSql = ", fecha_resolucion = SYSDATETIME(), solucion_final = ? ";
                    } else if ("CERRADO".equals(nuevoEstado)) {
                        extraSql = ", fecha_cierre = SYSDATETIME() ";
                    }
                    
                    String sql = "UPDATE tickets SET estado = ? " + extraSql + " WHERE id_ticket = ?";
                    try (PreparedStatement ps = conn.prepareStatement(sql)) {
                        ps.setString(1, nuevoEstado);
                        if ("RESUELTO".equals(nuevoEstado)) {
                            ps.setString(2, comentario);
                            ps.setInt(3, idTicket);
                        } else {
                            ps.setInt(2, idTicket);
                        }
                        ps.executeUpdate();
                    }
                }
                if ("RESUELTO".equals(nuevoEstado) || "CERRADO".equals(nuevoEstado)) {
                    try(PreparedStatement ps=conn.prepareStatement("RESUELTO".equals(nuevoEstado)?"UPDATE tickets SET fecha_resolucion=COALESCE(fecha_resolucion,SYSDATETIME()),solucion_final=? WHERE id_ticket=?":"UPDATE tickets SET fecha_cierre=COALESCE(fecha_cierre,SYSDATETIME()) WHERE id_ticket=?")){if("RESUELTO".equals(nuevoEstado)){ps.setString(1,comentario);ps.setInt(2,idTicket);}else ps.setInt(1,idTicket);ps.executeUpdate();}
                }
                Eventos.encolar(conn,idTicket,"ESTADO");
                conn.commit();
            } catch (SQLException ex) {
                conn.rollback();
                throw ex;
            }
        }

        ticketDAO.agregarInteraccion(idTicket, idUsuarioEjecutor,
            "RESUELTO".equals(nuevoEstado) ? "SOLUCION" : "CAMBIO_ESTADO",
            "Estado actualizado a [" + nuevoEstado + "]: " + comentario, false);

        crearNotificacion(actual.getIdSolicitante(), idTicket,
            "Actualización en ticket " + actual.getCodigoTicket(),
            "Tu ticket pasó a estado " + nuevoEstado + ".");

        catalogoDAO.registrarAuditoria(idUsuarioEjecutor, "tickets", String.valueOf(idTicket),
            "CAMBIO_ESTADO", actual.getEstado() + " -> " + nuevoEstado, ip);
    }

    public void escalarTicket(int idTicket, int idNivelDestino, Integer idTecnicoDestino, String motivo, int idUsuarioEjecutor, String ip) throws SQLException {
        Ticket actual = ticketDAO.buscarPorId(idTicket);
        if (actual == null) throw new SQLException("Ticket no encontrado");

        LocalDateTime ref = actual.getFechaAsignacion() != null ? actual.getFechaAsignacion() : actual.getFechaRegistro();
        int minEnNivel = (int) Math.max(1, Duration.between(ref, LocalDateTime.now()).toMinutes());

        try (Connection conn = DatabaseConfig.getConnection()) {
            conn.setAutoCommit(false);
            try {
                try (PreparedStatement psEsc = conn.prepareStatement(
                    "INSERT INTO ticket_escalamientos (id_ticket, id_nivel_origen, id_nivel_destino, id_tecnico_origen, id_tecnico_destino, id_usuario_ejecutor, motivo, minutos_en_nivel_origen) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?)")) {
                    psEsc.setInt(1, idTicket);
                    psEsc.setInt(2, actual.getIdNivelActual());
                    psEsc.setInt(3, idNivelDestino);
                    if (actual.getIdTecnicoAsignado() != null) psEsc.setInt(4, actual.getIdTecnicoAsignado());
                    else psEsc.setNull(4, Types.INTEGER);
                    if (idTecnicoDestino != null && idTecnicoDestino > 0) psEsc.setInt(5, idTecnicoDestino);
                    else psEsc.setNull(5, Types.INTEGER);
                    psEsc.setInt(6, idUsuarioEjecutor);
                    psEsc.setString(7, motivo);
                    psEsc.setInt(8, minEnNivel);
                    psEsc.executeUpdate();
                }

                try (PreparedStatement psUpd = conn.prepareStatement(
                    "UPDATE tickets SET id_nivel_actual = ?, id_tecnico_asignado = ?, estado = 'ESCALADO', fecha_asignacion = SYSDATETIME() WHERE id_ticket = ?")) {
                    psUpd.setInt(1, idNivelDestino);
                    if (idTecnicoDestino != null && idTecnicoDestino > 0) psUpd.setInt(2, idTecnicoDestino);
                    else psUpd.setNull(2, Types.INTEGER);
                    psUpd.setInt(3, idTicket);
                    psUpd.executeUpdate();
                }
                Eventos.encolar(conn,idTicket,"ESCALAMIENTO");
                conn.commit();
            } catch (SQLException e) {
                conn.rollback();
                throw e;
            }
        }

        ticketDAO.agregarInteraccion(idTicket, idUsuarioEjecutor, "NOTA_INTERNA",
            "Ticket escalado a nivel N" + idNivelDestino + ". Motivo: " + motivo, true);

        if (idTecnicoDestino != null && idTecnicoDestino > 0) {
            crearNotificacion(idTecnicoDestino, idTicket,
                "Ticket escalado recibido: " + actual.getCodigoTicket(),
                "Se te ha escalado el ticket '" + actual.getTitulo() + "'.");
        }

        catalogoDAO.registrarAuditoria(idUsuarioEjecutor, "tickets", String.valueOf(idTicket),
            "ESCALAMIENTO", "Nivel origen: " + actual.getIdNivelActual() + " -> Nivel destino: " + idNivelDestino, ip);
    }

    public void asignarTecnico(int idTicket, int idTecnico, int idUsuarioEjecutor, String ip) throws SQLException {
        Ticket actual = ticketDAO.buscarPorId(idTicket);
        String sql = "UPDATE tickets SET id_tecnico_asignado = ?, estado = 'ASIGNADO', fecha_asignacion = SYSDATETIME() WHERE id_ticket = ?";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idTecnico);
            ps.setInt(2, idTicket);
            ps.executeUpdate();
            Eventos.encolar(conn,idTicket,"ASIGNACION");
        }
        ticketDAO.agregarInteraccion(idTicket, idUsuarioEjecutor, "NOTA_INTERNA", "Ticket asignado al técnico ID #" + idTecnico, true);
        if (actual != null) {
            crearNotificacion(idTecnico, idTicket, "Ticket asignado: " + actual.getCodigoTicket(), actual.getTitulo());
        }
        catalogoDAO.registrarAuditoria(idUsuarioEjecutor, "tickets", String.valueOf(idTicket), "ASIGNAR_TECNICO", "Técnico ID: " + idTecnico, ip);
    }

    public void crearNotificacion(int idUsuarioDestino, Integer idTicket, String titulo, String mensaje) {
        String sql = "INSERT INTO notificaciones (id_usuario_destino, id_ticket, titulo, mensaje) VALUES (?, ?, ?, ?)";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idUsuarioDestino);
            if (idTicket != null) ps.setInt(2, idTicket);
            else ps.setNull(2, Types.INTEGER);
            ps.setString(3, titulo);
            ps.setString(4, mensaje);
            ps.executeUpdate();
        } catch (SQLException ignored) {}
    }
}
