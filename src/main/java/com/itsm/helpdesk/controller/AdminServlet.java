package com.itsm.helpdesk.controller;

import com.itsm.helpdesk.dao.CatalogoDAO;
import com.itsm.helpdesk.dao.UsuarioDAO;
import com.itsm.helpdesk.model.Usuario;
import com.itsm.helpdesk.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();
    private final CatalogoDAO catalogoDAO = new CatalogoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        try {
            req.setAttribute("usuarios", usuarioDAO.listarTodos());
            req.setAttribute("tecnicos", usuarioDAO.listarTecnicosActivos());
            req.setAttribute("roles", catalogoDAO.listarRoles());
            req.setAttribute("oficinas", catalogoDAO.listarOficinas());
            req.setAttribute("categorias", catalogoDAO.listarTodasCategoriasAdmin());
            req.setAttribute("subcategorias", catalogoDAO.listarTodasSubcategoriasAdmin());
            req.setAttribute("politicasSla", catalogoDAO.listarPoliticasSla());
            req.setAttribute("niveles", catalogoDAO.listarNiveles());
            req.getRequestDispatcher("/WEB-INF/views/admin/panel.jsp").forward(req, res);
        } catch (SQLException e) {
            throw new ServletException("Error cargando panel administrativo", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        Usuario admin = (Usuario) req.getSession().getAttribute("usuarioLogueado");
        String action = req.getParameter("action");
        String redirectTo = req.getParameter("redirectTo");

        try {
            if ("crearUsuario".equals(action)) {
                Usuario nuevo = new Usuario();
                nuevo.setNombres(req.getParameter("nombres"));
                nuevo.setApellidos(req.getParameter("apellidos"));
                nuevo.setUsername(req.getParameter("username"));
                nuevo.setEmail(req.getParameter("email"));
                nuevo.setTelefono(req.getParameter("telefono"));
                nuevo.setIdRol(Integer.parseInt(req.getParameter("idRol")));
                nuevo.setIdOficina(Integer.parseInt(req.getParameter("idOficina")));

                String salt = PasswordUtil.generateSalt();
                String hash = PasswordUtil.hashPassword(req.getParameter("password"), salt);
                nuevo.setPasswordSalt(salt);
                nuevo.setPasswordHash(hash);

                usuarioDAO.crearUsuario(nuevo);
                catalogoDAO.registrarAuditoria(admin.getIdUsuario(), "usuarios", nuevo.getUsername(), "CREAR_USUARIO", "Usuario registrado", req.getRemoteAddr());

            } else if ("editarUsuario".equals(action)) {
                int idUsuario = Integer.parseInt(req.getParameter("idUsuario"));
                int idRol = Integer.parseInt(req.getParameter("idRol"));
                int idOficina = Integer.parseInt(req.getParameter("idOficina"));
                String nombres = req.getParameter("nombres");
                String apellidos = req.getParameter("apellidos");
                String email = req.getParameter("email");
                String telefono = req.getParameter("telefono");

                usuarioDAO.actualizarUsuario(idUsuario, idRol, idOficina, nombres, apellidos, email, telefono);
                catalogoDAO.registrarAuditoria(admin.getIdUsuario(), "usuarios", String.valueOf(idUsuario), "EDITAR_USUARIO", "Datos del usuario actualizados", req.getRemoteAddr());

                if (admin != null && admin.getIdUsuario() == idUsuario) {
                    admin.setNombres(nombres.trim());
                    admin.setApellidos(apellidos.trim());
                    admin.setEmail(email.trim());
                    admin.setTelefono(telefono);
                    admin.setIdRol(idRol);
                    admin.setIdOficina(idOficina);
                    req.getSession().setAttribute("usuarioLogueado", admin);
                }

            } else if ("toggleUsuario".equals(action)) {
                int idUsuario = Integer.parseInt(req.getParameter("idUsuario"));
                boolean activo = Boolean.parseBoolean(req.getParameter("activo"));
                usuarioDAO.cambiarEstadoUsuario(idUsuario, activo);

            } else if ("guardarBranding".equals(action)) {
                catalogoDAO.guardarConfiguracion("sistema.nombre", req.getParameter("sistemaNombre"));
                catalogoDAO.guardarConfiguracion("sistema.subtitulo", req.getParameter("sistemaSubtitulo"));
                catalogoDAO.guardarConfiguracion("sistema.color_primario", req.getParameter("colorPrimario"));
                catalogoDAO.guardarConfiguracion("sistema.logo_texto", req.getParameter("logoTexto"));
                catalogoDAO.registrarAuditoria(admin.getIdUsuario(), "configuracion_sistema", "BRANDING", "ACTUALIZAR_CONFIG", "Identidad visual actualizada", req.getRemoteAddr());

            } else if ("crearOficina".equals(action)) {
                String codigo = req.getParameter("codigo");
                String nombre = req.getParameter("nombre");
                String tipoUnidad = req.getParameter("tipoUnidad");
                String ubicacion = req.getParameter("ubicacion");
                catalogoDAO.crearOficina(codigo, nombre, tipoUnidad, ubicacion);
                catalogoDAO.registrarAuditoria(admin.getIdUsuario(), "oficinas", codigo, "CREAR_OFICINA", "Oficina creada: " + nombre, req.getRemoteAddr());

            } else if ("editarOficina".equals(action)) {
                int idOficina = Integer.parseInt(req.getParameter("idOficina"));
                String codigo = req.getParameter("codigo");
                String nombre = req.getParameter("nombre");
                String tipoUnidad = req.getParameter("tipoUnidad");
                String ubicacion = req.getParameter("ubicacion");
                catalogoDAO.actualizarOficina(idOficina, codigo, nombre, tipoUnidad, ubicacion);
                catalogoDAO.registrarAuditoria(admin.getIdUsuario(), "oficinas", String.valueOf(idOficina), "EDITAR_OFICINA", "Oficina actualizada: " + nombre, req.getRemoteAddr());

            } else if ("toggleOficina".equals(action)) {
                int idOficina = Integer.parseInt(req.getParameter("idOficina"));
                boolean activo = Boolean.parseBoolean(req.getParameter("activo"));
                catalogoDAO.cambiarEstadoOficina(idOficina, activo);

            } else if ("crearCategoria".equals(action)) {
                String nombre = req.getParameter("nombre");
                int idNivelDefault = Integer.parseInt(req.getParameter("idNivelDefault"));
                catalogoDAO.crearCategoria(nombre, idNivelDefault);
                catalogoDAO.registrarAuditoria(admin.getIdUsuario(), "categorias", nombre, "CREAR_CATEGORIA", "Categoría creada: " + nombre, req.getRemoteAddr());

            } else if ("editarCategoria".equals(action)) {
                int idCategoria = Integer.parseInt(req.getParameter("idCategoria"));
                String nombre = req.getParameter("nombre");
                int idNivelDefault = Integer.parseInt(req.getParameter("idNivelDefault"));
                catalogoDAO.actualizarCategoria(idCategoria, nombre, idNivelDefault);
                catalogoDAO.registrarAuditoria(admin.getIdUsuario(), "categorias", String.valueOf(idCategoria), "EDITAR_CATEGORIA", "Categoría actualizada: " + nombre, req.getRemoteAddr());

            } else if ("crearSubcategoria".equals(action)) {
                int idPadre = Integer.parseInt(req.getParameter("idPadre"));
                String nombre = req.getParameter("nombre");
                catalogoDAO.crearSubcategoria(idPadre, nombre);
                catalogoDAO.registrarAuditoria(admin.getIdUsuario(), "categorias", nombre, "CREAR_SUBCATEGORIA", "Subcategoría creada: " + nombre, req.getRemoteAddr());

            } else if ("editarSubcategoria".equals(action)) {
                int idSubcategoria = Integer.parseInt(req.getParameter("idSubcategoria"));
                int idPadre = Integer.parseInt(req.getParameter("idPadre"));
                String nombre = req.getParameter("nombre");
                catalogoDAO.actualizarSubcategoria(idSubcategoria, idPadre, nombre);
                catalogoDAO.registrarAuditoria(admin.getIdUsuario(), "categorias", String.valueOf(idSubcategoria), "EDITAR_SUBCATEGORIA", "Subcategoría actualizada: " + nombre, req.getRemoteAddr());

            } else if ("toggleCategoria".equals(action)) {
                int idCategoria = Integer.parseInt(req.getParameter("idCategoria"));
                boolean activo = Boolean.parseBoolean(req.getParameter("activo"));
                catalogoDAO.cambiarEstadoCategoria(idCategoria, activo);
            }

            if (redirectTo != null && !redirectTo.trim().isEmpty()) {
                res.sendRedirect(req.getContextPath() + redirectTo);
            } else {
                res.sendRedirect(req.getContextPath() + "/admin");
            }
        } catch (SQLException e) {
            throw new ServletException("Error guardando cambios administrativos", e);
        }
    }
}
