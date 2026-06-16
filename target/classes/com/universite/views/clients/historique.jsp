<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Historique — ${client.nomComplet}" scope="request"/>
<c:set var="currentPage" value="clients" scope="request"/>
<jsp:include page="../layout-header.jsp"/>

<!-- Fiche client -->
<div class="card" style="margin-bottom:20px;">
    <div class="card-body">
        <div style="display:grid;grid-template-columns:auto 1fr;gap:20px;align-items:center;">
            <div style="width:64px;height:64px;border-radius:50%;background:#1a3c5e;display:flex;align-items:center;justify-content:center;font-size:26px;font-weight:800;color:white;">
                ${client.prenom.substring(0,1).toUpperCase()}${client.nom.substring(0,1).toUpperCase()}
            </div>
            <div>
                <h3 style="font-size:22px;font-weight:800;color:#1a3c5e;">${client.nomComplet}</h3>
                <div style="display:flex;gap:20px;margin-top:8px;flex-wrap:wrap;font-size:14px;color:#64748b;">
                    <c:if test="${not empty client.telephone}"><span>📞 ${client.telephone}</span></c:if>
                    <c:if test="${not empty client.email}"><span>✉️ ${client.email}</span></c:if>
                    <c:if test="${not empty client.ville}"><span>📍 ${client.ville}</span></c:if>
                    <c:if test="${not empty client.createdAt}">
                        <span>📅 Client depuis <fmt:formatDate value="${client.createdAt}" pattern="dd/MM/yyyy"/></span>
                    </c:if>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Stats rapides -->
<div class="kpi-grid" style="margin-bottom:20px;">
    <div class="kpi-card accent">
        <div class="kpi-icon">🧾</div>
        <div class="kpi-info">
            <div class="kpi-value">${historique.size()}</div>
            <div class="kpi-label">Total achats</div>
        </div>
    </div>
    <div class="kpi-card success">
        <div class="kpi-icon">💰</div>
        <div class="kpi-info">
            <div class="kpi-value"><fmt:formatNumber value="${totalDepense}" type="number" maxFractionDigits="0"/> FCFA</div>
            <div class="kpi-label">Total dépensé</div>
        </div>
    </div>
    <c:if test="${not empty historique}">
    <div class="kpi-card">
        <div class="kpi-icon">📅</div>
        <div class="kpi-info">
            <div class="kpi-value"><fmt:formatDate value="${historique[0].dateVente}" pattern="dd/MM/yyyy"/></div>
            <div class="kpi-label">Dernier achat</div>
        </div>
    </div>
    </c:if>
</div>

<!-- Historique des achats -->
<div class="card">
    <div class="card-header">
        <h3>📋 Historique des achats</h3>
        <a href="${pageContext.request.contextPath}/clients/" class="btn btn-outline btn-sm">← Retour</a>
    </div>
    <div class="table-responsive">
        <table>
            <thead>
                <tr>
                    <th>N° Facture</th>
                    <th>Date</th>
                    <th>Montant</th>
                    <th>Détails</th>
                </tr>
            </thead>
            <tbody>
            <c:forEach var="v" items="${historique}">
                <tr>
                    <td><strong>${v.numeroFacture}</strong></td>
                    <td><fmt:formatDate value="${v.dateVente}" pattern="dd/MM/yyyy HH:mm"/></td>
                    <td><strong><fmt:formatNumber value="${v.montantTotal}" type="number" maxFractionDigits="0"/> FCFA</strong></td>
                    <td>
                        <button class="btn btn-outline btn-sm"
                                onclick="voirDetail(${v.id})">👁 Voir</button>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty historique}">
                <tr><td colspan="4" style="text-align:center;color:#94a3b8;padding:32px;">Aucun achat enregistré pour ce client.</td></tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<!-- Modal détail vente -->
<div id="modalDetail" style="display:none;position:fixed;inset:0;background:rgba(0,0,0,.4);z-index:999;align-items:center;justify-content:center;">
    <div style="background:white;border-radius:12px;padding:28px;min-width:480px;max-width:640px;max-height:80vh;overflow-y:auto;position:relative;">
        <button onclick="fermerModal()" style="position:absolute;top:14px;right:14px;background:none;border:none;font-size:20px;cursor:pointer;">✕</button>
        <h3 style="margin-bottom:16px;color:#1a3c5e;">Détail de la vente</h3>
        <div id="modalContenu">Chargement...</div>
    </div>
</div>

<script>
function voirDetail(id) {
    document.getElementById('modalDetail').style.display = 'flex';
    fetch('${pageContext.request.contextPath}/ventes/detail/' + id)
        .then(r => r.json())
        .then(data => {
            let html = '<table style="width:100%;border-collapse:collapse;font-size:14px;">';
            html += '<thead><tr style="background:#f8fafc;"><th style="padding:8px;text-align:left;">Produit</th><th style="padding:8px;text-align:right;">Qté</th><th style="padding:8px;text-align:right;">Prix unit.</th><th style="padding:8px;text-align:right;">Sous-total</th></tr></thead><tbody>';
            let total = 0;
            data.forEach(d => {
                total += d.sousTotal;
                html += '<tr style="border-bottom:1px solid #f1f5f9;">';
                html += '<td style="padding:8px;">' + d.produitNom + ' <small style="color:#94a3b8;">(' + d.produitReference + ')</small></td>';
                html += '<td style="padding:8px;text-align:right;">' + d.quantite + '</td>';
                html += '<td style="padding:8px;text-align:right;">' + d.prixUnitaire.toFixed(0) + ' FCFA</td>';
                html += '<td style="padding:8px;text-align:right;font-weight:700;">' + d.sousTotal.toFixed(0) + ' FCFA</td>';
                html += '</tr>';
            });
            html += '</tbody><tfoot><tr style="background:#f8fafc;font-weight:800;"><td colspan="3" style="padding:10px;text-align:right;">TOTAL</td><td style="padding:10px;text-align:right;color:#1a3c5e;">' + total.toFixed(0) + ' FCFA</td></tr></tfoot></table>';
            document.getElementById('modalContenu').innerHTML = html;
        });
}
function fermerModal() {
    document.getElementById('modalDetail').style.display = 'none';
}
</script>

<jsp:include page="../layout-footer.jsp"/>
