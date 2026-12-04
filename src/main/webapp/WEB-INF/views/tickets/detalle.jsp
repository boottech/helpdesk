<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp"/>

<div class="d-flex justify-content-between align-items-center mb-3">
    <div>
        <span class="badge bg-dark me-2"><c:out value="${ticket.codigoTicket}"/></span>
        <span class="badge badge-sla-${ticket.estadoSlaVisual} me-2">SLA: <c:out value="${ticket.estadoSlaVisual}"/></span>
        <h4 class="fw-bold d-inline"><c:out value="${ticket.titulo}"/></h4>
    </div>
    <a href="${pageContext.request.contextPath}/tickets/lista" class="btn btn-sm btn-outline-secondary">Volver</a>
</div>

<div class="row g-3">
    <div class="col-lg-8">
        <div class="kpi-card p-3 mb-3">
            <h6 class="fw-bold">Descripción del Problema</h6>
            <p class="mb-2"><c:out value="${ticket.descripcion}"/></p>
            <div class="small text-secondary">
                Solicitante: <strong><c:out value="${ticket.solicitanteNombre}"/></strong> |
                Oficina: <strong><c:out value="${ticket.oficinaNombre}"/></strong> |
                Categoría: <strong><c:out value="${ticket.categoriaNombre}"/></strong>
            </div>
        </div>

        <c:if test="${not empty escalamientos}">
            <div class="kpi-card p-3 mb-3 border-warning">
                <h6 class="fw-bold text-warning-emphasis"><i class="bi bi-diagram-3 me-1"></i> Trazabilidad de Escalamiento</h6>
                <c:forEach var="e" items="${escalamientos}">
                    <div class="small border-bottom py-2">
                        <strong><c:out value="${e.nivelOrigen}"/> &rarr; <c:out value="${e.nivelDestino}"/></strong>
                        (Tiempo en nivel previo: <c:out value="${e.minutos}"/> min) — Ejecutado por <c:out value="${e.ejecutor}"/>:
                        <em>"<c:out value="${e.motivo}"/>"</em>
                    </div>
                </c:forEach>
            </div>
        </c:if>

        <div class="kpi-card p-3 mb-3">
            <h6 class="fw-bold mb-3">Línea de Tiempo e Interacciones</h6>
            <c:forEach var="i" items="${interacciones}">
                <div class="p-3 mb-2 rounded-3 ${i.esPrivado ? 'bg-warning-subtle border border-warning' : 'bg-body-tertiary'}">
                    <div class="d-flex justify-content-between small mb-1">
                        <strong><c:out value="${i.usuarioNombre}"/> (<c:out value="${i.rolNombre}"/>)</strong>
                        <span class="text-secondary"><c:out value="${i.tipoInteraccion}"/> • <c:out value="${i.fechaRegistro}"/></span>
                    </div>
                    <div><c:out value="${i.mensaje}"/></div>
                </div>
            </c:forEach>

            <form method="post" action="${pageContext.request.contextPath}/tickets" class="mt-3">
                <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
                <input type="hidden" name="action" value="comentar">
                <input type="hidden" name="idTicket" value="${ticket.idTicket}">
                <textarea name="mensaje" rows="3" class="form-control mb-2" required placeholder="Escribir respuesta o seguimiento técnico..."></textarea>
                <div class="d-flex justify-content-between align-items-center">
                    <c:if test="${sessionScope.usuarioLogueado.tienePermiso('TICKET_ATENDER')}">
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" name="esPrivado" id="chkPrivado">
                            <label class="form-check-label small" for="chkPrivado">Nota interna (solo técnicos)</label>
                        </div>
                    </c:if>
                    <button type="submit" class="btn btn-primary btn-sm">Publicar Interacción</button>
                </div>
            <label class="d-block"><input type="checkbox" name="respuestaEfectiva"> Comunicación efectiva con el solicitante (no nota interna)</label></form>
        </div>
    </div>

    <div class="col-lg-4">
        <div class="kpi-card p-3 mb-3">
            <h6 class="fw-bold">Acuerdo de Nivel de Servicio (SLA)</h6>
            <div class="small mb-1">Política: <strong><c:out value="${ticket.slaNombre}"/></strong></div>
            <div class="small mb-1">Límite 1ra Respuesta: <strong><c:out value="${ticket.fechaLimiteRespuesta}"/></strong></div>
            <div class="small mb-1">Límite Resolución: <strong><c:out value="${ticket.fechaLimiteResolucion}"/></strong></div>
            <div class="small">Tiempo pausado acumulado: <strong><c:out value="${ticket.minutosPausados}"/> min</strong></div>
        </div>

        <c:if test="${sessionScope.usuarioLogueado.tienePermiso('TICKET_ATENDER')}">
            <div class="kpi-card p-3 mb-3">
                <h6 class="fw-bold">Actualizar Estado / Resolver</h6>
                <form method="post" action="${pageContext.request.contextPath}/tickets">
                    <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
                    <input type="hidden" name="action" value="cambiarEstado">
                    <input type="hidden" name="idTicket" value="${ticket.idTicket}">
                    <select name="estado" class="form-select form-select-sm mb-2">
                        <option value="EN_ATENCION">En Atención</option>
                        <option value="EN_ESPERA_USUARIO">En Espera del Usuario (Pausa SLA)</option>
                        <option value="EN_ESPERA_TERCEROS">En Espera de Terceros (Pausa SLA)</option>
                        <option value="RESUELTO">Resuelto</option>
                        <option value="CERRADO">Cerrado</option>
                        <option value="REABIERTO">Reabierto</option>
                    </select>
                    <textarea name="comentario" rows="2" class="form-control form-control-sm mb-2" required placeholder="Detalle técnico o solución aplicada..."></textarea>
                    <button type="submit" class="btn btn-success btn-sm w-100">Guardar Estado</button>
                </form>
            </div>

            <div class="kpi-card p-3 mb-3">
                <h6 class="fw-bold">Escalamiento N1 / N2 / N3</h6>
                <div class="small text-secondary mb-2">Nivel actual: <strong><c:out value="${ticket.nivelCodigo}"/></strong></div>
                <form method="post" action="${pageContext.request.contextPath}/tickets">
                    <input type="hidden" name="csrfToken" value="${sessionScope.CSRF_TOKEN}">
                    <input type="hidden" name="action" value="escalar">
                    <input type="hidden" name="idTicket" value="${ticket.idTicket}">
                    <select name="idNivelDestino" class="form-select form-select-sm mb-2" required>
                        <c:forEach var="n" items="${niveles}">
                            <option value="${n.idNivel}"><c:out value="${n.codigo}"/> - <c:out value="${n.nombre}"/></option>
                        </c:forEach>
                    </select>
                    <select name="idTecnicoDestino" class="form-select form-select-sm mb-2">
                        <option value="">-- Asignar técnico especialista --</option>
                        <c:forEach var="tec" items="${tecnicos}">
                            <option value="${tec.idUsuario}">[<c:out value="${tec.nivelCodigo}"/>] <c:out value="${tec.nombreCompleto}"/></option>
                        </c:forEach>
                    </select>
                    <textarea name="motivo" rows="2" class="form-control form-control-sm mb-2" required placeholder="Motivo técnico del escalamiento..."></textarea>
                    <button type="submit" class="btn btn-warning btn-sm w-100">Escalar Ticket</button>
                </form>
            </div>
        </c:if>
    </div>
</div>
<c:forEach items="${valoresCampos}" var="campo"><p><strong><c:out value="${campo.etiqueta}"/>:</strong> <c:out value="${campo.valor}"/></p></c:forEach><jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
