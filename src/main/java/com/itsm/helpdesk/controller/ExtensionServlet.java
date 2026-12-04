package com.itsm.helpdesk.controller;
import com.itsm.helpdesk.dao.ExtensionDAO;
import com.itsm.helpdesk.model.Usuario;
import jakarta.servlet.*; import jakarta.servlet.http.*; import jakarta.servlet.annotation.WebServlet;
import java.io.*; import java.sql.*;
@WebServlet({"/admin/extension","/conocimiento"})
public class ExtensionServlet extends HttpServlet {
 private final ExtensionDAO dao=new ExtensionDAO();
 protected void doGet(HttpServletRequest q,HttpServletResponse r)throws ServletException,IOException{
  boolean admin=q.getServletPath().startsWith("/admin");
  try {String buscar=q.getParameter("q"); if(buscar==null)buscar="";
   q.setAttribute("articulos",dao.query("SELECT id,titulo,contenido,publicado FROM kb_articulos WHERE "+(admin?"1=1":"publicado=1")+" AND (titulo LIKE ? OR contenido LIKE ?) ORDER BY id DESC","%"+buscar+"%","%"+buscar+"%"));
   if(admin){q.setAttribute("servicios",dao.query("SELECT * FROM servicios WHERE activo=1"));q.setAttribute("categorias",dao.query("SELECT id_categoria,nombre FROM categorias"));q.setAttribute("versiones",dao.query("SELECT TOP 100 * FROM kb_versiones ORDER BY id DESC"));q.setAttribute("condiciones",dao.query("SELECT * FROM workflow_condiciones"));q.setAttribute("acciones",dao.query("SELECT * FROM workflow_acciones"));}
   if(admin){q.setAttribute("reglas",dao.query("SELECT w.*,e.nombre equipo FROM workflows w JOIN equipos e ON e.id_equipo=w.id_equipo ORDER BY w.id"));q.setAttribute("equipos",dao.query("SELECT id_equipo,nombre FROM equipos WHERE activo=1"));q.setAttribute("campos",dao.query("SELECT * FROM formulario_campos ORDER BY id"));}
   q.setAttribute("administracion",admin);q.getRequestDispatcher("/WEB-INF/views/admin/extension.jsp").forward(q,r);
  }catch(SQLException e){throw new ServletException(e);}
 }
 private String evento(HttpServletRequest q){String e=q.getParameter("evento");if(!java.util.Set.of("CREACION","ESTADO","ASIGNACION","ESCALAMIENTO","SLA_ALERTA","SLA_VENCIDO").contains(e))throw new IllegalArgumentException();return e;}
 private String required(HttpServletRequest q,String k,int max){String s=q.getParameter(k);if(s==null||s.isBlank()||s.length()>max)throw new IllegalArgumentException(k);return s.trim();}
 protected void doPost(HttpServletRequest q,HttpServletResponse r)throws ServletException,IOException{
  Usuario u=(Usuario)q.getSession().getAttribute("usuarioLogueado");if(!u.isAdministrador()||!q.getServletPath().startsWith("/admin")){r.sendError(403);return;}
  try{switch(required(q,"action",30)){
   case "editarArticulo" -> dao.editarArticulo(Integer.parseInt(q.getParameter("id")),required(q,"titulo",180),required(q,"contenido",20000),q.getParameter("publicado")!=null,u.getIdUsuario());
   case "servicio" -> dao.update("INSERT servicios(nombre,id_categoria) VALUES(?,?)",required(q,"nombre",120),Integer.parseInt(q.getParameter("categoria")));
   case "condicion" -> dao.update("INSERT workflow_condiciones(id_regla,campo,valor) VALUES(?,?,?)",Integer.parseInt(q.getParameter("regla")),required(q,"campo",20),required(q,"valor",100));
   case "accionRegla" -> dao.update("INSERT workflow_acciones(id_regla,accion,valor) VALUES(?,?,?)",Integer.parseInt(q.getParameter("regla")),required(q,"tipoAccion",20),required(q,"valor",500));
   case "articulo" -> dao.update("INSERT kb_articulos(titulo,contenido,autor,publicado) VALUES(?,?,?,?)",required(q,"titulo",180),required(q,"contenido",20000),u.getIdUsuario(),q.getParameter("publicado")!=null);
   case "regla" -> {String prioridad=required(q,"prioridad",20);if(!java.util.Set.of("BAJA","MEDIA","ALTA","CRITICA").contains(prioridad))throw new IllegalArgumentException();dao.update("INSERT workflows(nombre,prioridad,id_equipo,evento) VALUES(?,?,?,?)",required(q,"nombre",120),prioridad,Integer.parseInt(q.getParameter("equipo")),evento(q));}
   case "campo" -> dao.update("INSERT formulario_campos(etiqueta,tipo,obligatorio,id_servicio) VALUES(?,?,?,?)",required(q,"etiqueta",120),required(q,"tipo",15),q.getParameter("obligatorio")!=null,q.getParameter("servicio")==null||q.getParameter("servicio").isBlank()?null:Integer.valueOf(q.getParameter("servicio")));
   case "desactivarRegla" -> dao.update("UPDATE workflows SET activo=0 WHERE id=?",Integer.parseInt(q.getParameter("id")));
   case "desactivarCampo" -> dao.update("UPDATE formulario_campos SET activo=0 WHERE id=?",Integer.parseInt(q.getParameter("id")));
   case "publicar" -> {int id=Integer.parseInt(q.getParameter("id"));var rows=dao.query("SELECT titulo,contenido,publicado FROM kb_articulos WHERE id=?",id);if(rows.isEmpty())throw new IllegalArgumentException();var a=rows.get(0);dao.editarArticulo(id,a.get("titulo").toString(),a.get("contenido").toString(),!Boolean.TRUE.equals(a.get("publicado")),u.getIdUsuario());}
   default -> throw new IllegalArgumentException();
  }r.sendRedirect(q.getContextPath()+"/admin/extension");}catch(IllegalArgumentException e){r.sendError(400);}catch(SQLException e){throw new ServletException(e);}
 }
}
