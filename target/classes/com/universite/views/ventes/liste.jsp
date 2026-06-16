<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Ventes" scope="request"/>
<c:set var="currentPage" value="ventes" scope="request"/>
<jsp:include page="../layout-header.jsp"/>

<c:if test="${param.msg == 'ok'}">
    <div class="alert alert-success" data-auto-close>✅ Vente enregistrée avec succès.</div>
</c:if>

<div style="display:flex;justify-content:flex-end;margin-bottom:18px;">
    <a href="${pageContext.request.contextPath}/ventes/nouvelle" class="btn btn-accent">+ Nouvelle vente</a>
</div>

<div class="card">
    <div class="card-header">
        <h3>🧾 Historique des ventes (${ventes.size()})</h3>
    </div>
    <div class="table-responsive">
        <table>
            <thead>
                <tr>
                    <th>N° Facture</th><th>Date</th><th>Client</th>
                    <th>Montant</th><th>Détails</th>
                </tr>
            </thead>
            <tbody>
            <c:forEach var="v" items="${ventes}">
                <tr>
                    <td><strong>${v.numeroFacture}</strong></td>
                    <td><fmt:formatDate value="${v.dateVente}" pattern="dd/MM/yyyy HH:mm"/></td>
                    <td>${v.clientNomComplet.trim().isEmpty() ? '— Client comptoir' : v.clientNomComplet}</td>
                    <td><strong><fmt:formatNumber value="${v.montantTotal}" type="number" maxFractionDigits="0"/> FCFA</strong></td>
                    <td>
                        <button class="btn btn-outline btn-sm" onclick="voirDetail(${v.id}, '${v.numeroFacture}')">
                            👁 Voir
                        </button>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty ventes}">
                <tr><td colspan="5" style="text-align:center;color:#94a3b8;padding:32px;">Aucune vente enregistrée.</td></tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<!-- Modal -->
<div id="modalDetail" style="display:none;position:fixed;inset:0;background:rgba(0,0,0,.4);z-index:999;align-items:center;justify-content:center;">
    <div style="background:white;border-radius:12px;padding:28px;min-width:520px;max-width:680px;max-height:80vh;overflow-y:auto;position:relative;">
        <button onclick="document.getElementById('modalDetail').style.display='none'" style="position:absolute;top:14px;right:14px;background:none;border:none;font-size:20px;cursor:pointer;">✕</button>
        <h3 id="modalTitre" style="margin-bottom:16px;color:#1a3c5e;">Détail</h3>
        <div id="modalContenu">Chargement...</div>
    </div>
</div>

<script>
function voirDetail(id, facture) {
    document.getElementById('modalTitre').textContent = 'Facture ' + facture;
    document.getElementById('modalContenu').innerHTML = 'Chargement...';
    document.getElementById('modalDetail').style.display = 'flex';
    fetch('${pageContext.request.contextPath}/ventes/detail/' + id)
        .then(r => r.json())
        .then(data => {
            let html = '<table style="width:100%;border-collapse:collapse;font-size:14px;">';
            html += '<thead><tr style="background:#f8fafc;"><th style="padding:8px;text-align:left;">Produit</th><th style="padding:8px;text-align:right;">Qté</th><th style="padding:8px;text-align:right;">Prix unit.</th><th style="padding:8px;text-align:right;">Sous-total</th></tr></thead><tbody>';
            let total = 0;
            data.forEach(d => {
                total += d.sousTotal;
                html += '<tr style="border-bottom:1px solid #f1f5f9;"><td style="padding:8px;">' + d.produitNom + '</td><td style="padding:8px;text-align:right;">' + d.quantite + '</td><td style="padding:8px;text-align:right;">' + d.prixUnitaire.toFixed(0) + ' FCFA</td><td style="padding:8px;text-align:right;font-weight:700;">' + d.sousTotal.toFixed(0) + ' FCFA</td></tr>';
            });
            html += '</tbody><tfoot><tr style="background:#f8fafc;font-weight:800;"><td colspan="3" style="padding:10px;text-align:right;">TOTAL</td><td style="padding:10px;text-align:right;color:#1a3c5e;">' + total.toFixed(0) + ' FCFA</td></tr></tfoot></table>';
            document.getElementById('modalContenu').innerHTML = html;
        });
}
</script>

<jsp:include page="../layout-footer.jsp"/>
