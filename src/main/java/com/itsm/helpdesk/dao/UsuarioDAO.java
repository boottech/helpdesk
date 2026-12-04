package com.itsm.helpdesk.dao;

import com.itsm.helpdesk.config.DatabaseConfig;
import com.itsm.helpdesk.model.Usuario;

import java.sql.*;
import java.util.*;

public class UsuarioDAO {

    public Usuario buscarPorUsername(String username) throws SQLException {
        String sql = "SELECT u.id_usuario, u.id_rol, r.nombre AS rol_nombre, u.id_oficina, o.nombre AS oficina_nombre, " +
                     "u.nombres, u.apellidos, u.username, u.email, u.telefono, u.password_hash, u.password_salt, u.activo " +
                     "FROM usuarios u " +
                     "INNER JOIN roles r ON u.id_rol = r.id_rol " +
                     "INNER JOIN oficinas o ON u.id_oficina = o.id_oficina " +
                     "WHERE u.username = ? OR u.email = ?";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Usuario u = mapUsuario(rs);
                    u.setPermisos(cargarPermisosRol(conn, u.getIdRol()));
                    return u;
                }
            }
        }
        return null;
    }

    private Set<String> cargarPermisosRol(Connection conn, int idRol) throws SQLException {
        Set<String> permisos = new HashSet<>();
        String sql = "SELECT p.codigo FROM permisos p INNER JOIN rol_permisos rp ON p.id_permiso = rp.id_permiso WHERE rp.id_rol = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idRol);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    permisos.add(rs.getString("codigo"));
                }
            }
        }
        return permisos;
    }

    public List<Usuario> listarTodos() throws SQLException {
        List<Usuario> lista = new ArrayList<>();
        String sql = "SELECT u.id_usuario, u.id_rol, r.nombre AS rol_nombre, u.id_oficina, o.nombre AS oficina_nombre, " +
                     "u.nombres, u.apellidos, u.username, u.email, u.telefono, u.password_hash, u.password_salt, u.activo " +
                     "FROM usuarios u " +
                     "INNER JOIN roles r ON u.id_rol = r.id_rol " +
                     "INNER JOIN oficinas o ON u.id_oficina = o.id_oficina " +
                     "ORDER BY u.id_usuario ASC";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(mapUsuario(rs));
            }
        }
        return lista;
    }

    public List<Map<String, Object>> listarTecnicosActivos() throws SQLException {
        List<Map<String, Object>> lista = new ArrayList<>();
        String sql = "SELECT u.id_usuario, u.nombres + ' ' + u.apellidos AS nombre_completo, " +
                     "n.id_nivel, n.codigo AS nivel_codigo, tp.especialidad, tp.estado_disponibilidad, " +
                     "(SELECT COUNT(*) FROM tickets t WHERE t.id_tecnico_asignado = u.id_usuario " +
                     "AND t.estado NOT IN ('RESUELTO','CERRADO','CANCELADO')) AS carga_actual " +
                     "FROM usuarios u " +
                     "INNER JOIN tecnicos_perfil tp ON u.id_usuario = tp.id_usuario " +
                     "INNER JOIN niveles_atencion n ON tp.id_nivel = n.id_nivel " +
                     "WHERE u.activo = 1 AND tp.estado_disponibilidad <> 'INACTIVO' " +
                     "ORDER BY n.orden_escalamiento ASC, carga_actual ASC";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("idUsuario", rs.getInt("id_usuario"));
                m.put("nombreCompleto", rs.getString("nombre_completo"));
                m.put("idNivel", rs.getInt("id_nivel"));
                m.put("nivelCodigo", rs.getString("nivel_codigo"));
                m.put("especialidad", rs.getString("especialidad"));
                m.put("estado", rs.getString("estado_disponibilidad"));
                m.put("cargaActual", rs.getInt("carga_actual"));
                lista.add(m);
            }
        }
        return lista;
    }

    public void crearUsuario(Usuario u) throws SQLException {
        String sql = "INSERT INTO usuarios (id_rol, id_oficina, nombres, apellidos, username, email, telefono, password_hash, password_salt, activo) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 1)";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, u.getIdRol());
            ps.setInt(2, u.getIdOficina());
            ps.setString(3, u.getNombres());
            ps.setString(4, u.getApellidos());
            ps.setString(5, u.getUsername());
            ps.setString(6, u.getEmail());
            ps.setString(7, u.getTelefono());
            ps.setString(8, u.getPasswordHash());
            ps.setString(9, u.getPasswordSalt());
            ps.executeUpdate();
        }
    }

    public void cambiarEstadoUsuario(int idUsuario, boolean activo) throws SQLException {
        String sql = "UPDATE usuarios SET activo = ? WHERE id_usuario = ?";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setBoolean(1, activo);
            ps.setInt(2, idUsuario);
            ps.executeUpdate();
        }
    }
    public void actualizarUsuario(int idUsuario, int idRol, int idOficina, String nombres, String apellidos, String email, String telefono) throws SQLException {
        String sql = "UPDATE usuarios SET id_rol = ?, id_oficina = ?, nombres = ?, apellidos = ?, email = ?, telefono = ? WHERE id_usuario = ?";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idRol);
            ps.setInt(2, idOficina);
            ps.setString(3, nombres.trim());
            ps.setString(4, apellidos.trim());
            ps.setString(5, email.trim());
            ps.setString(6, telefono != null && !telefono.trim().isEmpty() ? telefono.trim() : null);
            ps.setInt(7, idUsuario);
            ps.executeUpdate();
        }
    }

    public void actualizarUltimoAcceso(int idUsuario, String ip) throws SQLException {
        String sqlUpd = "UPDATE usuarios SET ultimo_acceso = SYSDATETIME() WHERE id_usuario = ?";
        String sqlLog = "INSERT INTO sesiones_actividad (id_usuario, accion, ip_origen) VALUES (?, 'LOGIN_EXITOSO', ?)";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps1 = conn.prepareStatement(sqlUpd);
             PreparedStatement ps2 = conn.prepareStatement(sqlLog)) {
            ps1.setInt(1, idUsuario);
            ps1.executeUpdate();
            ps2.setInt(1, idUsuario);
            ps2.setString(2, ip);
            ps2.executeUpdate();
        }
    }

    private Usuario mapUsuario(ResultSet rs) throws SQLException {
        Usuario u = new Usuario();
        u.setIdUsuario(rs.getInt("id_usuario"));
        u.setIdRol(rs.getInt("id_rol"));
        u.setRolNombre(rs.getString("rol_nombre"));
        u.setIdOficina(rs.getInt("id_oficina"));
        u.setOficinaNombre(rs.getString("oficina_nombre"));
        u.setNombres(rs.getString("nombres"));
        u.setApellidos(rs.getString("apellidos"));
        u.setUsername(rs.getString("username"));
        u.setEmail(rs.getString("email"));
        u.setTelefono(rs.getString("telefono"));
        u.setPasswordHash(rs.getString("password_hash"));
        u.setPasswordSalt(rs.getString("password_salt"));
        u.setActivo(rs.getBoolean("activo"));
        return u;
    }
}
