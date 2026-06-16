<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Etudiants" />
<c:set var="isEdit" value="${not empty etudiant}" />
<jsp:include page="../header.jsp"/>

<div style="margin-bottom:16px">
    <a href="${pageContext.request.contextPath}/dashboard/etudiants" class="btn btn-outline btn-sm">
        &#8592; Retour a la liste
    </a>
</div>

<div class="form-card">
    <h2 style="margin-bottom:6px;font-size:1.15rem;font-weight:700">
        <c:choose>
            <c:when test="${isEdit}">Modifier l etudiant</c:when>
            <c:otherwise>Nouvel etudiant</c:otherwise>
        </c:choose>
    </h2>
    <p style="color:#64748b;font-size:.85rem;margin-bottom:22px">
        Les champs marques * sont obligatoires.
    </p>

    <c:if test="${not empty erreur}">
        <div class="alert alert-danger">${erreur}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/dashboard/etudiants" method="post">
        <input type="hidden" name="action" value="${isEdit ? 'modifier' : 'ajouter'}">
        <c:if test="${isEdit}">
            <input type="hidden" name="id" value="${etudiant.id}">
            <input type="hidden" name="idUser" value="${etudiant.idUser}">
        </c:if>

        <div class="form-grid">
            <div class="form-group">
                <label>Nom *</label>
                <input type="text" name="nom" value="${etudiant.nom}" required placeholder="Nom de famille">
            </div>
            <div class="form-group">
                <label>Prenom *</label>
                <input type="text" name="prenom" value="${etudiant.prenom}" required placeholder="Prenom">
            </div>
            <div class="form-group">
                <label>Email *</label>
                <input type="email" name="email" value="${etudiant.email}" required placeholder="email@etudiant.td">
            </div>
            <div class="form-group">
                <label>Matricule *</label>
                <input type="text" name="matricule" value="${etudiant.matricule}" required placeholder="ETU-2025-001">
            </div>
            <div class="form-group">
                <label>Date de naissance</label>
                <input type="date" name="dateNaissance" value="${etudiant.dateNaissance}">
            </div>
            <div class="form-group">
                <label>Sexe</label>
                <select name="sexe">
                    <option value="M" ${etudiant.sexe == 'M' ? 'selected' : ''}>Masculin</option>
                    <option value="F" ${etudiant.sexe == 'F' ? 'selected' : ''}>Feminin</option>
                </select>
            </div>
            <div class="form-group">
                <label>Telephone</label>
                <input type="text" name="telephone" value="${etudiant.telephone}" placeholder="66XXXXXX">
            </div>
            <div class="form-group">
                <label>Annee d inscription</label>
                <input type="number" name="anneeInscription"
                       value="${etudiant.anneeInscription != 0 ? etudiant.anneeInscription : 2025}"
                       min="2000" max="2099">
            </div>
            <div class="form-group">
                <label>Filiere *</label>
                <select name="idFiliere" required>
                    <option value="">-- Choisir une filiere --</option>
                    <c:forEach var="f" items="${filieres}">
                        <option value="${f.id}" ${etudiant.idFiliere == f.id ? 'selected' : ''}>
                            ${f.nom} (${f.code})
                        </option>
                    </c:forEach>
                </select>
            </div>
            <div class="form-group">
                <label>Niveau *</label>
                <select name="idNiveau" required>
                    <option value="">-- Choisir un niveau --</option>
                    <c:forEach var="n" items="${niveaux}">
                        <option value="${n.id}" ${etudiant.idNiveau == n.id ? 'selected' : ''}>
                            ${n.libelle}
                        </option>
                    </c:forEach>
                </select>
            </div>
            <div class="form-group full">
                <label>Adresse</label>
                <textarea name="adresse" rows="2" placeholder="Quartier, ville...">${etudiant.adresse}</textarea>
            </div>
            <c:if test="${not isEdit}">
                <div class="form-group">
                    <label>Mot de passe initial</label>
                    <input type="password" name="motDePasse" placeholder="Laisser vide = etudiant123">
                </div>
            </c:if>
        </div>

        <div class="form-actions">
            <button type="submit" class="btn btn-primary">
                <c:choose>
                    <c:when test="${isEdit}">&#10003; Enregistrer les modifications</c:when>
                    <c:otherwise>&#43; Creer l etudiant</c:otherwise>
                </c:choose>
            </button>
            <a href="${pageContext.request.contextPath}/dashboard/etudiants" class="btn btn-outline">Annuler</a>
        </div>
    </form>
</div>

<jsp:include page="../footer.jsp"/>
