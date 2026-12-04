<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es" data-bs-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${appConfig['sistema.nombre']}" default="NexusITSM Service Desk"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/itsm-theme.css" rel="stylesheet">

</head>
<body>
<aside id="workspaceNav" class="sidebar p-3 d-flex flex-column justify-content-between">
    <div>
        <div class="d-flex align-items-center gap-2 mb-4 px-2">
            <span class="badge rounded-3 p-2 fs-6" style="background: var(--brand-primary);">
                <c:out value="${appConfig['sistema.logo_texto']}" default="NX"/>
            </span>
            <div>
                <div class="fw-bold lh-1"><c:out value="${appConfig['sistema.nombre']}" default="NexusITSM"/></div>
                <small class="text-secondary" style="font-size: 0.72rem;">ITSM Service Desk</small>
            </div>
        </div>

        <c:set var="adminMode" value="${sessionScope.usuarioLogueado.administrador and (param.modo == 'admin' or pageContext.request.servletPath.startsWith('/admin'))}"/>
        <nav class="nav flex-column" aria-label="Navegación principal">
        <c:choose><c:when test="${adminMode}">
        <span class="nav-section">Administración</span>
        <a class="nav-link-itsm" href="${pageContext.request.contextPath}/dashboard?modo=admin">Panel ejecutivo</a>
        <a class="nav-link-itsm" href="${pageContext.request.contextPath}/admin">Usuarios y configuración</a>
        <a class="nav-link-itsm" href="${pageContext.request.contextPath}/admin/organizacion">Departamentos y equipos</a>
        <a class="nav-link-itsm" href="${pageContext.request.contextPath}/admin/extension">Servicios y automatización</a>
        <a class="nav-link-itsm" href="${pageContext.request.contextPath}/dashboard?modo=agente">Cambiar a agente</a>
        </c:when><c:otherwise>
        <span class="nav-section">Mesa de ayuda</span>
        <a class="nav-link-itsm" href="${pageContext.request.contextPath}/dashboard?modo=agente">Panel operativo</a>
        <a class="nav-link-itsm" href="${pageContext.request.contextPath}/tickets/lista">Bandeja de tickets</a>
        <a class="nav-link-itsm" href="${pageContext.request.contextPath}/tickets/nuevo">Registrar incidencia</a>
        <a class="nav-link-itsm" href="${pageContext.request.contextPath}/conocimiento">Base de conocimientos</a>
        <c:if test="${sessionScope.usuarioLogueado.administrador}"><a class="nav-link-itsm" href="${pageContext.request.contextPath}/dashboard?modo=admin">Cambiar a administrador</a></c:if>
        </c:otherwise></c:choose>
        <c:if test="${sessionScope.usuarioLogueado.tienePermiso('REPORTES_VER')}"><a class="nav-link-itsm" href="${pageContext.request.contextPath}/reportes">Reportes y SLA</a></c:if>
        </nav>
    </div>

    <div class="border-top pt-3">
        <div class="px-2 mb-2">
            <div class="fw-semibold small"><c:out value="${sessionScope.usuarioLogueado.nombreCompleto}"/></div>
            <div class="text-secondary" style="font-size: 0.75rem;"><c:out value="${sessionScope.usuarioLogueado.rolNombre}"/></div>
        </div>
        <div class="d-flex gap-2">
            <button id="btnToggleTheme" type="button" class="btn btn-sm btn-outline-secondary w-50" title="Modo Claro/Oscuro">
                <i class="bi bi-circle-half"></i> Tema
            </button>
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-sm btn-outline-danger w-50">
                <i class="bi bi-box-arrow-right"></i> Salir
            </a>
        </div>
    </div>
</aside>
<main class="main-content p-4"><div class="workspace-bar"><button type="button" id="toggleNav" class="btn btn-outline-secondary" aria-controls="workspaceNav" aria-expanded="true">Menú</button><span>NexusITSM / <c:out value="${adminMode ? 'Administración' : 'Operación'}"/></span></div>
