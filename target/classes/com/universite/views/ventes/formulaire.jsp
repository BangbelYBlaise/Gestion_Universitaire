<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Nouvelle vente" scope="request"/>
<c:set var="currentPage" value="ventes" scope="request"/>
<jsp:include page="../layout-header.jsp"/>

<div style="max-width:900px;">
<div class="card">
    <div class="card-header">
        <h3>➕ Enregistrer une nouvelle vente</h3>
        <a href="${pageContext.request.contextPath}/ventes/" class="btn btn-outline btn-sm">← Retour</a>
    </div>
    <div class="card-body">
        <form method="post" action="${pageContext.request.contextPath}/ventes/" id="formVente">

            <div class="form-grid" style="margin-bottom:20px;">
                <div class="form-group full">
                    <label>Client (optionnel)</label>
                    <select name="clientId" id="clientSelect">
                        <option value="">-- Client comptoir --</option>
                        <c:forEach var="c" items="${clients}">
                            <option value="${c.id}">${c.nomComplet} — ${c.telephone}</option>
                        </c:forEach>
                    </select>
                </div>
            </div>

            <!-- Sélecteur de produit -->
            <div class="card" style="background:#f8fafc;margin-bottom:20px;">
                <div class="card-body" style="padding:16px;">
                    <h4 style="margin-bottom:12px;color:#1a3c5e;">Ajouter un article</h4>
                    <div style="display:grid;grid-template-columns:2fr 1fr 1fr auto;gap:12px;align-items:end;">
                        <div class="form-group" style="margin:0;">
                            <label>Produit</label>
                            <select id="selProduit">
                                <option value="">-- Choisir un produit --</option>
                                <c:forEach var="p" items="${produits}">
                                    <option value="${p.id}"
                                            data-nom="${p.nom}"
                                            data-prix="${p.prix}"
                                            data-stock="${p.stock}">
                                        ${p.nom} (${p.stock} en stock) — <fmt:formatNumber value="${p.prix}" type="number" maxFractionDigits="0"/> FCFA
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-group" style="margin:0;">
                            <label>Quantité</label>
                            <input type="number" id="selQte" min="1" value="1">
                        </div>
                        <div class="form-group" style="margin:0;">
                            <label>Prix unitaire</label>
                            <input type="number" id="selPrix" min="0" step="1" placeholder="FCFA">
                        </div>
                        <button type="button" onclick="ajouterLigne()" class="btn btn-primary" style="height:40px;">
                            + Ajouter
                        </button>
                    </div>
                </div>
            </div>

            <!-- Tableau panier -->
            <div class="table-responsive" style="margin-bottom:20px;">
                <table id="tablePanier">
                    <thead>
                        <tr><th>Produit</th><th>Qté</th><th>Prix unit.</th><th>Sous-total</th><th></th></tr>
                    </thead>
                    <tbody id="lignePanier">
                        <tr id="ligneVide">
                            <td colspan="5" style="text-align:center;color:#94a3b8;padding:24px;">
                                Aucun article ajouté. Utilisez le formulaire ci-dessus.
                            </td>
                        </tr>
                    </tbody>
                    <tfoot>
                        <tr style="background:#f8fafc;font-weight:800;">
                            <td colspan="3" style="padding:12px 14px;text-align:right;">TOTAL</td>
                            <td colspan="2" id="totalAffiche" style="padding:12px 14px;font-size:18px;color:#1a3c5e;">0 FCFA</td>
                        </tr>
                    </tfoot>
                </table>
            </div>

            <!-- Champs cachés pour le POST -->
            <div id="champsHidden"></div>

            <div style="display:flex;gap:12px;justify-content:flex-end;padding-top:16px;border-top:1px solid #e2e8f0;">
                <a href="${pageContext.request.contextPath}/ventes/" class="btn btn-outline">Annuler</a>
                <button type="submit" id="btnValider" class="btn btn-accent" disabled>
                    ✅ Valider la vente
                </button>
            </div>
        </form>
    </div>
</div>
</div>

<script>
let panier = [];

document.getElementById('selProduit').addEventListener('change', function() {
    const opt = this.options[this.selectedIndex];
    if (opt.value) {
        document.getElementById('selPrix').value = opt.dataset.prix;
    }
});

function ajouterLigne() {
    const sel = document.getElementById('selProduit');
    const opt = sel.options[sel.selectedIndex];
    if (!opt.value) { alert('Choisissez un produit.'); return; }

    const qte = parseInt(document.getElementById('selQte').value);
    const prix = parseFloat(document.getElementById('selPrix').value);
    if (!qte || qte < 1) { alert('Quantité invalide.'); return; }
    if (isNaN(prix) || prix < 0) { alert('Prix invalide.'); return; }
    if (qte > parseInt(opt.dataset.stock)) {
        alert('Stock insuffisant ! Stock disponible : ' + opt.dataset.stock); return;
    }

    const existant = panier.findIndex(l => l.id == opt.value);
    if (existant >= 0) {
        panier[existant].qte += qte;
        panier[existant].sousTotal = panier[existant].qte * panier[existant].prix;
    } else {
        panier.push({ id: opt.value, nom: opt.dataset.nom, prix: prix, qte: qte, sousTotal: qte * prix });
    }
    sel.value = '';
    document.getElementById('selQte').value = 1;
    document.getElementById('selPrix').value = '';
    rafraichirPanier();
}

function supprimerLigne(idx) {
    panier.splice(idx, 1);
    rafraichirPanier();
}

function rafraichirPanier() {
    const tbody = document.getElementById('lignePanier');
    const ligneVide = document.getElementById('ligneVide');
    const champsHidden = document.getElementById('champsHidden');

    tbody.innerHTML = '';
    champsHidden.innerHTML = '';
    let total = 0;

    if (panier.length === 0) {
        tbody.innerHTML = '<tr id="ligneVide"><td colspan="5" style="text-align:center;color:#94a3b8;padding:24px;">Aucun article ajouté.</td></tr>';
        document.getElementById('btnValider').disabled = true;
    } else {
        panier.forEach((l, i) => {
            total += l.sousTotal;
            tbody.innerHTML += '<tr><td><strong>' + l.nom + '</strong></td><td>' + l.qte + '</td><td>' + l.prix.toFixed(0) + ' FCFA</td><td><strong>' + l.sousTotal.toFixed(0) + ' FCFA</strong></td><td><button type="button" onclick="supprimerLigne(' + i + ')" class="btn btn-danger btn-icon btn-sm">🗑️</button></td></tr>';
            champsHidden.innerHTML +=
                '<input type="hidden" name="produitId" value="' + l.id + '">' +
                '<input type="hidden" name="quantite" value="' + l.qte + '">' +
                '<input type="hidden" name="prixUnitaire" value="' + l.prix + '">';
        });
        document.getElementById('btnValider').disabled = false;
    }
    document.getElementById('totalAffiche').textContent = total.toFixed(0) + ' FCFA';
}
</script>

<jsp:include page="../layout-footer.jsp"/>
