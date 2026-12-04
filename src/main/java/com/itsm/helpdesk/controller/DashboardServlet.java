package com.itsm.helpdesk.controller;

import com.google.gson.Gson;
import com.itsm.helpdesk.dao.TicketDAO;
import com.itsm.helpdesk.model.Usuario;
import com.itsm.helpdesk.service.DashboardReportService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private final DashboardReportService reportService = new DashboardReportService();
    private final TicketDAO ticketDAO = new TicketDAO();
    private final Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        Usuario u = (Usuario) req.getSession().getAttribute("usuarioLogueado");
        try {
            if(!u.isAdministrador() || !u.tienePermiso("TICKET_VER_TODOS") || "agente".equals(req.getParameter("modo"))){req.setAttribute("misKpis",new com.itsm.helpdesk.dao.ExtensionDAO().query("SELECT estado,COUNT(*) cantidad FROM tickets WHERE id_tecnico_asignado=? GROUP BY estado",u.getIdUsuario()));req.setAttribute("recientes",ticketDAO.listarTickets(null,null,null,null,u.getIdUsuario()));req.getRequestDispatcher("/WEB-INF/views/dashboard/agente.jsp").forward(req,res);return;}
            req.setAttribute("kpis", reportService.obtenerKpisGenerales());
            req.setAttribute("jsonPrioridad", gson.toJson(reportService.agruparPorPrioridad()));
            req.setAttribute("jsonNivel", gson.toJson(reportService.agruparPorNivel()));
            req.setAttribute("jsonOficina", gson.toJson(reportService.agruparPorOficina()));
            req.setAttribute("rendimientoTecnicos", reportService.reporteRendimientoTecnicos());

            Integer soloUsuario = u.tienePermiso("TICKET_VER_TODOS") ? null : u.getIdUsuario();
            req.setAttribute("recientes", ticketDAO.listarTickets(null, null, null, null, soloUsuario));

            req.getRequestDispatcher("/WEB-INF/views/dashboard/index.jsp").forward(req, res);
        } catch (SQLException e) {
            throw new ServletException("Error cargando dashboard desde SQL Server", e);
        }
    }
}
