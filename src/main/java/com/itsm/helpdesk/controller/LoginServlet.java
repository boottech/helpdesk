package com.itsm.helpdesk.controller;

import com.itsm.helpdesk.dao.CatalogoDAO;
import com.itsm.helpdesk.dao.UsuarioDAO;
import com.itsm.helpdesk.model.Usuario;
import com.itsm.helpdesk.util.PasswordUtil;
import com.itsm.helpdesk.util.SecurityUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();
    private final CatalogoDAO catalogoDAO = new CatalogoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        try {
            req.setAttribute("appConfig", catalogoDAO.obtenerConfiguracionSistema());
        } catch (SQLException ignored) {}
        req.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");

        try {
            Usuario u = usuarioDAO.buscarPorUsername(username);
            if (u != null && u.isActivo() && u.isAgente() && PasswordUtil.verifyPassword(password, u.getPasswordHash(), u.getPasswordSalt())) {
                HttpSession oldSession = req.getSession(false);
                if (oldSession != null) oldSession.invalidate();

                HttpSession session = req.getSession(true);
                session.setMaxInactiveInterval(3600);
                session.setAttribute("usuarioLogueado", u);
                SecurityUtil.getOrCreateCsrfToken(session);

                usuarioDAO.actualizarUltimoAcceso(u.getIdUsuario(), req.getRemoteAddr());
                res.sendRedirect(req.getContextPath() + (u.isAdministrador() ? "/admin" : "/dashboard"));
                return;
            }
            req.setAttribute("error", "Credenciales incorrectas o cuenta desactivada.");
            req.setAttribute("appConfig", catalogoDAO.obtenerConfiguracionSistema());
            req.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(req, res);
        } catch (SQLException e) {
            req.setAttribute("error", "Error de conexión con Microsoft SQL Server.");
            req.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(req, res);
        }
    }
}
