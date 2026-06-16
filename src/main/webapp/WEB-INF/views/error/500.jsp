<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>500 - Erreur serveur</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="access-denied">
    <div style="font-size:5rem;margin-bottom:16px;font-weight:900;color:#e2e8f0">500</div>
    <h1 style="font-size:1.8rem;margin-bottom:8px">Erreur interne</h1>
    <p style="color:#64748b;margin-bottom:24px">Une erreur technique est survenue.</p>
    <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-primary">
        &#8592; Tableau de bord
    </a>
</div>
</body>
</html>
