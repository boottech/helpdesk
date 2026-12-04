<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp"/>

<div class="d-flex justify-content-between align-items-center mb-4">
    <div>
        <h3 class="fw-bold mb-0">Reportes Estadísticos y Desempeño</h3>
        <small class="text-secondary">Exportación en formatos CSV, Excel y vista de impresión PDF</small>
    </div>
    <div class="d-flex gap-2">
        <a href="${pageContext.request.contextPath}/reportes?export=csv" class="btn btn-outline-primary btn-sm">
            <i class="bi bi-filetype-csv"></i> Exportar CSV
        </a>
        <a href="${pageContext.request.contextPath}/reportes?export=excel" class="btn btn-outline-success btn-sm">
            <i class="bi bi-file-earmark-excel"></i> Exportar Excel
        </a>
        <button onclick="window.print()" class="btn btn-outline-danger btn-sm">
            <i class="bi bi-file-earmark-pdf"></i> Imprimir / PDF
        </button>
    </div>
</div>

<div class="kpi-card p-3 mb-4">
    <h6 class="fw-bold mb-3">Productividad y Carga por Técnico (N1 / N2 / N3)</h6>
    <div class="table-responsive">
        <table class="table table-bordered align-middle mb-0">
            <thead>
                <tr>
                    <th>Técnico</th>
                    <th>Nivel</th>
                    <th>Tickets Asignados</th>
                    <th>Resueltos</th>
                    <th>Pendientes</th>
                    <th>Tiempo Promedio Resolución (min)</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="r" items="${rendimientoTecnicos}">
                    <tr>
                        <td class="fw-semibold"><c:out value="${r.tecnico}"/></td>
                        <td><span class="badge bg-dark"><c:out value="${r.nivel}"/></span></td>
                        <td><c:out value="${r.asignados}"/></td>
                        <td class="text-success fw-bold"><c:out value="${r.resueltos}"/></td>
                        <td class="text-warning-emphasis"><c:out value="${r.pendientes}"/></td>
                        <td><c:out value="${r.promedioMin}"/> min</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<div class="row g-3">
    <div class="col-md-6">
        <div class="kpi-card p-3">
            <h6 class="fw-bold mb-3">Incidencias por Oficina / Dependencia</h6>
            <table class="table table-sm mb-0">
                <thead><tr><th>Oficina</th><th>Total Tickets</th></tr></thead>
                <tbody>
                    <c:forEach var="o" items="${porOficina}">
                        <tr><td><c:out value="${o.etiqueta}"/></td><td class="fw-bold"><c:out value="${o.cantidad}"/></td></tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
    <div class="col-md-6">
        <div class="kpi-card p-3">
            <h6 class="fw-bold mb-3">Incidencias por Nivel de Atención</h6>
            <table class="table table-sm mb-0">
                <thead><tr><th>Nivel</th><th>Total Tickets</th></tr></thead>
                <tbody>
                    <c:forEach var="n" items="${porNivel}">
                        <tr><td><c:out value="${n.etiqueta}"/></td><td class="fw-bold"><c:out value="${n.cantidad}"/></td></tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>
<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
