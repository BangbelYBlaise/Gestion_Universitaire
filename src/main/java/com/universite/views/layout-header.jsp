<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle != null ? pageTitle : 'Quincaillerie'} | Quincaillerie MVC</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <!-- Chart.js CDN -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
</head>
<body>

<!-- ── Sidebar ───────────────────────────────────────────── -->
<aside class="sidebar" id="sidebar">
    <div class="sidebar-logo">
        <!-- Logo SVG intégré — remplacez logo.svg ou logo.png par votre propre fichier dans /images/ -->
        <img src="${pageContext.request.contextPath}/images/logo.svg"
             alt="Logo Quincaillerie"
             style="width:48px;height:48px;object-fit:contain;border-radius:8px;background:white;padding:4px;"
             onerror="this.style.display='none';document.getElementById('logoPh').style.display='flex';">
        <div class="logo-placeholder" id="logoPh" style="display:none;">Q</div>
        <div>
            <h1>Quincaillerie</h1>
            <span>Gestion de stock</span>
        </div>
    </div>

    <nav class="sidebar-nav">
        <div class="nav-section">Principal</div>
        <a href="${pageContext.request.contextPath}/dashboard"
           class="nav-item ${currentPage == 'dashboard' ? 'active' : ''}">
            <span class="icon">🏠</span> Tableau de bord
        </a>

        <div class="nav-section">Catalogue</div>
        <a href="${pageContext.request.contextPath}/produits/"
           class="nav-item ${currentPage == 'produits' ? 'active' : ''}">
            <span class="icon">📦</span> Produits
            <c:if test="${nbAlertes > 0}">
                <span class="nav-badge">${nbAlertes}</span>
            </c:if>
        </a>

        <div class="nav-section">Commercial</div>
        <a href="${pageContext.request.contextPath}/clients/"
           class="nav-item ${currentPage == 'clients' ? 'active' : ''}">
            <span class="icon">👥</span> Clients
        </a>
        <a href="${pageContext.request.contextPath}/ventes/"
           class="nav-item ${currentPage == 'ventes' ? 'active' : ''}">
            <span class="icon">🧾</span> Ventes
        </a>
    </nav>

    <div class="sidebar-footer">
        © 2024 Quincaillerie MVC
    </div>
</aside>

<!-- ── Main ──────────────────────────────────────────────── -->
<div class="main-content">
    <header class="topbar">
        <h2>${pageTitle != null ? pageTitle : 'Tableau de bord'}</h2>
        <div class="topbar-actions">
            <a href="${pageContext.request.contextPath}/ventes/nouvelle" class="btn btn-accent">
                + Nouvelle vente
            </a>
            <a href="${pageContext.request.contextPath}/clients/nouveau" class="btn btn-outline">
                + Nouveau client
            </a>
        </div>
    </header>

    <main class="page-content">
