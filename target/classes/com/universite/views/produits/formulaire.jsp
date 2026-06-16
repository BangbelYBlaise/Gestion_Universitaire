<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="${empty produit ? 'Nouveau produit' : 'Modifier produit'}" scope="request"/>
<c:set var="currentPage" value="produits" scope="request"/>
<jsp:include page="../layout-header.jsp"/>

<div style="max-width:820px;">
<div class="card">
    <div class="card-header">
        <h3>${empty produit ? '➕ Ajouter un produit' : '✏️ Modifier — '.concat(produit.nom)}</h3>
        <a href="${pageContext.request.contextPath}/produits/" class="btn btn-outline btn-sm">← Retour</a>
    </div>
    <div class="card-body">
        <form method="post" action="${pageContext.request.contextPath}/produits/">
            <c:if test="${not empty produit}">
                <input type="hidden" name="id" value="${produit.id}">
            </c:if>

            <div class="form-grid">
                <div class="form-group">
                    <label>Nom du produit *</label>
                    <input type="text" name="nom" value="${produit.nom}" required placeholder="Ex: Vis à bois 4x40mm">
                </div>
                <div class="form-group">
                    <label>Référence *</label>
                    <input type="text" name="reference" value="${produit.reference}" required placeholder="Ex: VIS-4X40-100">
                </div>
                <div class="form-group">
                    <label>Catégorie *</label>
                    <select name="categorie" id="categorieSelect" required onchange="toggleNouvelleCategorie()">
                        <c:forEach var="cat" items="${categories}">
                            <option value="${cat}" ${produit.categorie == cat ? 'selected' : ''}>${cat}</option>
                        </c:forEach>
                        <option value="__nouvelle__">➕ Nouvelle catégorie...</option>
                    </select>
                </div>
                <div class="form-group" id="nouvelleCategorieGroup" style="display:none;">
                    <label>Nom de la nouvelle catégorie</label>
                    <input type="text" name="nouvelleCategorie" id="nouvelleCategorie" placeholder="Ex: Jardinage">
                </div>
                <div class="form-group">
                    <label>Prix de vente (FCFA) *</label>
                    <input type="number" name="prix" value="${produit.prix}"
                           required min="0" step="1" placeholder="0">
                </div>
                <div class="form-group">
                    <label>Quantité en stock *</label>
                    <input type="number" name="stock" value="${produit.stock}"
                           required min="0" placeholder="0">
                </div>
                <div class="form-group">
                    <label>Stock minimum (alerte)</label>
                    <input type="number" name="stockMinimum" value="${produit.stockMinimum != 0 ? produit.stockMinimum : 5}"
                           min="0" placeholder="5">
                </div>
                <div class="form-group">
                    <label>Date d'expiration <small style="font-weight:400;color:#64748b;">(si applicable)</small></label>
                    <input type="date" name="dateExpiration"
                           value="<fmt:formatDate value='${produit.dateExpiration}' pattern='yyyy-MM-dd'/>">
                </div>
                <div class="form-group">
                    <label>Image (chemin ou URL)</label>
                    <input type="text" name="image" value="${produit.image}" placeholder="/images/produits/ref.jpg">
                </div>
                <div class="form-group full">
                    <label>Description</label>
                    <textarea name="description" placeholder="Description du produit...">${produit.description}</textarea>
                </div>
            </div>

            <div style="display:flex;gap:12px;justify-content:flex-end;margin-top:24px;padding-top:20px;border-top:1px solid #e2e8f0;">
                <a href="${pageContext.request.contextPath}/produits/" class="btn btn-outline">Annuler</a>
                <button type="submit" class="btn btn-accent">
                    ${empty produit ? '✅ Enregistrer le produit' : '💾 Sauvegarder'}
                </button>
            </div>
        </form>
    </div>
</div>
</div>

<script>
function toggleNouvelleCategorie() {
    const sel = document.getElementById('categorieSelect');
    const grp = document.getElementById('nouvelleCategorieGroup');
    const input = document.getElementById('nouvelleCategorie');
    if (sel.value === '__nouvelle__') {
        grp.style.display = 'flex';
        input.required = true;
    } else {
        grp.style.display = 'none';
        input.required = false;
        input.value = '';
    }
}
</script>

<jsp:include page="../layout-footer.jsp"/>
