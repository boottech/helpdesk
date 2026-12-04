package com.itsm.helpdesk.dao;
import com.itsm.helpdesk.config.DatabaseConfig;
import java.sql.*;
import java.util.*;
public class ExtensionDAO {
 public List<Map<String,Object>> query(String sql,Object... args) throws SQLException {
  try(Connection c=DatabaseConfig.getConnection(); PreparedStatement s=c.prepareStatement(sql)) {
   for(int i=0;i<args.length;i++) s.setObject(i+1,args[i]);
   try(ResultSet r=s.executeQuery()){ List<Map<String,Object>> rows=new ArrayList<>(); while(r.next()){Map<String,Object> row=new LinkedHashMap<>(); for(int i=1;i<=r.getMetaData().getColumnCount();i++) row.put(r.getMetaData().getColumnLabel(i),r.getObject(i)); rows.add(row);} return rows; }
  }
 }
 public void update(String sql,Object... args) throws SQLException {try(Connection c=DatabaseConfig.getConnection(); PreparedStatement s=c.prepareStatement(sql)){for(int i=0;i<args.length;i++)s.setObject(i+1,args[i]);s.executeUpdate();}}
 public List<Map<String,Object>> campos() throws SQLException {return query("SELECT id,etiqueta,tipo,obligatorio,id_servicio FROM formulario_campos WHERE activo=1 ORDER BY id");}
 public void editarArticulo(int id,String titulo,String contenido,boolean publicado,int editor)throws SQLException {
 try(Connection c=DatabaseConfig.getConnection()){c.setAutoCommit(false);try(PreparedStatement h=c.prepareStatement("INSERT kb_versiones(id_articulo,titulo,contenido,publicado,editor) SELECT id,titulo,contenido,publicado,? FROM kb_articulos WITH (UPDLOCK,HOLDLOCK) WHERE id=?");PreparedStatement u=c.prepareStatement("UPDATE kb_articulos SET titulo=?,contenido=?,publicado=? WHERE id=?")){h.setInt(1,editor);h.setInt(2,id);if(h.executeUpdate()!=1)throw new SQLException("Artículo inexistente");u.setString(1,titulo);u.setString(2,contenido);u.setBoolean(3,publicado);u.setInt(4,id);u.executeUpdate();c.commit();}catch(SQLException e){c.rollback();throw e;}}
 }
 public Integer agente(com.itsm.helpdesk.model.Ticket t) throws SQLException {
  String prioridad=t.getPrioridad();int nivel=t.getIdNivelActual(); var rows=query("SELECT TOP 1 u.id_usuario,w.id regla FROM workflows w JOIN equipos e ON e.id_equipo=w.id_equipo AND e.activo=1 JOIN departamentos d ON d.id_departamento=e.id_departamento AND d.activo=1 JOIN equipo_agentes ea ON ea.id_equipo=e.id_equipo JOIN usuarios u ON u.id_usuario=ea.id_usuario AND u.activo=1 JOIN tecnicos_perfil t ON t.id_usuario=u.id_usuario WHERE w.activo=1 AND w.evento='CREACION' AND w.prioridad=? AND t.id_nivel=? AND NOT EXISTS (SELECT 1 FROM workflow_condiciones c WHERE c.id_regla=w.id AND c.valor<>CASE c.campo WHEN 'tipo' THEN ? WHEN 'oficina' THEN ? WHEN 'categoria' THEN ? WHEN 'servicio' THEN ? WHEN 'nivel' THEN ? END) ORDER BY w.id,(SELECT COUNT(*) FROM tickets x WHERE x.id_tecnico_asignado=u.id_usuario AND x.estado NOT IN ('RESUELTO','CERRADO','CANCELADO')),u.id_usuario",prioridad,nivel,t.getTipo(),String.valueOf(t.getIdOficina()),String.valueOf(t.getIdCategoria()),String.valueOf(t.getIdServicio()),String.valueOf(nivel)); if(!rows.isEmpty())t.setReglaAplicada(((Number)rows.get(0).get("regla")).intValue()); return rows.isEmpty()?null:((Number)rows.get(0).get("id_usuario")).intValue();
 }
}
