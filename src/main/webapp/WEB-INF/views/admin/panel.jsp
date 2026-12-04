<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp"/>

<h3 class="fw-bold mb-4">Administración y Personalización del Sistema</h3>

<div class="row g-4">
    <!-- Identidad Visual -->
    <div class="col-lg-5">
        <div class="kpi-card p-3">
            <h6 class="fw-bold mb-3"><i class="bi bi-palette me-1"></i> Identidad Visual y Marca</h6>
            <form method="post" action="${pageContext.request.contextPath}/admin">
                <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
                <input type="hidden" name="action" value="guardarBranding">
                <div class="mb-2">
                    <label class="form-label small">Nombre de la Plataforma</label>
                    <input type="text" name="sistemaNombre" class="form-control form-control-sm" value="${appConfig['sistema.nombre']}" required>
                </div>
                <div class="mb-2">
                    <label class="form-label small">Subtítulo</label>
                    <input type="text" name="sistemaSubtitulo" class="form-control form-control-sm" value="${appConfig['sistema.subtitulo']}" required>
                </div>
                <div class="row g-2 mb-3">
                    <div class="col-6">
                        <label class="form-label small">Siglas / Logo</label>
                        <input type="text" name="logoTexto" maxlength="4" class="form-control form-control-sm" value="${appConfig['sistema.logo_texto']}">
                    </div>
                    <div class="col-6">
                        <label class="form-label small">Color Institucional</label>
                        <input type="color" name="colorPrimario" class="form-control form-control-color form-control-sm w-100" value="${appConfig['sistema.color_primario']}">
                    </div>
                </div>
                <button type="submit" class="btn btn-primary btn-sm w-100">Guardar Personalización</button>
            </form>
        </div>
    </div>

    <!-- Registrar Nuevo Usuario -->
    <div class="col-lg-7">
        <div class="kpi-card p-3">
            <h6 class="fw-bold mb-3"><i class="bi bi-person-plus me-1"></i> Registrar Nuevo Usuario</h6>
            <form method="post" action="${pageContext.request.contextPath}/admin">
                <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
                <input type="hidden" name="action" value="crearUsuario">
                <div class="row g-2">
                    <div class="col-md-6"><input type="text" name="nombres" class="form-control form-control-sm" placeholder="Nombres" required></div>
                    <div class="col-md-6"><input type="text" name="apellidos" class="form-control form-control-sm" placeholder="Apellidos" required></div>
                    <div class="col-md-4"><input type="text" name="username" class="form-control form-control-sm" placeholder="Usuario" required></div>
                    <div class="col-md-4"><input type="email" name="email" class="form-control form-control-sm" placeholder="Correo" required></div>
                    <div class="col-md-4"><input type="password" name="password" class="form-control form-control-sm" placeholder="Contraseña" required></div>
                    <div class="col-md-6">
                        <select name="idRol" class="form-select form-select-sm">
                            <c:forEach var="r" items="${roles}">
                                <option value="${r.idRol}"><c:out value="${r.nombre}"/></option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <select name="idOficina" class="form-select form-select-sm">
                            <c:forEach var="o" items="${oficinas}">
                                <option value="${o.idOficina}"><c:out value="${o.nombre}"/></option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-12 mt-2">
                        <button type="submit" class="btn btn-success btn-sm">Crear Usuario (Hash PBKDF2)</button>
                    </div>
                </div>
            </form>
        </div>
    </div>

    <!-- Usuarios Registrados -->
    <div class="col-12">
        <div class="kpi-card p-3">
            <h6 class="fw-bold mb-3">Usuarios Registrados</h6>
            <table class="table table-sm align-middle">
                <thead><tr><th>Usuario</th><th>Nombre</th><th>Rol</th><th>Oficina</th><th>Estado</th><th>Acción</th></tr></thead>
                <tbody>
                    <c:forEach var="u" items="${usuarios}">
                        <tr>
                            <td><code><c:out value="${u.username}"/></code></td>
                            <td><c:out value="${u.nombreCompleto}"/></td>
                            <td><c:out value="${u.rolNombre}"/></td>
                            <td><c:out value="${u.oficinaNombre}"/></td>
                            <td><span class="badge ${u.activo ? 'bg-success' : 'bg-danger'}">${u.activo ? 'Activo' : 'Inactivo'}</span></td>
                            <td>
                                <button type="button"
                                        class="btn btn-outline-primary btn-sm me-1"
                                        data-bs-toggle="modal"
                                        data-bs-target="#modalEditarUsuario"
                                        data-id="${u.idUsuario}"
                                        data-username="<c:out value='${u.username}'/>"
                                        data-nombres="<c:out value='${u.nombres}'/>"
                                        data-apellidos="<c:out value='${u.apellidos}'/>"
                                        data-email="<c:out value='${u.email}'/>"
                                        data-telefono="<c:out value='${u.telefono}'/>"
                                        data-rol="${u.idRol}"
                                        data-oficina="${u.idOficina}">
                                    Editar
                                </button>
                                <form method="post" action="${pageContext.request.contextPath}/admin" class="d-inline">
                                    <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
                                    <input type="hidden" name="action" value="toggleUsuario">
                                    <input type="hidden" name="idUsuario" value="${u.idUsuario}">
                                    <input type="hidden" name="activo" value="${!u.activo}">
                                    <button class="btn btn-xs btn-outline-secondary btn-sm">${u.activo ? 'Desactivar' : 'Activar'}</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Gestión de Oficinas / Dependencias -->
    <div class="col-12">
        <div class="kpi-card p-3">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h6 class="fw-bold mb-0"><i class="bi bi-building me-1"></i> Oficinas y Dependencias Institucionales</h6>
            </div>
            <form method="post" action="${pageContext.request.contextPath}/admin" class="row g-2 mb-3">
                <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
                <input type="hidden" name="action" value="crearOficina">
                <div class="col-md-2"><input type="text" name="codigo" class="form-control form-control-sm" placeholder="Código (ej. UTI)" required></div>
                <div class="col-md-4"><input type="text" name="nombre" class="form-control form-control-sm" placeholder="Nombre de la Oficina / Área" required></div>
                <div class="col-md-2">
                    <select name="tipoUnidad" class="form-select form-select-sm">
                        <option value="SEDE">Sede</option>
                        <option value="GERENCIA">Gerencia</option>
                        <option value="OFICINA">Oficina</option>
                        <option value="UNIDAD" selected>Unidad</option>
                    </select>
                </div>
                <div class="col-md-2"><input type="text" name="ubicacion" class="form-control form-control-sm" placeholder="Ubicación (opcional)"></div>
                <div class="col-md-2"><button type="submit" class="btn btn-success btn-sm w-100">+ Agregar Oficina</button></div>
            </form>

            <table class="table table-sm align-middle mb-0">
                <thead><tr><th>Código</th><th>Nombre</th><th>Tipo</th><th>Ubicación</th><th>Estado</th><th>Acción</th></tr></thead>
                <tbody>
                    <c:forEach var="o" items="${oficinas}">
                        <tr>
                            <td><code><c:out value="${o.codigo}"/></code></td>
                            <td><c:out value="${o.nombre}"/></td>
                            <td><c:out value="${o.tipoUnidad}"/></td>
                            <td><c:out value="${o.ubicacion}"/></td>
                            <td><span class="badge ${o.activo ? 'bg-success' : 'bg-danger'}">${o.activo ? 'Activa' : 'Inactiva'}</span></td>
                            <td>
                                <button type="button" class="btn btn-outline-primary btn-sm me-1"
                                        data-bs-toggle="modal" data-bs-target="#modalEditarOficina"
                                        data-id="${o.idOficina}"
                                        data-codigo="<c:out value='${o.codigo}'/>"
                                        data-nombre="<c:out value='${o.nombre}'/>"
                                        data-tipo="<c:out value='${o.tipoUnidad}'/>"
                                        data-ubicacion="<c:out value='${o.ubicacion}'/>">
                                    Editar
                                </button>
                                <form method="post" action="${pageContext.request.contextPath}/admin" class="d-inline">
                                    <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
                                    <input type="hidden" name="action" value="toggleOficina">
                                    <input type="hidden" name="idOficina" value="${o.idOficina}">
                                    <input type="hidden" name="activo" value="${!o.activo}">
                                    <button class="btn btn-outline-secondary btn-sm">${o.activo ? 'Desactivar' : 'Activar'}</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Gestión de Categorías Principales -->
    <div class="col-lg-6">
        <div class="kpi-card p-3 h-100">
            <h6 class="fw-bold mb-3"><i class="bi bi-tags me-1"></i> Categorías de Servicio</h6>
            <form method="post" action="${pageContext.request.contextPath}/admin" class="row g-2 mb-3">
                <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
                <input type="hidden" name="action" value="crearCategoria">
                <div class="col-md-5"><input type="text" name="nombre" class="form-control form-control-sm" placeholder="Nueva Categoría" required></div>
                <div class="col-md-4">
                    <select name="idNivelDefault" class="form-select form-select-sm" title="Nivel de escalamiento por defecto">
                        <c:forEach var="n" items="${niveles}">
                            <option value="${n.idNivel}"><c:out value="${n.codigo} - ${n.nombre}"/></option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-3"><button type="submit" class="btn btn-success btn-sm w-100">+ Agregar</button></div>
            </form>

            <table class="table table-sm align-middle mb-0">
                <thead><tr><th>Categoría</th><th>Nivel</th><th>Estado</th><th>Acción</th></tr></thead>
                <tbody>
                    <c:forEach var="c" items="${categorias}">
                        <tr>
                            <td><c:out value="${c.nombre}"/></td>
                            <td><span class="badge bg-info text-dark"><c:out value="${c.nivelCodigo}"/></span></td>
                            <td><span class="badge ${c.activo ? 'bg-success' : 'bg-danger'}">${c.activo ? 'Activa' : 'Inactiva'}</span></td>
                            <td>
                                <button type="button" class="btn btn-outline-primary btn-sm me-1"
                                        data-bs-toggle="modal" data-bs-target="#modalEditarCategoria"
                                        data-id="${c.idCategoria}"
                                        data-nombre="<c:out value='${c.nombre}'/>"
                                        data-nivel="${c.idNivelDefault}">
                                    Editar
                                </button>
                                <form method="post" action="${pageContext.request.contextPath}/admin" class="d-inline">
                                    <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
                                    <input type="hidden" name="action" value="toggleCategoria">
                                    <input type="hidden" name="idCategoria" value="${c.idCategoria}">
                                    <input type="hidden" name="activo" value="${!c.activo}">
                                    <button class="btn btn-outline-secondary btn-sm">${c.activo ? 'Desactivar' : 'Activar'}</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Gestión de Subcategorías -->
    <div class="col-lg-6">
        <div class="kpi-card p-3 h-100">
            <h6 class="fw-bold mb-3"><i class="bi bi-diagram-2 me-1"></i> Subcategorías</h6>
            <form method="post" action="${pageContext.request.contextPath}/admin" class="row g-2 mb-3">
                <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
                <input type="hidden" name="action" value="crearSubcategoria">
                <div class="col-md-5">
                    <select name="idPadre" class="form-select form-select-sm" required>
                        <c:forEach var="c" items="${categorias}">
                            <option value="${c.idCategoria}"><c:out value="${c.nombre}"/></option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-4"><input type="text" name="nombre" class="form-control form-control-sm" placeholder="Nueva Subcategoría" required></div>
                <div class="col-md-3"><button type="submit" class="btn btn-success btn-sm w-100">+ Agregar</button></div>
            </form>

            <table class="table table-sm align-middle mb-0">
                <thead><tr><th>Categoría Padre</th><th>Subcategoría</th><th>Estado</th><th>Acción</th></tr></thead>
                <tbody>
                    <c:forEach var="s" items="${subcategorias}">
                        <tr>
                            <td class="text-muted small"><c:out value="${s.padreNombre}"/></td>
                            <td><c:out value="${s.nombre}"/></td>
                            <td><span class="badge ${s.activo ? 'bg-success' : 'bg-danger'}">${s.activo ? 'Activa' : 'Inactiva'}</span></td>
                            <td>
                                <button type="button" class="btn btn-outline-primary btn-sm me-1"
                                        data-bs-toggle="modal" data-bs-target="#modalEditarSubcategoria"
                                        data-id="${s.idSubcategoria}"
                                        data-padre="${s.idPadre}"
                                        data-nombre="<c:out value='${s.nombre}'/>">
                                    Editar
                                </button>
                                <form method="post" action="${pageContext.request.contextPath}/admin" class="d-inline">
                                    <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
                                    <input type="hidden" name="action" value="toggleCategoria">
                                    <input type="hidden" name="idCategoria" value="${s.idSubcategoria}">
                                    <input type="hidden" name="activo" value="${!s.activo}">
                                    <button class="btn btn-outline-secondary btn-sm">${s.activo ? 'Desactivar' : 'Activar'}</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Políticas SLA -->
    <div class="col-12">
        <div class="kpi-card p-3">
            <h6 class="fw-bold mb-3">Políticas SLA Activas (Calendario Laboral)</h6>
            <table class="table table-sm align-middle mb-0">
                <thead><tr><th>Política</th><th>Prioridad</th><th>1ra Respuesta</th><th>Resolución</th><th>Pausa Permitida</th></tr></thead>
                <tbody>
                    <c:forEach var="s" items="${politicasSla}">
                        <tr>
                            <td class="fw-semibold"><c:out value="${s.nombre}"/></td>
                            <td><span class="badge bg-secondary"><c:out value="${s.prioridad}"/></span></td>
                            <td><c:out value="${s.tiempoRespuestaMin}"/> min hábiles</td>
                            <td><c:out value="${s.tiempoResolucionMin}"/> min hábiles</td>
                            <td>${s.permitePausa ? 'Sí' : 'No'}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- MODAL EDITAR USUARIO -->
<div class="modal fade" id="modalEditarUsuario" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form method="post" action="${pageContext.request.contextPath}/admin">
                <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
                <input type="hidden" name="action" value="editarUsuario">
                <input type="hidden" name="idUsuario" id="editIdUsuario">
                <div class="modal-header">
                    <h6 class="modal-title fw-bold">Editar Usuario: <code id="editUsernameLabel"></code></h6>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="row g-2">
                        <div class="col-md-6"><label class="form-label small">Nombres</label><input type="text" name="nombres" id="editNombres" class="form-control form-control-sm" required></div>
                        <div class="col-md-6"><label class="form-label small">Apellidos</label><input type="text" name="apellidos" id="editApellidos" class="form-control form-control-sm" required></div>
                        <div class="col-md-6"><label class="form-label small">Correo</label><input type="email" name="email" id="editEmail" class="form-control form-control-sm" required></div>
                        <div class="col-md-6"><label class="form-label small">Teléfono</label><input type="text" name="telefono" id="editTelefono" class="form-control form-control-sm"></div>
                        <div class="col-md-6">
                            <label class="form-label small">Rol</label>
                            <select name="idRol" id="editIdRol" class="form-select form-select-sm">
                                <c:forEach var="r" items="${roles}"><option value="${r.idRol}"><c:out value="${r.nombre}"/></option></c:forEach>
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label small">Oficina</label>
                            <select name="idOficina" id="editIdOficina" class="form-select form-select-sm">
                                <c:forEach var="o" items="${oficinas}"><option value="${o.idOficina}"><c:out value="${o.nombre}"/></option></c:forEach>
                            </select>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary btn-sm" data-bs-dismiss="modal">Cancelar</button>
                    <button type="submit" class="btn btn-primary btn-sm">Guardar Cambios</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- MODAL EDITAR OFICINA -->
<div class="modal fade" id="modalEditarOficina" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form method="post" action="${pageContext.request.contextPath}/admin">
                <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
                <input type="hidden" name="action" value="editarOficina">
                <input type="hidden" name="idOficina" id="editOficinaId">
                <div class="modal-header">
                    <h6 class="modal-title fw-bold">Editar Oficina / Dependencia</h6>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="row g-2">
                        <div class="col-md-4"><label class="form-label small">Código</label><input type="text" name="codigo" id="editOficinaCodigo" class="form-control form-control-sm" required></div>
                        <div class="col-md-8"><label class="form-label small">Nombre</label><input type="text" name="nombre" id="editOficinaNombre" class="form-control form-control-sm" required></div>
                        <div class="col-md-6">
                            <label class="form-label small">Tipo Unidad</label>
                            <select name="tipoUnidad" id="editOficinaTipo" class="form-select form-select-sm">
                                <option value="SEDE">Sede</option>
                                <option value="GERENCIA">Gerencia</option>
                                <option value="OFICINA">Oficina</option>
                                <option value="UNIDAD">Unidad</option>
                            </select>
                        </div>
                        <div class="col-md-6"><label class="form-label small">Ubicación Física</label><input type="text" name="ubicacion" id="editOficinaUbicacion" class="form-control form-control-sm"></div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary btn-sm" data-bs-dismiss="modal">Cancelar</button>
                    <button type="submit" class="btn btn-primary btn-sm">Guardar Cambios</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- MODAL EDITAR CATEGORÍA -->
<div class="modal fade" id="modalEditarCategoria" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form method="post" action="${pageContext.request.contextPath}/admin">
                <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
                <input type="hidden" name="action" value="editarCategoria">
                <input type="hidden" name="idCategoria" id="editCatId">
                <div class="modal-header">
                    <h6 class="modal-title fw-bold">Editar Categoría</h6>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-2"><label class="form-label small">Nombre de Categoría</label><input type="text" name="nombre" id="editCatNombre" class="form-control form-control-sm" required></div>
                    <div>
                        <label class="form-label small">Nivel de Escalamiento por Defecto</label>
                        <select name="idNivelDefault" id="editCatNivel" class="form-select form-select-sm">
                            <c:forEach var="n" items="${niveles}"><option value="${n.idNivel}"><c:out value="${n.codigo} - ${n.nombre}"/></option></c:forEach>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary btn-sm" data-bs-dismiss="modal">Cancelar</button>
                    <button type="submit" class="btn btn-primary btn-sm">Guardar Cambios</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- MODAL EDITAR SUBCATEGORÍA -->
<div class="modal fade" id="modalEditarSubcategoria" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form method="post" action="${pageContext.request.contextPath}/admin">
                <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
                <input type="hidden" name="action" value="editarSubcategoria">
                <input type="hidden" name="idSubcategoria" id="editSubId">
                <div class="modal-header">
                    <h6 class="modal-title fw-bold">Editar Subcategoría</h6>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-2">
                        <label class="form-label small">Categoría Principal</label>
                        <select name="idPadre" id="editSubPadre" class="form-select form-select-sm">
                            <c:forEach var="c" items="${categorias}"><option value="${c.idCategoria}"><c:out value="${c.nombre}"/></option></c:forEach>
                        </select>
                    </div>
                    <div><label class="form-label small">Nombre de Subcategoría</label><input type="text" name="nombre" id="editSubNombre" class="form-control form-control-sm" required></div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary btn-sm" data-bs-dismiss="modal">Cancelar</button>
                    <button type="submit" class="btn btn-primary btn-sm">Guardar Cambios</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function () {
        const bindModal = (modalId, handler) => {
            const el = document.getElementById(modalId);
            if (el) el.addEventListener('show.bs.modal', e => handler(e.relatedTarget));
        };

        bindModal('modalEditarUsuario', btn => {
            document.getElementById('editIdUsuario').value = btn.getAttribute('data-id');
            document.getElementById('editUsernameLabel').textContent = btn.getAttribute('data-username');
            document.getElementById('editNombres').value = btn.getAttribute('data-nombres');
            document.getElementById('editApellidos').value = btn.getAttribute('data-apellidos');
            document.getElementById('editEmail').value = btn.getAttribute('data-email');
            document.getElementById('editTelefono').value = btn.getAttribute('data-telefono') || '';
            document.getElementById('editIdRol').value = btn.getAttribute('data-rol');
            document.getElementById('editIdOficina').value = btn.getAttribute('data-oficina');
        });

        bindModal('modalEditarOficina', btn => {
            document.getElementById('editOficinaId').value = btn.getAttribute('data-id');
            document.getElementById('editOficinaCodigo').value = btn.getAttribute('data-codigo');
            document.getElementById('editOficinaNombre').value = btn.getAttribute('data-nombre');
            document.getElementById('editOficinaTipo').value = btn.getAttribute('data-tipo');
            document.getElementById('editOficinaUbicacion').value = btn.getAttribute('data-ubicacion') || '';
        });

        bindModal('modalEditarCategoria', btn => {
            document.getElementById('editCatId').value = btn.getAttribute('data-id');
            document.getElementById('editCatNombre').value = btn.getAttribute('data-nombre');
            document.getElementById('editCatNivel').value = btn.getAttribute('data-nivel');
        });

        bindModal('modalEditarSubcategoria', btn => {
            document.getElementById('editSubId').value = btn.getAttribute('data-id');
            document.getElementById('editSubPadre').value = btn.getAttribute('data-padre');
            document.getElementById('editSubNombre').value = btn.getAttribute('data-nombre');
        });
    });
</script>

<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
