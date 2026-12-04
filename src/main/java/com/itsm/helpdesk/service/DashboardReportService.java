package com.itsm.helpdesk.service;

import com.itsm.helpdesk.config.DatabaseConfig;
import java.sql.*;
import java.util.*;

public class DashboardReportService {

    public Map<String, Object> obtenerKpisGenerales() throws SQLException {
        Map<String, Object> kpis = new HashMap<>();
        String sql = "SELECT COUNT(*) AS total, " +
                     "SUM(CASE WHEN estado NOT IN ('RESUELTO','CERRADO','CANCELADO') THEN 1 ELSE 0 END) AS abiertos, " +
                     "SUM(CASE WHEN estado IN ('NUEVO','PENDIENTE_ASIGNACION') THEN 1 ELSE 0 END) AS pendientes, " +
                     "SUM(CASE WHEN estado IN ('EN_ATENCION','ASIGNADO','ESCALADO') THEN 1 ELSE 0 END) AS en_atencion, " +
                     "SUM(CASE WHEN estado = 'RESUELTO' THEN 1 ELSE 0 END) AS resueltos, " +
                     "SUM(CASE WHEN estado = 'CERRADO' THEN 1 ELSE 0 END) AS cerrados, " +
                     "SUM(CASE WHEN estado NOT IN ('RESUELTO','CERRADO','CANCELADO') AND SYSDATETIME() > fecha_limite_resolucion THEN 1 ELSE 0 END) AS vencidos, " +
                     "SUM(CASE WHEN estado NOT IN ('RESUELTO','CERRADO','CANCELADO') AND SYSDATETIME() <= fecha_limite_resolucion " +
                     "         AND DATEDIFF(MINUTE, SYSDATETIME(), fecha_limite_resolucion) <= 45 THEN 1 ELSE 0 END) AS por_vencer, " +
                     "ISNULL(AVG(CASE WHEN fecha_primera_respuesta IS NOT NULL THEN DATEDIFF(MINUTE, fecha_registro, fecha_primera_respuesta) END), 0) AS avg_resp_min, " +
                     "ISNULL(AVG(CASE WHEN fecha_resolucion IS NOT NULL THEN DATEDIFF(MINUTE, fecha_registro, fecha_resolucion) END), 0) AS avg_res_min " +
                     "FROM tickets";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                int total = rs.getInt("total");
                int vencidos = rs.getInt("vencidos");
                double cumplimiento = total > 0 ? Math.max(0.0, ((total - vencidos) * 100.0) / total) : 100.0;

                kpis.put("total", total);
                kpis.put("abiertos", rs.getInt("abiertos"));
                kpis.put("pendientes", rs.getInt("pendientes"));
                kpis.put("enAtencion", rs.getInt("en_atencion"));
                kpis.put("resueltos", rs.getInt("resueltos"));
                kpis.put("cerrados", rs.getInt("cerrados"));
                kpis.put("vencidos", vencidos);
                kpis.put("porVencer", rs.getInt("por_vencer"));
                kpis.put("cumplimientoSla", String.format(Locale.US, "%.1f", cumplimiento));
                kpis.put("avgRespMin", rs.getInt("avg_resp_min"));
                kpis.put("avgResMin", rs.getInt("avg_res_min"));
            }
        }
        return kpis;
    }

    public List<Map<String, Object>> agruparPorPrioridad() throws SQLException {
        return ejecutarAgrupacion("SELECT prioridad AS etiqueta, COUNT(*) AS cantidad FROM tickets GROUP BY prioridad");
    }

    public List<Map<String, Object>> agruparPorNivel() throws SQLException {
        return ejecutarAgrupacion(
            "SELECT n.codigo + ' - ' + n.nombre AS etiqueta, COUNT(t.id_ticket) AS cantidad " +
            "FROM niveles_atencion n LEFT JOIN tickets t ON t.id_nivel_actual = n.id_nivel " +
            "GROUP BY n.codigo, n.nombre, n.orden_escalamiento ORDER BY n.orden_escalamiento"
        );
    }

    public List<Map<String, Object>> agruparPorOficina() throws SQLException {
        return ejecutarAgrupacion(
            "SELECT o.nombre AS etiqueta, COUNT(t.id_ticket) AS cantidad " +
            "FROM oficinas o LEFT JOIN tickets t ON t.id_oficina = o.id_oficina " +
            "GROUP BY o.nombre ORDER BY cantidad DESC"
        );
    }

    public List<Map<String, Object>> reporteRendimientoTecnicos() throws SQLException {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT u.nombres + ' ' + u.apellidos AS tecnico, n.codigo AS nivel, " +
                     "COUNT(t.id_ticket) AS asignados, " +
                     "SUM(CASE WHEN t.estado IN ('RESUELTO','CERRADO') THEN 1 ELSE 0 END) AS resueltos, " +
                     "SUM(CASE WHEN t.estado NOT IN ('RESUELTO','CERRADO','CANCELADO') THEN 1 ELSE 0 END) AS pendientes, " +
                     "ISNULL(AVG(CASE WHEN t.fecha_resolucion IS NOT NULL THEN DATEDIFF(MINUTE, t.fecha_registro, t.fecha_resolucion) END), 0) AS promedio_min " +
                     "FROM usuarios u " +
                     "INNER JOIN tecnicos_perfil tp ON u.id_usuario = tp.id_usuario " +
                     "INNER JOIN niveles_atencion n ON tp.id_nivel = n.id_nivel " +
                     "LEFT JOIN tickets t ON t.id_tecnico_asignado = u.id_usuario " +
                     "GROUP BY u.nombres, u.apellidos, n.codigo, n.orden_escalamiento ORDER BY n.orden_escalamiento ASC";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> row = new LinkedHashMap<>();
                row.put("tecnico", rs.getString("tecnico"));
                row.put("nivel", rs.getString("nivel"));
                row.put("asignados", rs.getInt("asignados"));
                row.put("resueltos", rs.getInt("resueltos"));
                row.put("pendientes", rs.getInt("pendientes"));
                row.put("promedioMin", rs.getInt("promedio_min"));
                list.add(row);
            }
        }
        return list;
    }

    private List<Map<String, Object>> ejecutarAgrupacion(String sql) throws SQLException {
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> m = new LinkedHashMap<>();
                m.put("etiqueta", rs.getString("etiqueta"));
                m.put("cantidad", rs.getInt("cantidad"));
                list.add(m);
            }
        }
        return list;
    }
}
