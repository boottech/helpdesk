package com.itsm.helpdesk.filter;

import com.itsm.helpdesk.dao.CatalogoDAO;
import com.itsm.helpdesk.model.Usuario;
import com.itsm.helpdesk.util.SecurityUtil;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;

@WebFilter("/*")
public class AuthFilter implements Filter {
    private final CatalogoDAO catalogoDAO = new CatalogoDAO();

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        res.setHeader("X-Content-Type-Options", "nosniff");
        res.setHeader("X-Frame-Options", "DENY");
        res.setHeader("Referrer-Policy", "same-origin");
        res.setHeader("Cache-Control", "no-store");
        req.setCharacterEncoding("UTF-8");
        String path = req.getRequestURI().substring(req.getContextPath().length());

        if (path.startsWith("/assets/") || path.equals("/login") || path.equals("/logout")) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);
        Usuario usuario = (session != null) ? (Usuario) session.getAttribute("usuarioLogueado") : null;

        if (usuario == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            Usuario actual = new com.itsm.helpdesk.dao.UsuarioDAO().buscarPorUsername(usuario.getUsername());
            if (actual == null || !actual.isActivo() || !actual.isAgente() || actual.getIdUsuario() != usuario.getIdUsuario()) { session.invalidate(); res.sendError(403); return; }
            usuario = actual; session.setAttribute("usuarioLogueado", actual);
        } catch (SQLException e) { throw new ServletException(e); }
        SecurityUtil.getOrCreateCsrfToken(session);
        try {
            req.setAttribute("appConfig", catalogoDAO.obtenerConfiguracionSistema());
        } catch (SQLException ignored) {}

        if ("POST".equalsIgnoreCase(req.getMethod())) {
            String contentType = req.getContentType();
            {
                String token = req.getParameter("csrfToken");
                if (!SecurityUtil.isValidCsrf(session, token)) {
                    res.sendError(HttpServletResponse.SC_FORBIDDEN, "Token de seguridad CSRF inválido.");
                    return;
                }
            }
        }

        if (path.startsWith("/admin") && !usuario.isAdministrador()) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN, "No tienes permisos para acceder al módulo administrativo.");
            return;
        }

        if (path.equals("/reportes") && !usuario.tienePermiso("TICKET_VER_TODOS")) { res.sendError(403); return; }
        if (path.equals("/reportes") && !usuario.tienePermiso("REPORTES_VER")) { res.sendError(403); return; }
        chain.doFilter(request, response);
    }
}
