package com.itsm.helpdesk.dao;
import com.itsm.helpdesk.config.DatabaseConfig;
import java.sql.*; import java.util.*;
public class OrganizacionDAO {
 public List<Map<String,Object>> listar(String tipo) throws SQLException {
 String sql=switch(tipo){case "departamentos" -> "SELECT id_departamento id,nombre,activo FROM departamentos ORDER BY nombre"; case "equipos" -> "SELECT e.id_equipo id,e.nombre,e.activo,d.nombre departamento FROM equipos e JOIN departamentos d ON d.id_departamento=e.id_departamento ORDER BY e.nombre"; case "miembros" -> "SELECT e.nombre equipo,u.nombres+' '+u.apellidos agente FROM equipo_agentes m JOIN equipos e ON e.id_equipo=m.id_equipo JOIN usuarios u ON u.id_usuario=m.id_usuario"; default -> throw new IllegalArgumentException();};
 List<Map<String,Object>> rows=new ArrayList<>(); try(Connection c=DatabaseConfig.getConnection(); PreparedStatement s=c.prepareStatement(sql); ResultSet r=s.executeQuery()){while(r.next()){Map<String,Object> m=new HashMap<>(); for(int i=1;i<=r.getMetaData().getColumnCount();i++)m.put(r.getMetaData().getColumnLabel(i),r.getObject(i));rows.add(m);}} return rows;
 }
 public void guardar(String accion,String nombre,int id,int usuario) throws SQLException {
 String sql=switch(accion){case "departamento" -> "INSERT departamentos(nombre) VALUES(?)"; case "equipo" -> "INSERT equipos(nombre,id_departamento) SELECT ?,id_departamento FROM departamentos WHERE id_departamento=? AND activo=1"; case "miembro" -> "INSERT equipo_agentes(id_equipo,id_usuario) SELECT e.id_equipo,u.id_usuario FROM equipos e CROSS JOIN usuarios u JOIN roles r ON r.id_rol=u.id_rol WHERE e.id_equipo=? AND u.id_usuario=? AND e.activo=1 AND u.activo=1 AND r.nombre<>N'Usuario Solicitante'"; default -> throw new IllegalArgumentException();};
 try(Connection c=DatabaseConfig.getConnection(); PreparedStatement s=c.prepareStatement(sql)){if(accion.equals("miembro")){s.setInt(1,id);s.setInt(2,usuario);}else{s.setString(1,nombre);if(accion.equals("equipo"))s.setInt(2,id);}if(s.executeUpdate()!=1)throw new SQLException("Registro no elegible");}
 }
}
