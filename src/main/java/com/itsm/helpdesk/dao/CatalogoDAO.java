package com.itsm.helpdesk.dao;

import com.itsm.helpdesk.config.DatabaseConfig;
import com.itsm.helpdesk.model.SlaPolitica;

import java.sql.*;
import java.util.*;

public class CatalogoDAO {

    public List<Map<String, Object>> listarOficinas() throws SQLException {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT o.id_oficina, o.codigo, o.nombre, o.tipo_unidad, o.ubicacion_fisica, o.activo, p.nombre AS padre_nombre " +
                     "FROM oficinas o LEFT JOIN oficinas p ON o.id_padre = p.id_oficina ORDER BY o.id_oficina ASC";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("idOficina", rs.getInt("id_oficina"));
                m.put("codigo", rs.getString("codigo"));
                m.put("nombre", rs.getString("nombre"));
                m.put("tipoUnidad", rs.getString("tipo_unidad"));
                m.put("ubicacion", rs.getString("ubicacion_fisica"));
                m.put("padre", rs.getString("padre_nombre"));
                m.put("activo", rs.getBoolean("activo"));
                list.add(m);
            }
        }
        return list;
    }

    public void crearOficina(String codigo, String nombre, String tipoUnidad, String ubicacion) throws SQLException {
        String sql = "INSERT INTO oficinas (codigo, nombre, tipo_unidad, ubicacion_fisica, activo) VALUES (?, ?, ?, ?, 1)";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, codigo != null && !codigo.trim().isEmpty() ? codigo.trim().toUpperCase() : "OF-" + (System.currentTimeMillis() % 10000));
            ps.setString(2, nombre.trim());
            ps.setString(3, tipoUnidad != null && !tipoUnidad.trim().isEmpty() ? tipoUnidad.trim() : "UNIDAD");
            ps.setString(4, ubicacion != null && !ubicacion.trim().isEmpty() ? ubicacion.trim() : null);
            ps.executeUpdate();
        }
    }

    public void actualizarOficina(int idOficina, String codigo, String nombre, String tipoUnidad, String ubicacion) throws SQLException {
        String sql = "UPDATE oficinas SET codigo = ?, nombre = ?, tipo_unidad = ?, ubicacion_fisica = ? WHERE id_oficina = ?";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, codigo.trim().toUpperCase());
            ps.setString(2, nombre.trim());
            ps.setString(3, tipoUnidad.trim());
            ps.setString(4, ubicacion != null && !ubicacion.trim().isEmpty() ? ubicacion.trim() : null);
            ps.setInt(5, idOficina);
            ps.executeUpdate();
        }
    }

    public void cambiarEstadoOficina(int idOficina, boolean activo) throws SQLException {
        String sql = "UPDATE oficinas SET activo = ? WHERE id_oficina = ?";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setBoolean(1, activo);
            ps.setInt(2, idOficina);
            ps.executeUpdate();
        }
    }

    public List<Map<String, Object>> listarCategoriasPrincipales() throws SQLException {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT c.id_categoria, c.nombre, c.id_nivel_default, n.codigo AS nivel_codigo " +
                     "FROM categorias c LEFT JOIN niveles_atencion n ON c.id_nivel_default = n.id_nivel " +
                     "WHERE c.id_padre IS NULL AND c.activo = 1 ORDER BY c.id_categoria ASC";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("idCategoria", rs.getInt("id_categoria"));
                m.put("nombre", rs.getString("nombre"));
                m.put("idNivelDefault", rs.getInt("id_nivel_default"));
                m.put("nivelCodigo", rs.getString("nivel_codigo"));
                list.add(m);
            }
        }
        return list;
    }

    public List<Map<String, Object>> listarTodasCategoriasAdmin() throws SQLException {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT c.id_categoria, c.nombre, c.id_nivel_default, c.activo, n.codigo AS nivel_codigo " +
                     "FROM categorias c LEFT JOIN niveles_atencion n ON c.id_nivel_default = n.id_nivel " +
                     "WHERE c.id_padre IS NULL ORDER BY c.id_categoria ASC";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("idCategoria", rs.getInt("id_categoria"));
                m.put("nombre", rs.getString("nombre"));
                m.put("idNivelDefault", rs.getInt("id_nivel_default"));
                m.put("nivelCodigo", rs.getString("nivel_codigo"));
                m.put("activo", rs.getBoolean("activo"));
                list.add(m);
            }
        }
        return list;
    }

    public List<Map<String, Object>> listarSubcategorias() throws SQLException {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT s.id_categoria, s.id_padre, s.nombre, p.nombre AS padre_nombre " +
                     "FROM categorias s INNER JOIN categorias p ON s.id_padre = p.id_categoria " +
                     "WHERE s.id_padre IS NOT NULL AND s.activo = 1 ORDER BY p.nombre ASC, s.nombre ASC";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("idSubcategoria", rs.getInt("id_categoria"));
                m.put("idPadre", rs.getInt("id_padre"));
                m.put("nombre", rs.getString("nombre"));
                m.put("padreNombre", rs.getString("padre_nombre"));
                list.add(m);
            }
        }
        return list;
    }

    public List<Map<String, Object>> listarTodasSubcategoriasAdmin() throws SQLException {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT s.id_categoria, s.id_padre, s.nombre, s.activo, p.nombre AS padre_nombre " +
                     "FROM categorias s INNER JOIN categorias p ON s.id_padre = p.id_categoria " +
                     "WHERE s.id_padre IS NOT NULL ORDER BY p.nombre ASC, s.id_categoria ASC";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("idSubcategoria", rs.getInt("id_categoria"));
                m.put("idPadre", rs.getInt("id_padre"));
                m.put("nombre", rs.getString("nombre"));
                m.put("padreNombre", rs.getString("padre_nombre"));
                m.put("activo", rs.getBoolean("activo"));
                list.add(m);
            }
        }
        return list;
    }

    public void crearCategoria(String nombre, int idNivelDefault) throws SQLException {
        String sql = "INSERT INTO categorias (nombre, id_padre, id_nivel_default, activo) VALUES (?, NULL, ?, 1)";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, nombre.trim());
            ps.setInt(2, idNivelDefault);
            ps.executeUpdate();
        }
    }

    public void actualizarCategoria(int idCategoria, String nombre, int idNivelDefault) throws SQLException {
        String sql = "UPDATE categorias SET nombre = ?, id_nivel_default = ? WHERE id_categoria = ?";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, nombre.trim());
            ps.setInt(2, idNivelDefault);
            ps.setInt(3, idCategoria);
            ps.executeUpdate();
        }
    }

    public void crearSubcategoria(int idPadre, String nombre) throws SQLException {
        String sql = "INSERT INTO categorias (nombre, id_padre, id_nivel_default, activo) " +
                     "SELECT ?, ?, id_nivel_default, 1 FROM categorias WHERE id_categoria = ?";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, nombre.trim());
            ps.setInt(2, idPadre);
            ps.setInt(3, idPadre);
            ps.executeUpdate();
        }
    }

    public void actualizarSubcategoria(int idSubcategoria, int idPadre, String nombre) throws SQLException {
        String sql = "UPDATE categorias SET id_padre = ?, nombre = ? WHERE id_categoria = ?";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idPadre);
            ps.setString(2, nombre.trim());
            ps.setInt(3, idSubcategoria);
            ps.executeUpdate();
        }
    }

    public void cambiarEstadoCategoria(int idCategoria, boolean activo) throws SQLException {
        String sql = "UPDATE categorias SET activo = ? WHERE id_categoria = ?";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setBoolean(1, activo);
            ps.setInt(2, idCategoria);
            ps.executeUpdate();
        }
    }

    public List<Map<String, Object>> listarRoles() throws SQLException {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT id_rol, nombre, descripcion, es_sistema, activo FROM roles ORDER BY id_rol";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("idRol", rs.getInt("id_rol"));
                m.put("nombre", rs.getString("nombre"));
                m.put("descripcion", rs.getString("descripcion"));
                m.put("esSistema", rs.getBoolean("es_sistema"));
                m.put("activo", rs.getBoolean("activo"));
                list.add(m);
            }
        }
        return list;
    }

    public List<Map<String, Object>> listarNiveles() throws SQLException {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT id_nivel, codigo, nombre, descripcion, orden_escalamiento FROM niveles_atencion WHERE activo = 1 ORDER BY orden_escalamiento";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("idNivel", rs.getInt("id_nivel"));
                m.put("codigo", rs.getString("codigo"));
                m.put("nombre", rs.getString("nombre"));
                m.put("descripcion", rs.getString("descripcion"));
                list.add(m);
            }
        }
        return list;
    }

    public List<SlaPolitica> listarPoliticasSla() throws SQLException {
        List<SlaPolitica> list = new ArrayList<>();
        String sql = "SELECT * FROM sla_politicas WHERE activo = 1 ORDER BY tiempo_resolucion_min ASC";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                SlaPolitica s = new SlaPolitica();
                s.setIdSla(rs.getInt("id_sla"));
                s.setNombre(rs.getString("nombre"));
                s.setPrioridad(rs.getString("prioridad"));
                s.setTiempoRespuestaMin(rs.getInt("tiempo_respuesta_min"));
                s.setTiempoResolucionMin(rs.getInt("tiempo_resolucion_min"));
                s.setPorcentajeAlerta(rs.getInt("porcentaje_alerta"));
                s.setPermitePausa(rs.getBoolean("permite_pausa"));
                s.setIdCalendario(rs.getInt("id_calendario"));
                s.setActivo(rs.getBoolean("activo"));
                list.add(s);
            }
        }
        return list;
    }

    public Map<String, String> obtenerConfiguracionSistema() throws SQLException {
        Map<String, String> cfg = new HashMap<>();
        String sql = "SELECT clave, valor FROM configuracion_sistema";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                cfg.put(rs.getString("clave"), rs.getString("valor"));
            }
        }
        return cfg;
    }

    public void guardarConfiguracion(String clave, String valor) throws SQLException {
        String sql = "MERGE configuracion_sistema AS target " +
                     "USING (SELECT ? AS clave, ? AS valor) AS source " +
                     "ON target.clave = source.clave " +
                     "WHEN MATCHED THEN UPDATE SET valor = source.valor " +
                     "WHEN NOT MATCHED THEN INSERT (clave, valor) VALUES (source.clave, source.valor);";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, clave);
            ps.setString(2, valor);
            ps.executeUpdate();
        }
    }

    public void registrarAuditoria(Integer idUsuario, String entidad, String idRegistro, String accion, String detalle, String ip) {
        String sql = "INSERT INTO auditoria_global (id_usuario, entidad, id_registro, accion, detalle, ip_origen) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            if (idUsuario != null) ps.setInt(1, idUsuario);
            else ps.setNull(1, Types.INTEGER);
            ps.setString(2, entidad);
            ps.setString(3, idRegistro);
            ps.setString(4, accion);
            ps.setString(5, detalle);
            ps.setString(6, ip);
            ps.executeUpdate();
        } catch (SQLException ignored) {}
    }
}
