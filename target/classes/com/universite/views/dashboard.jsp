<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Tableau de bord" scope="request"/>
<c:set var="currentPage" value="dashboard" scope="request"/>
<jsp:include page="layout-header.jsp"/>

<!-- KPI Cards -->
<div class="kpi-grid">
    <div class="kpi-card accent">
        <div class="kpi-icon">📦</div>
        <div class="kpi-info">
            <div class="kpi-value">${nbProduits}</div>
            <div class="kpi-label">Produits en catalogue</div>
        </div>
    </div>
    <div class="kpi-card success">
        <div class="kpi-icon">👥</div>
        <div class="kpi-info">
            <div class="kpi-value">${nbClients}</div>
            <div class="kpi-label">Clients enregistrés</div>
        </div>
    </div>
    <div class="kpi-card">
        <div class="kpi-icon">🧾</div>
        <div class="kpi-info">
            <div class="kpi-value">${nbVentesMois}</div>
            <div class="kpi-label">Ventes ce mois</div>
        </div>
    </div>
    <div class="kpi-card warning">
        <div class="kpi-icon">💰</div>
        <div class="kpi-info">
            <div class="kpi-value"><fmt:formatNumber value="${caMois}" type="currency" currencySymbol="FCFA " maxFractionDigits="0"/></div>
            <div class="kpi-label">Chiffre d'affaires mois</div>
        </div>
    </div>
</div>

<!-- Alertes -->
<c:if test="${not empty expProche}">
<div class="alert alert-warning" data-auto-close>
    ⚠️ <strong>${expProche.size()} produit(s)</strong> arrivent à expiration dans les 30 prochains jours.
    <a href="${pageContext.request.contextPath}/produits/" style="margin-left:8px;color:inherit;font-weight:700;">Voir →</a>
</div>
</c:if>
<c:if test="${nbAlertes > 0}">
<div class="alert alert-danger" data-auto-close>
    🔴 <strong>${nbAlertes} produit(s)</strong> ont un stock en dessous du minimum.
    <a href="${pageContext.request.contextPath}/produits/" style="margin-left:8px;color:inherit;font-weight:700;">Voir →</a>
</div>
</c:if>

<!-- Graphiques -->
<div class="dashboard-graphs">

    <!-- Graphique ventes -->
    <div class="card">
        <div class="card-header">
            <h3>📊 Produits les plus / moins vendus</h3>
        </div>
        <div class="card-body">
            <div class="chart-container">
                <canvas id="chartVentes"></canvas>
            </div>
        </div>
    </div>

    <!-- Graphique stock restant -->
    <div class="card">
        <div class="card-header">
            <h3>🏗️ Stock restant par produit</h3>
        </div>
        <div class="card-body">
            <div class="chart-container">
                <canvas id="chartStock"></canvas>
            </div>
        </div>
    </div>
</div>

<!-- Alertes stock bas -->
<c:if test="${not empty stockBas}">
<div class="card" style="margin-bottom:24px;">
    <div class="card-header">
        <h3>🔴 Stock bas — réapprovisionnement nécessaire</h3>
        <span class="badge badge-danger">${stockBas.size()} produits</span>
    </div>
    <div class="table-responsive">
        <table>
            <thead>
                <tr>
                    <th>Produit</th><th>Référence</th><th>Stock actuel</th><th>Stock minimum</th><th>Action</th>
                </tr>
            </thead>
            <tbody>
            <c:forEach var="p" items="${stockBas}">
                <tr>
                    <td><strong>${p.nom}</strong></td>
                    <td><code>${p.reference}</code></td>
                    <td>
                        <div class="stock-bar-wrap">
                            <div class="stock-bar">
                                <div class="stock-bar-fill danger" style="width:${p.stock * 100 / (p.stockMinimum + 1)}%"></div>
                            </div>
                            <strong style="color:#dc2626">${p.stock}</strong>
                        </div>
                    </td>
                    <td>${p.stockMinimum}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/produits/modifier/${p.id}" class="btn btn-outline btn-sm">Modifier</a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>
</div>
</c:if>

<!-- Expiration proche -->
<c:if test="${not empty expProche}">
<div class="card">
    <div class="card-header">
        <h3>⏰ Produits à expiration proche</h3>
        <span class="badge badge-warning">${expProche.size()} produits</span>
    </div>
    <div class="table-responsive">
        <table>
            <thead>
                <tr><th>Produit</th><th>Référence</th><th>Stock</th><th>Date expiration</th><th>Statut</th></tr>
            </thead>
            <tbody>
            <c:forEach var="p" items="${expProche}">
                <tr>
                    <td><strong>${p.nom}</strong></td>
                    <td><code>${p.reference}</code></td>
                    <td>${p.stock}</td>
                    <td><fmt:formatDate value="${p.dateExpiration}" pattern="dd/MM/yyyy"/></td>
                    <td>
                        <c:choose>
                            <c:when test="${p.expire}"><span class="badge badge-danger">⛔ Expiré</span></c:when>
                            <c:otherwise><span class="badge badge-warning">⚠️ Bientôt</span></c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>
</div>
</c:if>

<!-- Chart.js initialisation -->
<script>
const labels = ${chartLabels};
const vendus = ${chartVendus};
const stocks = ${chartStocks};

// Graphique Ventes (barres horizontales)
new Chart(document.getElementById('chartVentes'), {
    type: 'bar',
    data: {
        labels: labels,
        datasets: [{
            label: 'Quantité vendue',
            data: vendus,
            backgroundColor: labels.map((_, i) =>
                i < 3 ? 'rgba(249,115,22,0.85)' :
                i >= labels.length - 2 ? 'rgba(220,38,38,0.6)' : 'rgba(37,99,168,0.7)'
            ),
            borderRadius: 6,
        }]
    },
    options: {
        indexAxis: 'y',
        responsive: true,
        maintainAspectRatio: false,
        plugins: { legend: { display: false } },
        scales: {
            x: { beginAtZero: true, grid: { color: '#f1f5f9' } },
            y: { grid: { display: false }, ticks: { font: { size: 11 } } }
        }
    }
});

// Graphique Stock (doughnut)
new Chart(document.getElementById('chartStock'), {
    type: 'doughnut',
    data: {
        labels: labels,
        datasets: [{
            data: stocks,
            backgroundColor: [
                '#1a3c5e','#2563a8','#f97316','#16a34a','#d97706',
                '#0284c7','#7c3aed','#db2777','#059669','#dc2626'
            ],
            borderWidth: 2, borderColor: 'white'
        }]
    },
    options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: {
            legend: { position: 'right', labels: { font: { size: 11 }, boxWidth: 14 } }
        }
    }
});
</script>

<jsp:include page="layout-footer.jsp"/>
