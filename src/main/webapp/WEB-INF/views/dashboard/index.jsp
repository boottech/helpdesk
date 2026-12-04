<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp"/>

<div class="d-flex justify-content-between align-items-center mb-4">
    <div>
        <h3 class="fw-bold mb-0">Dashboard Operativo ITSM</h3>
        <small class="text-secondary">Métricas en tiempo real desde Microsoft SQL Server</small>
    </div>
    <a href="${pageContext.request.contextPath}/tickets/nuevo" class="btn btn-primary">
        <i class="bi bi-plus-lg me-1"></i> Registrar Incidencia
    </a>
</div>

<div class="row g-3 mb-4">
    <div class="col-6 col-md-3">
        <div class="kpi-card p-3">
            <div class="text-secondary small">Total Tickets</div>
            <div class="fs-2 fw-bold"><c:out value="${kpis.total}"/></div>
            <span class="badge bg-primary-subtle text-primary">Abiertos: <c:out value="${kpis.abiertos}"/></span>
        </div>
    </div>
    <div class="col-6 col-md-3">
        <div class="kpi-card p-3">
            <div class="text-secondary small">Cumplimiento SLA</div>
            <div class="fs-2 fw-bold text-success"><c:out value="${kpis.cumplimientoSla}"/>%</div>
            <span class="badge bg-danger-subtle text-danger">Vencidos: <c:out value="${kpis.vencidos}"/></span>
        </div>
    </div>
    <div class="col-6 col-md-3">
        <div class="kpi-card p-3">
            <div class="text-secondary small">En Atención / Escalados</div>
            <div class="fs-2 fw-bold text-info"><c:out value="${kpis.enAtencion}"/></div>
            <span class="badge bg-warning-subtle text-warning-emphasis">Por vencer: <c:out value="${kpis.porVencer}"/></span>
        </div>
    </div>
    <div class="col-6 col-md-3">
        <div class="kpi-card p-3">
            <div class="text-secondary small">Tiempo Prom. Resolución</div>
            <div class="fs-2 fw-bold"><c:out value="${kpis.avgResMin}"/> <span class="fs-6 fw-normal">min</span></div>
            <span class="badge bg-secondary-subtle text-secondary-emphasis">1ra Resp: <c:out value="${kpis.avgRespMin}"/> min</span>
        </div>
    </div>
</div>

<div class="row g-3 mb-4">
    <div class="col-md-4">
        <div class="kpi-card p-3 h-100">
            <h6 class="fw-bold mb-3">Incidencias por Prioridad</h6>
            <canvas id="chartPrioridad"></canvas>
        </div>
    </div>
    <div class="col-md-4">
        <div class="kpi-card p-3 h-100">
            <h6 class="fw-bold mb-3">Distribución por Nivel (N1 / N2 / N3)</h6>
            <canvas id="chartNivel"></canvas>
        </div>
    </div>
    <div class="col-md-4">
        <div class="kpi-card p-3 h-100">
            <h6 class="fw-bold mb-3">Tickets por Oficina</h6>
            <canvas id="chartOficina"></canvas>
        </div>
    </div>
</div>

<div class="kpi-card p-3">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h6 class="fw-bold mb-0">Tickets Recientes</h6>
        <a href="${pageContext.request.contextPath}/tickets/lista" class="btn btn-sm btn-outline-primary">Ver todos</a>
    </div>
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0">
            <thead>
                <tr>
                    <th>Código</th>
                    <th>Asunto</th>
                    <th>Prioridad</th>
                    <th>Nivel</th>
                    <th>Estado</th>
                    <th>SLA</th>
                    <th>Técnico</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="t" items="${recientes}">
                    <tr>
                        <td><a class="fw-semibold text-decoration-none" href="${pageContext.request.contextPath}/tickets/detalle?id=${t.idTicket}"><c:out value="${t.codigoTicket}"/></a></td>
                        <td><c:out value="${t.titulo}"/></td>
                        <td><span class="badge bg-secondary"><c:out value="${t.prioridad}"/></span></td>
                        <td><span class="badge bg-dark"><c:out value="${t.nivelCodigo}"/></span></td>
                        <td><c:out value="${t.estado}"/></td>
                        <td><span class="badge badge-sla-${t.estadoSlaVisual}"><c:out value="${t.estadoSlaVisual}"/></span></td>
                        <td><c:out value="${t.tecnicoNombre}" default="Sin asignar"/></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', () => {
    const dataPrio = ${jsonPrioridad};
    const dataNivel = ${jsonNivel};
    const dataOfi = ${jsonOficina};

    new Chart(document.getElementById('chartPrioridad'), {
        type: 'doughnut',
        data: {
            labels: dataPrio.map(x => x.etiqueta),
            datasets: [{ data: dataPrio.map(x => x.cantidad), backgroundColor: ['#dc2626','#f97316','#2563eb','#64748b'] }]
        }
    });

    new Chart(document.getElementById('chartNivel'), {
        type: 'bar',
        data: {
            labels: dataNivel.map(x => x.etiqueta),
            datasets: [{ label: 'Tickets', data: dataNivel.map(x => x.cantidad), backgroundColor: '#2563eb' }]
        }
    });

    new Chart(document.getElementById('chartOficina'), {
        type: 'bar',
        data: {
            labels: dataOfi.map(x => x.etiqueta),
            datasets: [{ label: 'Tickets', data: dataOfi.map(x => x.cantidad), backgroundColor: '#0d9488' }]
        },
        options: { indexAxis: 'y' }
    });
});
</script>
<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
