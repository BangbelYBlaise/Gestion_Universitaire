<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Filieres" />
<c:set var="isEdit" value="${not empty filiere}" />
<jsp:include page="../header.jsp"/>

<div style="margin-bottom:16px">
    <a href="${pageContext.request.contextPath}/dashboard/filieres" class="btn btn-outline btn-sm">&#8592; Retour</a>
</div>

<div class="form-card" style="max-width:520px">
    <h2 style="margin-bottom:6px;font-size:1.15rem;font-weight:700">
        <c:choose>
            <c:when test="${isEdit}">Modifier la filiere</c:when>
            <c:otherwise>Nouvelle filiere</c:otherwise>
        </c:choose>
    </h2>
    <p style="color:#64748b;font-size:.85rem;margin-bottom:22px">Les champs * sont obligatoires.</p>

    <c:if test="${not empty erreur}">
        <div class="alert alert-danger">${erreur}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/dashboard/filieres" method="post">
        <input type="hidden" name="action" value="${isEdit ? 'modifier' : 'ajouter'}">
        <c:if test="${isEdit}">
            <input type="hidden" name="id" value="${filiere.id}">
        </c:if>

        <div class="form-group" style="margin-bottom:14px">
            <label>Nom de la filiere *</label>
            <input type="text" name="nom" value="${filiere.nom}" required
                   placeholder="Ex: Informatique de Gestion">
        </div>
        <div class="form-group" style="margin-bottom:14px">
            <label>Code *</label>
            <input type="text" name="code" value="${filiere.code}" required
                   placeholder="Ex: IG" maxlength="20">
        </div>
        <div class="form-group" style="margin-bottom:24px">
            <label>Description</label>
            <textarea name="description" rows="3"
                      placeholder="Description de la filiere...">${filiere.description}</textarea>
        </div>

        <div class="form-actions">
            <button type="submit" class="btn btn-primary">
                <c:choose>
                    <c:when test="${isEdit}">&#10003; Enregistrer</c:when>
                    <c:otherwise>&#43; Creer</c:otherwise>
                </c:choose>
            </button>
            <a href="${pageContext.request.contextPath}/dashboard/filieres" class="btn btn-outline">Annuler</a>
        </div>
    </form>
</div>

<jsp:include page="../footer.jsp"/>
