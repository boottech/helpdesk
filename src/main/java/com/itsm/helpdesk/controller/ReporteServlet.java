package com.itsm.helpdesk.controller;

import com.itsm.helpdesk.dao.TicketDAO;
import com.itsm.helpdesk.model.Ticket;
import com.itsm.helpdesk.service.DashboardReportService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/reportes")
public class ReporteServlet extends HttpServlet {
    private final DashboardReportService reportService = new DashboardReportService();
    private final TicketDAO ticketDAO = new TicketDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String export = req.getParameter("export");
        try {
            if ("csv".equalsIgnoreCase(export) || "excel".equalsIgnoreCase(export)) {
                List<Ticket> tickets = ticketDAO.listarTickets(null, null, null, null, null);
                res.setContentType("text/csv; charset=UTF-8");
                String ext = "csv";
                res.setHeader("Content-Disposition", "attachment; filename=reporte_itsm_tickets." + ext);
                try (PrintWriter out = res.getWriter()) {
                    out.println("Codigo;Titulo;Tipo;Prioridad;Estado;Nivel;Oficina;Solicitante;Tecnico;FechaRegistro;SLA");
                    for (Ticket t : tickets) {
                        out.printf("%s;\"%s\";%s;%s;%s;%s;\"%s\";\"%s\";\"%s\";%s;%s%n",
                            t.getCodigoTicket(),
                            t.getTitulo().replace("\"", "'"),
                            t.getTipo(), t.getPrioridad(), t.getEstado(), t.getNivelCodigo(),
                            t.getOficinaNombre(), t.getSolicitanteNombre(),
                            t.getTecnicoNombre() != null ? t.getTecnicoNombre() : "Sin asignar",
                            t.getFechaRegistro(), t.getEstadoSlaVisual());
                    }
                }
                return;
            }

            req.setAttribute("kpis", reportService.obtenerKpisGenerales());
            req.setAttribute("porOficina", reportService.agruparPorOficina());
            req.setAttribute("porNivel", reportService.agruparPorNivel());
            req.setAttribute("porPrioridad", reportService.agruparPorPrioridad());
            req.setAttribute("rendimientoTecnicos", reportService.reporteRendimientoTecnicos());
            req.getRequestDispatcher("/WEB-INF/views/reportes/reportes.jsp").forward(req, res);
        } catch (SQLException e) {
            throw new ServletException("Error generando reportes", e);
        }
    }
}
