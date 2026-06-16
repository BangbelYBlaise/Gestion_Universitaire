<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Unites d enseignement" />
<c:set var="isEdit" value="${not empty ue}" />
<jsp:include page="../header.jsp"/>

<div style="margin-bottom:16px">
    <a href="${pageContext.request.contextPath}/dashboard/ue" class="btn btn-outline btn-sm">&#8592; Retour</a>
</div>

<div class="form-card">
    <h2 style="margin-bottom:6px;font-size:1.15rem;font-weight:700">
        <c:choose>
            <c:when test="${isEdit}">Modifier l UE</c:when>
            <c:otherwise>Nouvelle unite d enseignement</c:otherwise>
        </c:choose>
    </h2>
    <p style="color:#64748b;font-size:.85rem;margin-bottom:22px">Les champs * sont obligatoires.</p>

    <c:if test="${not empty erreur}">
        <div class="alert alert-danger">${erreur}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/dashboard/ue" method="post">
        <input type="hidden" name="action" value="${isEdit ? 'modifier' : 'ajouter'}">
        <c:if test="${isEdit}">
            <input type="hidden" name="id" value="${ue.id}">
        </c:if>

        <div class="form-grid">
            <div class="form-group">
                <label>Code UE *</label>
                <input type="text" name="code" value="${ue.code}" required
                       placeholder="Ex: DAWM-L2-WEB">
            </div>
            <div class="form-group">
                <label>Nom de l UE *</label>
                <input type="text" name="nom" value="${ue.nom}" required
                       placeholder="Ex: Java Avancee">
            </div>
            <div class="form-group">
                <label>Filiere *</label>
                <select name="idFiliere" required>
                    <option value="">-- Choisir --</option>
                    <c:forEach var="f" items="${filieres}">
                        <option value="${f.id}" ${ue.idFiliere == f.id ? 'selected' : ''}>
                            ${f.nom} (${f.code})
                        </option>
                    </c:forEach>
                </select>
            </div>
            <div class="form-group">
                <label>Niveau *</label>
                <select name="idNiveau" required>
                    <option value="">-- Choisir --</option>
                    <c:forEach var="n" items="${niveaux}">
                        <option value="${n.id}" ${ue.idNiveau == n.id ? 'selected' : ''}>
                            ${n.libelle}
                        </option>
                    </c:forEach>
                </select>
            </div>
            <div class="form-group">
                <label>Semestre</label>
                <select name="semestre">
                    <option value="1" ${ue.semestre == 1 ? 'selected' : ''}>Semestre 1</option>
                    <option value="2" ${ue.semestre == 2 ? 'selected' : ''}>Semestre 2</option>
                </select>
            </div>
            <div class="form-group">
                <label>Credits</label>
                <input type="number" name="credits"
                       value="${ue.credits != 0 ? ue.credits : 3}" min="1" max="10">
            </div>
            <div class="form-group">
                <label>Coefficient</label>
                <input type="number" name="coefficient"
                       value="${ue.coefficient != 0 ? ue.coefficient : 1.0}" step="0.5" min="0.5" max="5">
            </div>
            <div class="form-group">
                <label>Enseignant responsable</label>
                <select name="idEnseignant">
                    <option value="">-- Non assigne --</option>
                    <c:forEach var="e" items="${enseignants}">
                        <option value="${e.id}" ${ue.idEnseignant == e.id ? 'selected' : ''}>
                            ${e.nomComplet}
                        </option>
                    </c:forEach>
                </select>
            </div>
        </div>

        <div class="form-actions">
            <button type="submit" class="btn btn-primary">
                <c:choose>
                    <c:when test="${isEdit}">&#10003; Enregistrer</c:when>
                    <c:otherwise>&#43; Creer</c:otherwise>
                </c:choose>
            </button>
            <a href="${pageContext.request.contextPath}/dashboard/ue" class="btn btn-outline">Annuler</a>
        </div>
    </form>
</div>

<jsp:include page="../footer.jsp"/>
