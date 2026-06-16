<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Connexion - UniGestion ENASTIC</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="login-page">
    <div class="login-box">
        <div class="login-logo">&#127979;</div>
        <h1>UniGestion</h1>
        <p>Systeme de Gestion Universitaire<br>ENASTIC &mdash; L2 DAWM</p>

        <c:if test="${not empty erreur}">
            <div class="alert alert-danger">${erreur}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="form-group" style="margin-bottom:14px">
                <label>Adresse e-mail</label>
                <input type="email" name="email"
                       placeholder="votre@email.td" required autofocus
                       style="padding:11px 14px;font-size:.95rem">
            </div>
            <div class="form-group" style="margin-bottom:22px">
                <label>Mot de passe</label>
                <input type="password" name="motDePasse"
                       placeholder="••••••••" required
                       style="padding:11px 14px;font-size:.95rem">
            </div>
            <button type="submit" class="btn btn-primary"
                    style="width:100%;justify-content:center;padding:12px;font-size:.95rem">
                Se connecter &#8594;
            </button>
        </form>

        <div class="login-hint">
            <strong>Comptes de test :</strong><br>
            Admin : admin@universite.td / admin123<br>
            Enseignant : b.hassaballah@universite.td / enseignant123<br>
            Etudiant : o.moussa@etudiant.td / etudiant123
        </div>
    </div>
</div>
</body>
</html>
