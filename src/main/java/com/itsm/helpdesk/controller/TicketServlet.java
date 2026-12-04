package com.itsm.helpdesk.controller;

import com.itsm.helpdesk.dao.CatalogoDAO;
import com.itsm.helpdesk.dao.TicketDAO;
import com.itsm.helpdesk.dao.UsuarioDAO;
import com.itsm.helpdesk.model.Ticket;
import com.itsm.helpdesk.model.Usuario;
import com.itsm.helpdesk.service.TicketWorkflowService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/tickets/*")
public class TicketServlet extends HttpServlet {
    private boolean visible(Usuario u, Ticket t) { return t != null && (u.tienePermiso("TICKET_VER_TODOS") || java.util.Objects.equals(t.getIdTecnicoAsignado(),u.getIdUsuario())); }
    private final TicketDAO ticketDAO = new TicketDAO();
    private final CatalogoDAO catalogoDAO = new CatalogoDAO();
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();
    private final TicketWorkflowService workflowService = new TicketWorkflowService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        Usuario u = (Usuario) req.getSession().getAttribute("usuarioLogueado");
        String path = req.getPathInfo();

        try {
            if (path == null || "/".equals(path) || "/lista".equals(path)) {
                String estado = req.getParameter("estado");
                String prioridad = req.getParameter("prioridad");
                String nivel = req.getParameter("nivel");
                String q = req.getParameter("q");

                Integer soloUsuario = u.tienePermiso("TICKET_VER_TODOS") ? null : u.getIdUsuario();
                req.setAttribute("tickets", ticketDAO.listarTickets(estado, prioridad, nivel, q, soloUsuario));
                req.getRequestDispatcher("/WEB-INF/views/tickets/lista.jsp").forward(req, res);

            } else if ("/nuevo".equals(path)) {
                req.setAttribute("servicios",new com.itsm.helpdesk.dao.ExtensionDAO().query("SELECT * FROM servicios WHERE activo=1"));
                req.setAttribute("campos",new com.itsm.helpdesk.dao.ExtensionDAO().campos());
                req.setAttribute("solicitantes", usuarioDAO.listarTodos().stream().filter(x -> x.isActivo() && "Usuario Solicitante".equals(x.getRolNombre())).toList());
                req.setAttribute("oficinas", catalogoDAO.listarOficinas());
                req.setAttribute("categorias", catalogoDAO.listarCategoriasPrincipales());
                req.setAttribute("subcategorias", catalogoDAO.listarSubcategorias());
                req.getRequestDispatcher("/WEB-INF/views/tickets/nuevo.jsp").forward(req, res);

            } else if ("/detalle".equals(path)) {
                int idTicket = Integer.parseInt(req.getParameter("id"));
                Ticket t = ticketDAO.buscarPorId(idTicket);
                if (t == null) {
                    res.sendRedirect(req.getContextPath() + "/tickets/lista");
                    return;
                }
                if (!visible(u,t)) { res.sendError(403); return; }
                boolean esStaff = u.tienePermiso("TICKET_ATENDER");
                req.setAttribute("ticket", t);
                req.setAttribute("valoresCampos",new com.itsm.helpdesk.dao.ExtensionDAO().query("SELECT etiqueta,valor FROM ticket_campos_valores WHERE id_ticket=? ORDER BY id_campo",idTicket));
                req.setAttribute("interacciones", ticketDAO.listarInteracciones(idTicket, esStaff));
                req.setAttribute("escalamientos", ticketDAO.listarEscalamientos(idTicket));
                req.setAttribute("niveles", catalogoDAO.listarNiveles());
                req.setAttribute("tecnicos", usuarioDAO.listarTecnicosActivos());
                req.getRequestDispatcher("/WEB-INF/views/tickets/detalle.jsp").forward(req, res);
            }
        } catch (SQLException e) {
            throw new ServletException("Error en módulo de tickets", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        Usuario u = (Usuario) req.getSession().getAttribute("usuarioLogueado");
        String action = req.getParameter("action");
        if (!"crear".equals(action)) {
            try {
                String permiso = switch (action == null ? "" : action) { case "asignar" -> "TICKET_ASIGNAR"; case "escalar" -> "TICKET_ESCALAR"; case "comentar", "cambiarEstado" -> "TICKET_ATENDER"; default -> ""; };
                if (permiso.isEmpty() || !u.tienePermiso(permiso) || !visible(u,ticketDAO.buscarPorId(Integer.parseInt(req.getParameter("idTicket"))))) { res.sendError(403); return; }
            } catch (SQLException | NumberFormatException e) { res.sendError(400); return; }
        }

        try {
            if ("crear".equals(action)) {
                if (!u.tienePermiso("TICKET_CREAR")) { res.sendError(403); return; }
                Ticket t = new Ticket();
                t.setTitulo(req.getParameter("titulo"));
                t.setDescripcion(req.getParameter("descripcion"));
                t.setTipo(req.getParameter("tipo"));
                t.setImpacto(req.getParameter("impacto"));
                t.setUrgencia(req.getParameter("urgencia"));
                int solicitante = Integer.parseInt(req.getParameter("idSolicitante"));
                Usuario s = usuarioDAO.listarTodos().stream().filter(x -> x.getIdUsuario()==solicitante && x.isActivo() && "Usuario Solicitante".equals(x.getRolNombre())).findFirst().orElse(null);
                if (s == null) { res.sendError(400); return; }
                t.setIdSolicitante(solicitante); t.setIdOficina(s.getIdOficina());
                t.setIdCategoria(Integer.parseInt(req.getParameter("idCategoria")));
                String sub = req.getParameter("idSubcategoria");
                if (sub != null && !sub.isBlank()) t.setIdSubcategoria(Integer.parseInt(sub));

                String servicio=req.getParameter("idServicio"); if(servicio!=null&&!servicio.isBlank()){int sid=Integer.parseInt(servicio);if(new com.itsm.helpdesk.dao.ExtensionDAO().query("SELECT id FROM servicios WHERE activo=1 AND id=? AND id_categoria=?",sid,t.getIdCategoria()).isEmpty()){res.sendError(400);return;}t.setIdServicio(sid);}
                java.util.Map<Integer,String[]> campos=new java.util.LinkedHashMap<>();
                for(var campo:new com.itsm.helpdesk.dao.ExtensionDAO().campos()) {if(campo.get("id_servicio")!=null && !java.util.Objects.equals(((Number)campo.get("id_servicio")).intValue(),t.getIdServicio()))continue;int id=((Number)campo.get("id")).intValue();String valor=req.getParameter("campo_"+id);if(valor==null)valor="";if(valor.length()>1000 || (Boolean.TRUE.equals(campo.get("obligatorio")) && valor.isBlank())){res.sendError(400);return;}try{if(!valor.isBlank()){if("numero".equals(campo.get("tipo")))new java.math.BigDecimal(valor);if("fecha".equals(campo.get("tipo")))java.time.LocalDate.parse(valor);}}catch(RuntimeException ex){res.sendError(400);return;}campos.put(id,new String[]{campo.get("etiqueta").toString(),valor});}
                int idNuevo = workflowService.registrarNuevoTicket(t, true, req.getRemoteAddr(),u.getIdUsuario(),campos);
                res.sendRedirect(req.getContextPath() + "/tickets/detalle?id=" + idNuevo);

            } else if ("comentar".equals(action)) {
                int idTicket = Integer.parseInt(req.getParameter("idTicket"));
                String mensaje = req.getParameter("mensaje");
                boolean privado = "on".equals(req.getParameter("esPrivado")) && u.tienePermiso("TICKET_ATENDER");
                ticketDAO.agregarInteraccion(idTicket, u.getIdUsuario(), privado ? "NOTA_INTERNA" : "COMENTARIO", mensaje, privado);
                if(!privado && "on".equals(req.getParameter("respuestaEfectiva")) && mensaje!=null && !mensaje.isBlank()) new com.itsm.helpdesk.dao.ExtensionDAO().update("UPDATE tickets SET fecha_primera_respuesta=SYSDATETIME() WHERE id_ticket=? AND fecha_primera_respuesta IS NULL",idTicket);
                res.sendRedirect(req.getContextPath() + "/tickets/detalle?id=" + idTicket);

            } else if ("cambiarEstado".equals(action)) {
                int idTicket = Integer.parseInt(req.getParameter("idTicket"));
                String estado = req.getParameter("estado");
                String comentario = req.getParameter("comentario");
                workflowService.cambiarEstadoTicket(idTicket, estado, comentario, u.getIdUsuario(), req.getRemoteAddr());
                res.sendRedirect(req.getContextPath() + "/tickets/detalle?id=" + idTicket);

            } else if ("escalar".equals(action)) {
                int idTicket = Integer.parseInt(req.getParameter("idTicket"));
                int idNivelDestino = Integer.parseInt(req.getParameter("idNivelDestino"));
                String tecStr = req.getParameter("idTecnicoDestino");
                Integer idTecnico = (tecStr != null && !tecStr.isBlank()) ? Integer.parseInt(tecStr) : null;
                String motivo = req.getParameter("motivo");
                workflowService.escalarTicket(idTicket, idNivelDestino, idTecnico, motivo, u.getIdUsuario(), req.getRemoteAddr());
                res.sendRedirect(req.getContextPath() + "/tickets/detalle?id=" + idTicket);

            } else if ("asignar".equals(action)) {
                int idTicket = Integer.parseInt(req.getParameter("idTicket"));
                int idTecnico = Integer.parseInt(req.getParameter("idTecnico"));
                workflowService.asignarTecnico(idTicket, idTecnico, u.getIdUsuario(), req.getRemoteAddr());
                res.sendRedirect(req.getContextPath() + "/tickets/detalle?id=" + idTicket);
            }
        } catch (SQLException e) {
            throw new ServletException("Error procesando operación de ticket", e);
        }
    }
}
