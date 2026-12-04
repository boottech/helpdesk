package com.itsm.helpdesk.service;
import java.sql.*;
public final class Eventos {
 private Eventos(){}
 public static void encolar(Connection c,int id,String evento)throws SQLException{try(PreparedStatement p=c.prepareStatement("INSERT workflow_eventos(id_ticket,evento) VALUES(?,?)")){p.setInt(1,id);p.setString(2,evento);p.executeUpdate();}}
 public static void procesar(Connection c)throws SQLException{
 String sql="SELECT TOP 100 id,id_ticket,evento FROM workflow_eventos WHERE procesado=0 ORDER BY id";
 try(Statement s=c.createStatement();ResultSet r=s.executeQuery(sql)){java.util.List<Object[]> eventos=new java.util.ArrayList<>();while(r.next())eventos.add(new Object[]{r.getLong(1),r.getInt(2),r.getString(3)});r.close();for(Object[] e:eventos){long id=(Long)e[0];int ticket=(Integer)e[1];String evento=(String)e[2];
 String reglas="SELECT w.id FROM workflows w JOIN tickets t ON t.id_ticket=? WHERE w.activo=1 AND w.evento=? AND w.prioridad=t.prioridad AND NOT EXISTS(SELECT 1 FROM workflow_condiciones x WHERE x.id_regla=w.id AND x.valor<>COALESCE(CASE x.campo WHEN 'tipo' THEN t.tipo WHEN 'oficina' THEN CONVERT(varchar(20),t.id_oficina) WHEN 'categoria' THEN CONVERT(varchar(20),t.id_categoria) WHEN 'servicio' THEN CONVERT(varchar(20),t.id_servicio) WHEN 'nivel' THEN CONVERT(varchar(20),t.id_nivel_actual) END,'')) ORDER BY w.id";
 java.util.List<Integer> ids=new java.util.ArrayList<>();try(PreparedStatement p=c.prepareStatement(reglas)){p.setInt(1,ticket);p.setString(2,evento);try(ResultSet q=p.executeQuery()){while(q.next())ids.add(q.getInt(1));}}
 for(int regla:ids){try(PreparedStatement p=c.prepareStatement("INSERT workflow_evento_ejecuciones VALUES(?,?)")){p.setLong(1,id);p.setInt(2,regla);p.executeUpdate();}try(PreparedStatement p=c.prepareStatement("INSERT notificaciones(id_usuario_destino,id_ticket,titulo,mensaje) SELECT t.id_tecnico_asignado,t.id_ticket,N'Automatización',a.valor FROM tickets t CROSS JOIN workflow_acciones a WHERE t.id_ticket=? AND a.id_regla=? AND a.accion='NOTIFICAR' AND t.id_tecnico_asignado IS NOT NULL")){p.setInt(1,ticket);p.setInt(2,regla);p.executeUpdate();}try(PreparedStatement p=c.prepareStatement("INSERT ticket_interacciones(id_ticket,id_usuario,tipo_interaccion,mensaje,es_privado) SELECT t.id_ticket,t.id_tecnico_asignado,'NOTA_INTERNA',a.valor,1 FROM tickets t CROSS JOIN workflow_acciones a WHERE t.id_ticket=? AND a.id_regla=? AND a.accion='NOTA' AND t.id_tecnico_asignado IS NOT NULL")){p.setInt(1,ticket);p.setInt(2,regla);p.executeUpdate();}}
 try(PreparedStatement p=c.prepareStatement("UPDATE workflow_eventos SET procesado=1 WHERE id=?")){p.setLong(1,id);p.executeUpdate();}
 }} }
}
