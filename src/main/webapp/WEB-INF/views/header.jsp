<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${pageTitle} - UniGestion ENASTIC</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<div class="sidebar">
    <div class="sidebar-header">
        <div class="sidebar-logo">
            <div class="sidebar-logo-icon">&#127979;</div>
            <div class="sidebar-logo-text">
                UniGestion
                <span>ENASTIC &bull; L2 DAWM</span>
            </div>
        </div>
    </div>

    <nav>
        <div class="nav-section">Principal</div>
        <a href="${pageContext.request.contextPath}/dashboard"
           class="${pageTitle == 'Tableau de bord' ? 'active' : ''}">
            <span class="icon">&#128202;</span> Tableau de bord
        </a>

        <div class="nav-section">Scolarite</div>
        <a href="${pageContext.request.contextPath}/dashboard/etudiants"
           class="${pageTitle == 'Etudiants' ? 'active' : ''}">
            <span class="icon">&#127890;</span> Etudiants
        </a>
        <a href="${pageContext.request.contextPath}/dashboard/enseignants"
           class="${pageTitle == 'Enseignants' ? 'active' : ''}">
            <span class="icon">&#128104;</span> Enseignants
        </a>
        <a href="${pageContext.request.contextPath}/dashboard/filieres"
           class="${pageTitle == 'Filieres' ? 'active' : ''}">
            <span class="icon">&#127979;</span> Filieres
        </a>
        <a href="${pageContext.request.contextPath}/dashboard/ue"
           class="${pageTitle == 'Unites d enseignement' ? 'active' : ''}">
            <span class="icon">&#128218;</span> Unites d ens.
        </a>

        <div class="nav-section">Notes</div>
        <a href="${pageContext.request.contextPath}/dashboard/notes"
           class="${pageTitle == 'Notes' ? 'active' : ''}">
            <span class="icon">&#128221;</span> Saisie des notes
        </a>
        <a href="${pageContext.request.contextPath}/dashboard/releve"
           class="${pageTitle == 'Releve de notes' ? 'active' : ''}">
            <span class="icon">&#128196;</span> Releves de notes
        </a>
    </nav>

    <div class="sidebar-footer">
        <a href="${pageContext.request.contextPath}/logout"
           class="btn btn-danger btn-sm" style="width:100%;justify-content:center">
            &#x21B5; Se deconnecter
        </a>
    </div>
</div>

<div class="main-content">
    <div class="topbar">
        <h1>${pageTitle}</h1>
        <div class="topbar-right">
            <div class="user-info">
                <div class="user-avatar">
                    ${sessionScope.user.prenom.substring(0,1)}${sessionScope.user.nom.substring(0,1)}
                </div>
                <div>
                    <div class="user-name">${sessionScope.user.nomComplet}</div>
                    <span class="role-badge role-${sessionScope.role}">${sessionScope.role}</span>
                </div>
            </div>
        </div>
    </div>
    <div class="content">
