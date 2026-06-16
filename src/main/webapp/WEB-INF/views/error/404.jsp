<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>404 - Page introuvable</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="access-denied">
    <div style="font-size:5rem;margin-bottom:16px;font-weight:900;color:#e2e8f0">404</div>
    <h1 style="font-size:1.8rem;margin-bottom:8px">Page introuvable</h1>
    <p style="color:#64748b;margin-bottom:24px">La page demandee n existe pas.</p>
    <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-primary">
        &#8592; Tableau de bord
    </a>
</div>
</body>
</html>
