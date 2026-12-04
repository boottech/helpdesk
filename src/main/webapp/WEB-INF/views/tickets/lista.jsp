<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp"/>

<div class="d-flex justify-content-between align-items-center mb-3">
    <h3 class="fw-bold mb-0">Gestión de Incidencias y Requerimientos</h3>
    <a href="${pageContext.request.contextPath}/tickets/nuevo" class="btn btn-primary">
        <i class="bi bi-plus-circle me-1"></i> Nuevo Ticket
    </a>
</div>

<form method="get" action="${pageContext.request.contextPath}/tickets/lista" class="kpi-card p-3 mb-3">
    <div class="row g-2">
        <div class="col-md-4">
            <input type="text" name="q" value="${param.q}" class="form-control" placeholder="Buscar por código, asunto o solicitante...">
        </div>
        <div class="col-md-2">
            <select name="estado" class="form-select">
                <option value="">Todos los estados</option>
                <option value="PENDIENTE_ASIGNACION">Pendiente Asignación</option>
                <option value="ASIGNADO">Asignado</option>
                <option value="EN_ATENCION">En Atención</option>
                <option value="EN_ESPERA_USUARIO">En Espera Usuario</option>
                <option value="ESCALADO">Escalado</option>
                <option value="RESUELTO">Resuelto</option>
                <option value="CERRADO">Cerrado</option>
            </select>
        </div>
        <div class="col-md-2">
            <select name="prioridad" class="form-select">
                <option value="">Prioridad</option>
                <option value="CRITICA">Crítica</option>
                <option value="ALTA">Alta</option>
                <option value="MEDIA">Media</option>
                <option value="BAJA">Baja</option>
            </select>
        </div>
        <div class="col-md-2">
            <select name="nivel" class="form-select">
                <option value="">Nivel</option>
                <option value="N1">N1</option>
                <option value="N2">N2</option>
                <option value="N3">N3</option>
            </select>
        </div>
        <div class="col-md-2">
            <button type="submit" class="btn btn-outline-primary w-100"><i class="bi bi-funnel"></i> Filtrar</button>
        </div>
    </div>
</form>

<div class="kpi-card p-3">
    <div class="table-responsive">
        <table class="table table-hover align-middle">
            <thead>
                <tr>
                    <th>Código</th>
                    <th>Tipo</th>
                    <th>Asunto</th>
                    <th>Oficina</th>
                    <th>Prioridad</th>
                    <th>Nivel</th>
                    <th>Estado</th>
                    <th>Indicador SLA</th>
                    <th>Acción</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="t" items="${tickets}">
                    <tr>
                        <td class="fw-bold"><c:out value="${t.codigoTicket}"/></td>
                        <td><span class="badge bg-info-subtle text-info-emphasis"><c:out value="${t.tipo}"/></span></td>
                        <td><c:out value="${t.titulo}"/></td>
                        <td class="small"><c:out value="${t.oficinaNombre}"/></td>
                        <td><span class="badge bg-secondary"><c:out value="${t.prioridad}"/></span></td>
                        <td><span class="badge bg-dark"><c:out value="${t.nivelCodigo}"/></span></td>
                        <td><c:out value="${t.estado}"/></td>
                        <td><span class="badge badge-sla-${t.estadoSlaVisual}"><c:out value="${t.estadoSlaVisual}"/></span></td>
                        <td>
                            <a href="${pageContext.request.contextPath}/tickets/detalle?id=${t.idTicket}" class="btn btn-sm btn-outline-primary">
                                Gestionar
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>
<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
