<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Acceso - <c:out value="${appConfig['sistema.nombre']}" default="NexusITSM"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
</head>
<body class="bg-body-tertiary d-flex align-items-center min-vh-100">
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-5 col-lg-4">
            <div class="card shadow-sm border-0 rounded-4 p-4">
                <div class="text-center mb-4">
                    <div class="badge bg-primary fs-4 px-3 py-2 rounded-3 mb-2">
                        <c:out value="${appConfig['sistema.logo_texto']}" default="NX"/>
                    </div>
                    <h4 class="fw-bold mb-1"><c:out value="${appConfig['sistema.nombre']}" default="NexusITSM Service Desk"/></h4>
                    <p class="text-secondary small mb-0"><c:out value="${appConfig['sistema.subtitulo']}" default="Mesa de Ayuda ITSM"/></p>
                </div>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger py-2 small"><c:out value="${error}"/></div>
                </c:if>

                <form method="post" action="${pageContext.request.contextPath}/login">
                    <div class="mb-3">
                        <label class="form-label small fw-semibold">Usuario o Correo</label>
                        <input type="text" name="username" class="form-control" placeholder="admin" required autofocus>
                    </div>
                    <div class="mb-3">
                        <label class="form-label small fw-semibold">Contraseña</label>
                        <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                    </div>
                    <button type="submit" class="btn btn-primary w-100 fw-semibold py-2">
                        <i class="bi bi-shield-lock me-1"></i> Iniciar Sesión
                    </button>
                </form>

                <div class="mt-4 pt-3 border-top small text-secondary">
                    <div class="fw-semibold mb-1">Cuentas de prueba (SQL Server):</div>
                    <div>• Admin: <code>admin</code> / <code>Admin@2026</code></div>
                    <div>• Coordinador: <code>coordinador</code> / <code>Jefe@2026</code></div>
                    <div>• Técnico N1: <code>tecnico1</code> / <code>Tec@2026</code></div>
                    <div>• Solicitante: <code>usuario1</code> / <code>User@2026</code></div>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
