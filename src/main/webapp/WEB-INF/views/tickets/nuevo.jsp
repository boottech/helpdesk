<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp"/>

<h3 class="fw-bold mb-3">Registrar Nuevo Ticket de Soporte</h3>

<div class="kpi-card p-4">
    <form method="post" action="${pageContext.request.contextPath}/tickets">
        <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
        <input type="hidden" name="action" value="crear">

        <div class="row g-3">
            <div class="col-md-8">
                <label class="form-label fw-semibold">Asunto o Título *</label>
                <input type="text" name="titulo" class="form-control" required placeholder="Ej. Falla de conectividad en área de Tesorería">
            </div>
            <div class="col-md-4">
                <label class="form-label fw-semibold">Tipo de Solicitud *</label>
                <select name="tipo" class="form-select" required>
                    <option value="INCIDENTE">Incidente (Falla o interrupción)</option>
                    <option value="REQUERIMIENTO">Requerimiento (Solicitud de servicio)</option>
                </select>
            </div>

            <div class="col-md-4">
                <label class="form-label fw-semibold">Oficina / Dependencia *</label>
                <div class="input-group">
                    <label>Solicitante</label><select name="idSolicitante" class="form-select" required><option value="">Seleccionar</option><c:forEach items="${solicitantes}" var="s"><option value="${s.idUsuario}"><c:out value="${s.nombreCompleto}"/> — <c:out value="${s.oficinaNombre}"/></option></c:forEach></select><small>Se utiliza la oficina del solicitante.</small><select name="idOficina" class="form-select" required>
                        <c:forEach var="o" items="${oficinas}">
                            <c:if test="${o.activo}">
                                <option value="${o.idOficina}"><c:out value="${o.nombre}"/></option>
                            </c:if>
                        </c:forEach>
                    </select>
                    <c:if test="${sessionScope.usuarioLogueado.rolNombre == 'Administrador del Sistema'}">
                        <button type="button" class="btn btn-outline-secondary" data-bs-toggle="modal" data-bs-target="#modalRapidoOficina" title="Nueva Oficina">+</button>
                    </c:if>
                </div>
            </div>

            <div class="col-md-4">
                <label class="form-label fw-semibold">Categoría *</label>
                <div class="input-group">
                    <select name="idCategoria" id="selectCategoria" class="form-select" required>
                        <c:forEach var="c" items="${categorias}">
                            <option value="${c.idCategoria}"><c:out value="${c.nombre}"/></option>
                        </c:forEach>
                    </select>
                    <c:if test="${sessionScope.usuarioLogueado.rolNombre == 'Administrador del Sistema'}">
                        <button type="button" class="btn btn-outline-secondary" data-bs-toggle="modal" data-bs-target="#modalRapidoCategoria" title="Nueva Categoría">+</button>
                    </c:if>
                </div>
            </div>

            <div class="col-md-4">
                <label class="form-label fw-semibold">Subcategoría</label>
                <div class="input-group">
                    <select name="idSubcategoria" id="selectSubcategoria" class="form-select">
                        <option value="">-- General --</option>
                        <c:forEach var="s" items="${subcategorias}">
                            <option value="${s.idSubcategoria}" data-padre="${s.idPadre}"><c:out value="${s.nombre}"/></option>
                        </c:forEach>
                    </select>
                    <c:if test="${sessionScope.usuarioLogueado.rolNombre == 'Administrador del Sistema'}">
                        <button type="button" class="btn btn-outline-secondary" data-bs-toggle="modal" data-bs-target="#modalRapidoSubcategoria" title="Nueva Subcategoría">+</button>
                    </c:if>
                </div>
            </div>

            <div class="col-md-6">
                <label class="form-label fw-semibold">Impacto Institucional *</label>
                <select name="impacto" class="form-select" required>
                    <option value="BAJO">Bajo (Afecta a 1 usuario)</option>
                    <option value="MEDIO" selected>Medio (Afecta a un área)</option>
                    <option value="ALTO">Alto (Afecta servicio crítico o múltiples oficinas)</option>
                </select>
            </div>
            <div class="col-md-6">
                <label class="form-label fw-semibold">Urgencia *</label>
                <select name="urgencia" class="form-select" required>
                    <option value="BAJA">Baja</option>
                    <option value="MEDIA" selected>Media</option>
                    <option value="ALTA">Alta (Requiere atención inmediata)</option>
                </select>
            </div>

            <div class="col-12">
                <label class="form-label fw-semibold">Descripción detallada *</label>
                <textarea name="descripcion" rows="4" class="form-control" required placeholder="Describe los síntomas, mensajes de error y equipo afectado..."></textarea>
            </div>

            <div class="col-12 d-flex justify-content-end gap-2">
                <a href="${pageContext.request.contextPath}/tickets/lista" class="btn btn-outline-secondary">Cancelar</a>
                <label class="form-label">Servicio</label><select name="idServicio" id="servicioNexus" class="form-select"><option value="">General</option><c:forEach items="${servicios}" var="s"><option value="${s.id}" data-cat="${s.id_categoria}"><c:out value="${s.nombre}"/></option></c:forEach></select><c:forEach items="${campos}" var="campo"><div class="mb-3 nexus-campo" data-servicio="${campo.id_servicio}"><label class="form-label"><c:out value="${campo.etiqueta}"/></label><input class="form-control" name="campo_${campo.id}" maxlength="1000" type="${campo.tipo == 'fecha' ? 'date' : campo.tipo == 'numero' ? 'number' : 'text'}" <c:if test="${campo.obligatorio}">required</c:if>></div></c:forEach><script>function nexusCampos(){let s=document.getElementById('servicioNexus');document.querySelectorAll('.nexus-campo').forEach(d=>{let on=!d.dataset.servicio||d.dataset.servicio===s.value;d.hidden=!on;d.querySelector('input').disabled=!on;});}document.getElementById('servicioNexus').addEventListener('change',nexusCampos);nexusCampos();</script><button type="submit" class="btn btn-primary px-4">Registrar y Calcular SLA</button>
            </div>
        </div>
    </form>
</div>

<c:if test="${sessionScope.usuarioLogueado.rolNombre == 'Administrador del Sistema'}">
    <!-- Modal Rápido Oficina -->
    <div class="modal fade" id="modalRapidoOficina" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-sm">
            <div class="modal-content">
                <form method="post" action="${pageContext.request.contextPath}/admin">
                    <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
                    <input type="hidden" name="action" value="crearOficina">
                    <input type="hidden" name="redirectTo" value="/tickets/nuevo">
                    <div class="modal-header"><h6 class="modal-title fw-bold">Nueva Oficina</h6><button type="button" class="btn-close" data-bs-dismiss="modal"></button></div>
                    <div class="modal-body">
                        <div class="mb-2"><input type="text" name="codigo" class="form-control form-control-sm" placeholder="Código (ej. LOG)" required></div>
                        <div class="mb-2"><input type="text" name="nombre" class="form-control form-control-sm" placeholder="Nombre de Oficina" required></div>
                        <input type="hidden" name="tipoUnidad" value="UNIDAD">
                    </div>
                    <div class="modal-footer"><button type="submit" class="btn btn-success btn-sm w-100">Guardar</button></div>
                </form>
            </div>
        </div>
    </div>

    <!-- Modal Rápido Categoría -->
    <div class="modal fade" id="modalRapidoCategoria" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-sm">
            <div class="modal-content">
                <form method="post" action="${pageContext.request.contextPath}/admin">
                    <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
                    <input type="hidden" name="action" value="crearCategoria">
                    <input type="hidden" name="redirectTo" value="/tickets/nuevo">
                    <input type="hidden" name="idNivelDefault" value="1">
                    <div class="modal-header"><h6 class="modal-title fw-bold">Nueva Categoría</h6><button type="button" class="btn-close" data-bs-dismiss="modal"></button></div>
                    <div class="modal-body">
                        <input type="text" name="nombre" class="form-control form-control-sm" placeholder="Nombre de Categoría" required>
                    </div>
                    <div class="modal-footer"><button type="submit" class="btn btn-success btn-sm w-100">Guardar</button></div>
                </form>
            </div>
        </div>
    </div>

    <!-- Modal Rápido Subcategoría -->
    <div class="modal fade" id="modalRapidoSubcategoria" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-sm">
            <div class="modal-content">
                <form method="post" action="${pageContext.request.contextPath}/admin">
                    <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
                    <input type="hidden" name="action" value="crearSubcategoria">
                    <input type="hidden" name="redirectTo" value="/tickets/nuevo">
                    <div class="modal-header"><h6 class="modal-title fw-bold">Nueva Subcategoría</h6><button type="button" class="btn-close" data-bs-dismiss="modal"></button></div>
                    <div class="modal-body">
                        <div class="mb-2">
                            <select name="idPadre" class="form-select form-select-sm" required>
                                <c:forEach var="c" items="${categorias}">
                                    <option value="${c.idCategoria}"><c:out value="${c.nombre}"/></option>
                                </c:forEach>
                            </select>
                        </div>
                        <input type="text" name="nombre" class="form-control form-control-sm" placeholder="Nombre de Subcategoría" required>
                    </div>
                    <div class="modal-footer"><button type="submit" class="btn btn-success btn-sm w-100">Guardar</button></div>
                </form>
            </div>
        </div>
    </div>
</c:if>

<script>
    document.addEventListener('DOMContentLoaded', function () {
        const selCat = document.getElementById('selectCategoria');
        const selSub = document.getElementById('selectSubcategoria');

        function filtrarSubcategorias() {
            const catId = selCat.value;
            Array.from(selSub.options).forEach(opt => {
                if (!opt.value) return;
                const coincide = opt.getAttribute('data-padre') === catId;
                opt.hidden = !coincide;
                opt.disabled = !coincide;
            });
            selSub.value = '';
        }

        if (selCat && selSub) {
            selCat.addEventListener('change', filtrarSubcategorias);
            filtrarSubcategorias();
        }
    });
</script>

<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
