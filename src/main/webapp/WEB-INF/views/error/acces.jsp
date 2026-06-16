<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Acces refuse</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="access-denied">
    <div style="font-size:4rem;margin-bottom:16px">&#128274;</div>
    <h1 style="font-size:2rem;margin-bottom:8px;color:#be123c">Acces refuse</h1>
    <p style="color:#64748b;margin-bottom:24px">${erreurAcces}</p>
    <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-primary">
        &#8592; Retour au tableau de bord
    </a>
</div>
</body>
</html>
