<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Enseignants" />
<c:set var="isEdit" value="${not empty enseignant}" />
<jsp:include page="../header.jsp"/>

<div style="margin-bottom:16px">
    <a href="${pageContext.request.contextPath}/dashboard/enseignants" class="btn btn-outline btn-sm">&#8592; Retour</a>
</div>

<div class="form-card">
    <h2 style="margin-bottom:6px;font-size:1.15rem;font-weight:700">
        <c:choose>
            <c:when test="${isEdit}">Modifier l enseignant</c:when>
            <c:otherwise>Nouvel enseignant</c:otherwise>
        </c:choose>
    </h2>
    <p style="color:#64748b;font-size:.85rem;margin-bottom:22px">Les champs * sont obligatoires.</p>

    <c:if test="${not empty erreur}">
        <div class="alert alert-danger">${erreur}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/dashboard/enseignants" method="post">
        <input type="hidden" name="action" value="${isEdit ? 'modifier' : 'ajouter'}">
        <c:if test="${isEdit}">
            <input type="hidden" name="id" value="${enseignant.id}">
            <input type="hidden" name="idUser" value="${enseignant.idUser}">
        </c:if>

        <div class="form-grid">
            <div class="form-group">
                <label>Nom *</label>
                <input type="text" name="nom" value="${enseignant.nom}" required placeholder="Nom">
            </div>
            <div class="form-group">
                <label>Prenom *</label>
                <input type="text" name="prenom" value="${enseignant.prenom}" required placeholder="Prenom">
            </div>
            <div class="form-group">
                <label>Email *</label>
                <input type="email" name="email" value="${enseignant.email}" required>
            </div>
            <div class="form-group">
                <label>Matricule *</label>
                <input type="text" name="matricule" value="${enseignant.matricule}" required placeholder="ENS-001">
            </div>
            <div class="form-group">
                <label>Specialite</label>
                <input type="text" name="specialite" value="${enseignant.specialite}" placeholder="Ex: Java, Reseaux...">
            </div>
            <div class="form-group">
                <label>Grade</label>
                <select name="grade">
                    <option value="">-- Choisir --</option>
                    <option value="Professeur" ${enseignant.grade == 'Professeur' ? 'selected' : ''}>Professeur</option>
                    <option value="Maitre de Conferences" ${enseignant.grade == 'Maitre de Conferences' ? 'selected' : ''}>Maitre de Conferences</option>
                    <option value="Charge de Cours" ${enseignant.grade == 'Charge de Cours' ? 'selected' : ''}>Charge de Cours</option>
                    <option value="Assistant" ${enseignant.grade == 'Assistant' ? 'selected' : ''}>Assistant</option>
                    <option value="Vacataire" ${enseignant.grade == 'Vacataire' ? 'selected' : ''}>Vacataire</option>
                </select>
            </div>
            <div class="form-group">
                <label>Telephone</label>
                <input type="text" name="telephone" value="${enseignant.telephone}" placeholder="66XXXXXX">
            </div>
            <c:if test="${not isEdit}">
                <div class="form-group">
                    <label>Mot de passe initial</label>
                    <input type="password" name="motDePasse" placeholder="Laisser vide = enseignant123">
                </div>
            </c:if>
        </div>

        <div class="form-actions">
            <button type="submit" class="btn btn-success">
                <c:choose>
                    <c:when test="${isEdit}">&#10003; Enregistrer</c:when>
                    <c:otherwise>&#43; Creer</c:otherwise>
                </c:choose>
            </button>
            <a href="${pageContext.request.contextPath}/dashboard/enseignants" class="btn btn-outline">Annuler</a>
        </div>
    </form>
</div>

<jsp:include page="../footer.jsp"/>
