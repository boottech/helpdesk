package com.itsm.helpdesk.dao;

import com.itsm.helpdesk.config.DatabaseConfig;
import com.itsm.helpdesk.model.Interaccion;
import com.itsm.helpdesk.model.Ticket;

import java.sql.*;
import java.util.*;

public class TicketDAO {

    public List<Ticket> listarTickets(String filtroEstado, String filtroPrioridad, String filtroNivel, String busqueda, Integer idSolicitanteSolo) throws SQLException {
        List<Ticket> lista = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
            "SELECT t.*, sol.nombres + ' ' + sol.apellidos AS solicitante_nombre, " +
            "o.nombre AS oficina_nombre, c.nombre AS categoria_nombre, sub.nombre AS subcategoria_nombre, " +
            "n.codigo AS nivel_codigo, n.nombre AS nivel_nombre, " +
            "tec.nombres + ' ' + tec.apellidos AS tecnico_nombre, s.nombre AS sla_nombre " +
            "FROM tickets t " +
            "INNER JOIN usuarios sol ON t.id_solicitante = sol.id_usuario " +
            "INNER JOIN oficinas o ON t.id_oficina = o.id_oficina " +
            "INNER JOIN categorias c ON t.id_categoria = c.id_categoria " +
            "LEFT JOIN categorias sub ON t.id_subcategoria = sub.id_categoria " +
            "INNER JOIN niveles_atencion n ON t.id_nivel_actual = n.id_nivel " +
            "LEFT JOIN usuarios tec ON t.id_tecnico_asignado = tec.id_usuario " +
            "INNER JOIN sla_politicas s ON t.id_sla = s.id_sla WHERE 1=1 "
        );

        List<Object> params = new ArrayList<>();
        if (idSolicitanteSolo != null) {
            sql.append(" AND t.id_tecnico_asignado = ? ");
            params.add(idSolicitanteSolo);
        }
        if (filtroEstado != null && !filtroEstado.isBlank()) {
            sql.append(" AND t.estado = ? ");
            params.add(filtroEstado);
        }
        if (filtroPrioridad != null && !filtroPrioridad.isBlank()) {
            sql.append(" AND t.prioridad = ? ");
            params.add(filtroPrioridad);
        }
        if (filtroNivel != null && !filtroNivel.isBlank()) {
            sql.append(" AND n.codigo = ? ");
            params.add(filtroNivel);
        }
        if (busqueda != null && !busqueda.isBlank()) {
            sql.append(" AND (t.codigo_ticket LIKE ? OR t.titulo LIKE ? OR sol.nombres LIKE ? OR sol.apellidos LIKE ?) ");
            String q = "%" + busqueda.trim() + "%";
            params.add(q); params.add(q); params.add(q); params.add(q);
        }
        sql.append(" ORDER BY t.fecha_registro DESC ");

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(mapTicket(rs));
                }
            }
        }
        return lista;
    }

    public Ticket buscarPorId(int idTicket) throws SQLException {
        String sql = "SELECT t.*, sol.nombres + ' ' + sol.apellidos AS solicitante_nombre, " +
                     "o.nombre AS oficina_nombre, c.nombre AS categoria_nombre, sub.nombre AS subcategoria_nombre, " +
                     "n.codigo AS nivel_codigo, n.nombre AS nivel_nombre, " +
                     "tec.nombres + ' ' + tec.apellidos AS tecnico_nombre, s.nombre AS sla_nombre " +
                     "FROM tickets t " +
                     "INNER JOIN usuarios sol ON t.id_solicitante = sol.id_usuario " +
                     "INNER JOIN oficinas o ON t.id_oficina = o.id_oficina " +
                     "INNER JOIN categorias c ON t.id_categoria = c.id_categoria " +
                     "LEFT JOIN categorias sub ON t.id_subcategoria = sub.id_categoria " +
                     "INNER JOIN niveles_atencion n ON t.id_nivel_actual = n.id_nivel " +
                     "LEFT JOIN usuarios tec ON t.id_tecnico_asignado = tec.id_usuario " +
                     "INNER JOIN sla_politicas s ON t.id_sla = s.id_sla WHERE t.id_ticket = ?";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idTicket);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapTicket(rs);
            }
        }
        return null;
    }

    public int crearTicket(Ticket t) throws SQLException { return crearTicket(t, java.util.Map.of()); }
    public int crearTicket(Ticket t, java.util.Map<Integer,String[]> campos) throws SQLException {
        String sql = "INSERT INTO tickets (codigo_ticket, titulo, descripcion, tipo, impacto, urgencia, prioridad, estado, " +
                     "id_solicitante, id_oficina, id_categoria, id_subcategoria, id_nivel_actual, id_tecnico_asignado, id_sla, " +
                     "fecha_asignacion, fecha_limite_respuesta, fecha_limite_resolucion,id_servicio) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            conn.setAutoCommit(false);
            ps.setString(1, t.getCodigoTicket());
            ps.setString(2, t.getTitulo());
            ps.setString(3, t.getDescripcion());
            ps.setString(4, t.getTipo());
            ps.setString(5, t.getImpacto());
            ps.setString(6, t.getUrgencia());
            ps.setString(7, t.getPrioridad());
            ps.setString(8, t.getEstado());
            ps.setInt(9, t.getIdSolicitante());
            ps.setInt(10, t.getIdOficina());
            ps.setInt(11, t.getIdCategoria());
            if (t.getIdSubcategoria() != null) ps.setInt(12, t.getIdSubcategoria());
            else ps.setNull(12, Types.INTEGER);
            ps.setInt(13, t.getIdNivelActual());
            if (t.getIdTecnicoAsignado() != null) ps.setInt(14, t.getIdTecnicoAsignado());
            else ps.setNull(14, Types.INTEGER);
            ps.setInt(15, t.getIdSla());
            if (t.getFechaAsignacion() != null) ps.setTimestamp(16, Timestamp.valueOf(t.getFechaAsignacion()));
            else ps.setNull(16, Types.TIMESTAMP);
            ps.setTimestamp(17, Timestamp.valueOf(t.getFechaLimiteRespuesta()));
            ps.setTimestamp(18, Timestamp.valueOf(t.getFechaLimiteResolucion()));
            ps.setObject(19,t.getIdServicio());
            ps.executeUpdate();

            try (ResultSet keys = ps.getGeneratedKeys()) {
                if (keys.next()) { int id=keys.getInt(1); try(PreparedStatement extra=conn.prepareStatement("INSERT ticket_campos_valores(id_ticket,id_campo,etiqueta,valor) VALUES(?,?,?,?)")){for(var e:campos.entrySet()){extra.setInt(1,id);extra.setInt(2,e.getKey());extra.setString(3,e.getValue()[0]);extra.setString(4,e.getValue()[1]);extra.addBatch();}extra.executeBatch();} try(PreparedStatement snap=conn.prepareStatement("INSERT ticket_sla_snapshot(id_ticket,id_sla,id_calendario,respuesta_min,resolucion_min,permite_pausa,porcentaje_alerta) SELECT ?,id_sla,id_calendario,tiempo_respuesta_min,tiempo_resolucion_min,permite_pausa,porcentaje_alerta FROM sla_politicas WHERE id_sla=?")){snap.setInt(1,id);snap.setInt(2,t.getIdSla());snap.executeUpdate();} try(PreparedStatement cv=conn.prepareStatement("SELECT id_calendario FROM ticket_sla_snapshot WHERE id_ticket=?")){cv.setInt(1,id);try(ResultSet cr=cv.executeQuery()){if(cr.next())com.itsm.helpdesk.service.CalendarioVersion.fijar(conn,id,cr.getInt(1));}} if(t.getReglaAplicada()!=null){try(PreparedStatement w=conn.prepareStatement("INSERT workflow_ejecuciones(id_ticket,id_regla) VALUES(?,?)")){w.setInt(1,id);w.setInt(2,t.getReglaAplicada());w.executeUpdate();}try(PreparedStatement w=conn.prepareStatement("INSERT notificaciones(id_usuario_destino,id_ticket,titulo,mensaje) SELECT ?,?,N'Automatización',valor FROM workflow_acciones WHERE id_regla=? AND accion='NOTIFICAR'")){w.setObject(1,t.getIdTecnicoAsignado());w.setInt(2,id);w.setInt(3,t.getReglaAplicada());w.executeUpdate();}try(PreparedStatement w=conn.prepareStatement("INSERT ticket_interacciones(id_ticket,id_usuario,tipo_interaccion,mensaje,es_privado) SELECT ?,?, 'NOTA_INTERNA',valor,1 FROM workflow_acciones WHERE id_regla=? AND accion='NOTA'")){w.setInt(1,id);w.setObject(2,t.getIdTecnicoAsignado());w.setInt(3,t.getReglaAplicada());w.executeUpdate();}} conn.commit(); return id; }
            }
        }
        return 0;
    }

    public void agregarInteraccion(int idTicket, int idUsuario, String tipo, String mensaje, boolean esPrivado) throws SQLException {
        String sql = "INSERT INTO ticket_interacciones (id_ticket, id_usuario, tipo_interaccion, mensaje, es_privado) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idTicket);
            ps.setInt(2, idUsuario);
            ps.setString(3, tipo);
            ps.setString(4, mensaje);
            ps.setBoolean(5, esPrivado);
            ps.executeUpdate();
        }
    }

    public List<Interaccion> listarInteracciones(int idTicket, boolean incluirPrivadas) throws SQLException {
        List<Interaccion> lista = new ArrayList<>();
        String sql = "SELECT i.*, u.nombres + ' ' + u.apellidos AS usuario_nombre, r.nombre AS rol_nombre " +
                     "FROM ticket_interacciones i " +
                     "INNER JOIN usuarios u ON i.id_usuario = u.id_usuario " +
                     "INNER JOIN roles r ON u.id_rol = r.id_rol " +
                     "WHERE i.id_ticket = ? " + (incluirPrivadas ? "" : " AND i.es_privado = 0 ") +
                     "ORDER BY i.fecha_registro ASC";

        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idTicket);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Interaccion item = new Interaccion();
                    item.setIdInteraccion(rs.getInt("id_interaccion"));
                    item.setIdTicket(rs.getInt("id_ticket"));
                    item.setIdUsuario(rs.getInt("id_usuario"));
                    item.setUsuarioNombre(rs.getString("usuario_nombre"));
                    item.setRolNombre(rs.getString("rol_nombre"));
                    item.setTipoInteraccion(rs.getString("tipo_interaccion"));
                    item.setMensaje(rs.getString("mensaje"));
                    item.setEsPrivado(rs.getBoolean("es_privado"));
                    item.setFechaRegistro(rs.getTimestamp("fecha_registro").toLocalDateTime());
                    lista.add(item);
                }
            }
        }
        return lista;
    }

    public List<Map<String, Object>> listarEscalamientos(int idTicket) throws SQLException {
        List<Map<String, Object>> lista = new ArrayList<>();
        String sql = "SELECT e.*, no.codigo AS nivel_origen, nd.codigo AS nivel_destino, " +
                     "COALESCE(u.nombres + ' ' + u.apellidos,N'Sistema') AS ejecutor_nombre, " +
                     "td.nombres + ' ' + td.apellidos AS tecnico_destino_nombre " +
                     "FROM ticket_escalamientos e " +
                     "INNER JOIN niveles_atencion no ON e.id_nivel_origen = no.id_nivel " +
                     "INNER JOIN niveles_atencion nd ON e.id_nivel_destino = nd.id_nivel " +
                     "LEFT JOIN usuarios u ON e.id_usuario_ejecutor = u.id_usuario " +
                     "LEFT JOIN usuarios td ON e.id_tecnico_destino = td.id_usuario " +
                     "WHERE e.id_ticket = ? ORDER BY e.fecha_escalamiento ASC";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idTicket);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> m = new HashMap<>();
                    m.put("nivelOrigen", rs.getString("nivel_origen"));
                    m.put("nivelDestino", rs.getString("nivel_destino"));
                    m.put("ejecutor", rs.getString("ejecutor_nombre"));
                    m.put("tecnicoDestino", rs.getString("tecnico_destino_nombre"));
                    m.put("motivo", rs.getString("motivo"));
                    m.put("minutos", rs.getInt("minutos_en_nivel_origen"));
                    m.put("fecha", rs.getTimestamp("fecha_escalamiento").toLocalDateTime());
                    lista.add(m);
                }
            }
        }
        return lista;
    }

    public int generarSiguienteCorrelativo() throws SQLException {
        String sql = "SELECT ISNULL(MAX(id_ticket), 0) + 1 FROM tickets";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        }
        return 1;
    }

    private Ticket mapTicket(ResultSet rs) throws SQLException {
        Ticket t = new Ticket();
        t.setIdTicket(rs.getInt("id_ticket"));
        t.setCodigoTicket(rs.getString("codigo_ticket"));
        t.setTitulo(rs.getString("titulo"));
        t.setDescripcion(rs.getString("descripcion"));
        t.setTipo(rs.getString("tipo"));
        t.setImpacto(rs.getString("impacto"));
        t.setUrgencia(rs.getString("urgencia"));
        t.setPrioridad(rs.getString("prioridad"));
        t.setEstado(rs.getString("estado"));
        t.setIdSolicitante(rs.getInt("id_solicitante"));
        t.setSolicitanteNombre(rs.getString("solicitante_nombre"));
        t.setIdOficina(rs.getInt("id_oficina"));
        t.setOficinaNombre(rs.getString("oficina_nombre"));
        t.setIdCategoria(rs.getInt("id_categoria"));
        t.setCategoriaNombre(rs.getString("categoria_nombre"));
        int sub = rs.getInt("id_subcategoria");
        if (!rs.wasNull()) t.setIdSubcategoria(sub);
        t.setSubcategoriaNombre(rs.getString("subcategoria_nombre"));
        t.setIdNivelActual(rs.getInt("id_nivel_actual"));
        t.setNivelCodigo(rs.getString("nivel_codigo"));
        t.setNivelNombre(rs.getString("nivel_nombre"));
        int tec = rs.getInt("id_tecnico_asignado");
        if (!rs.wasNull()) t.setIdTecnicoAsignado(tec);
        t.setTecnicoNombre(rs.getString("tecnico_nombre"));
        t.setIdSla(rs.getInt("id_sla"));
        t.setSlaNombre(rs.getString("sla_nombre"));
        Timestamp fReg = rs.getTimestamp("fecha_registro");
        if (fReg != null) t.setFechaRegistro(fReg.toLocalDateTime());
        Timestamp fResp = rs.getTimestamp("fecha_primera_respuesta");
        if (fResp != null) t.setFechaPrimeraRespuesta(fResp.toLocalDateTime());
        Timestamp fAsig = rs.getTimestamp("fecha_asignacion");
        if (fAsig != null) t.setFechaAsignacion(fAsig.toLocalDateTime());
        Timestamp fRes = rs.getTimestamp("fecha_resolucion");
        if (fRes != null) t.setFechaResolucion(fRes.toLocalDateTime());
        Timestamp fLimResp = rs.getTimestamp("fecha_limite_respuesta");
        if (fLimResp != null) t.setFechaLimiteRespuesta(fLimResp.toLocalDateTime());
        Timestamp fLimRes = rs.getTimestamp("fecha_limite_resolucion");
        if (fLimRes != null) t.setFechaLimiteResolucion(fLimRes.toLocalDateTime());
        t.setMinutosPausados(rs.getInt("minutos_pausados"));
        t.setSlaPausado(rs.getBoolean("sla_pausado"));
        t.setSolucionFinal(rs.getString("solucion_final"));
        return t;
    }
}
