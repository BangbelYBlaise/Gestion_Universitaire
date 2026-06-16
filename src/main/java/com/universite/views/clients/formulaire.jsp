<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="${empty client ? 'Nouveau client' : 'Modifier client'}" scope="request"/>
<c:set var="currentPage" value="clients" scope="request"/>
<jsp:include page="../layout-header.jsp"/>

<div style="max-width:760px;">
    <div class="card">
        <div class="card-header">
            <h3>${empty client ? '➕ Enregistrer un nouveau client' : '✏️ Modifier le client — '.concat(client.nomComplet)}</h3>
            <a href="${pageContext.request.contextPath}/clients/" class="btn btn-outline btn-sm">← Retour</a>
        </div>
        <div class="card-body">

            <form method="post" action="${pageContext.request.contextPath}/clients/">
                <c:if test="${not empty client}">
                    <input type="hidden" name="id" value="${client.id}">
                </c:if>

                <div class="form-grid">
                    <div class="form-group">
                        <label for="nom">Nom *</label>
                        <input type="text" id="nom" name="nom"
                               value="${client.nom}" required placeholder="Nom de famille">
                    </div>
                    <div class="form-group">
                        <label for="prenom">Prénom *</label>
                        <input type="text" id="prenom" name="prenom"
                               value="${client.prenom}" required placeholder="Prénom">
                    </div>
                    <div class="form-group">
                        <label for="telephone">Téléphone <small style="font-weight:400;color:#64748b;">(optionnel)</small></label>
                        <input type="text" id="telephone" name="telephone"
                               value="${client.telephone}" placeholder="+235 xx xx xx xx">
                    </div>
                    <div class="form-group">
                        <label for="email">Email <small style="font-weight:400;color:#64748b;">(optionnel)</small></label>
                        <input type="text" id="email" name="email"
                               value="${client.email}" placeholder="exemple@email.com">
                    </div>
                    <div class="form-group">
                        <label for="ville">Ville <small style="font-weight:400;color:#64748b;">(optionnel)</small></label>
                        <input type="text" id="ville" name="ville"
                               value="${client.ville}" placeholder="N'Djamena...">
                    </div>
                    <div class="form-group full">
                        <label for="adresse">Adresse complète <small style="font-weight:400;color:#64748b;">(optionnel)</small></label>
                        <textarea id="adresse" name="adresse" placeholder="Quartier, rue, n°...">${client.adresse}</textarea>
                    </div>
                </div>

                <div style="display:flex;gap:12px;justify-content:flex-end;margin-top:24px;padding-top:20px;border-top:1px solid #e2e8f0;">
                    <a href="${pageContext.request.contextPath}/clients/" class="btn btn-outline">Annuler</a>
                    <button type="submit" class="btn btn-accent">
                        ${empty client ? '✅ Enregistrer le client' : '💾 Sauvegarder les modifications'}
                    </button>
                </div>
            </form>

        </div>
    </div>
</div>

<jsp:include page="../layout-footer.jsp"/>
