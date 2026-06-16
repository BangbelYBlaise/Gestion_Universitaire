<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Enseignants" />
<jsp:include page="../header.jsp"/>

<c:if test="${param.msg == 'ok'}">
    <div class="alert alert-success">&#10003; Operation effectuee avec succes.</div>
</c:if>
<c:if test="${param.msg == 'supprime'}">
    <div class="alert alert-danger">&#10005; Enseignant supprime.</div>
</c:if>

<div class="card">
    <div class="card-header">
        <h2>Liste des enseignants</h2>
        <div style="display:flex;gap:10px;align-items:center">
            <form method="get" action="${pageContext.request.contextPath}/dashboard/enseignants" class="search-bar">
                <input type="text" name="q" value="${keyword}" placeholder="Rechercher...">
                <button type="submit" class="btn btn-outline btn-sm">Rechercher</button>
                <c:if test="${not empty keyword}">
                    <a href="${pageContext.request.contextPath}/dashboard/enseignants" class="btn btn-outline btn-sm">&#10005;</a>
                </c:if>
            </form>
            <a href="${pageContext.request.contextPath}/dashboard/enseignants?action=nouveau" class="btn btn-success btn-sm">
                &#43; Nouveau
            </a>
        </div>
    </div>
    <table>
        <thead>
        <tr>
            <th>#</th><th>Matricule</th><th>Nom complet</th><th>Email</th>
            <th>Specialite</th><th>Grade</th><th>Telephone</th><th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:choose>
            <c:when test="${empty enseignants}">
                <tr><td colspan="8" style="text-align:center;padding:40px;color:#94a3b8">Aucun enseignant trouve.</td></tr>
            </c:when>
            <c:otherwise>
                <c:forEach var="e" items="${enseignants}" varStatus="s">
                    <tr>
                        <td style="color:#94a3b8">${s.count}</td>
                        <td><span class="badge badge-info">${e.matricule}</span></td>
                        <td><strong>${e.nomComplet}</strong></td>
                        <td style="color:#64748b;font-size:.82rem">${e.email}</td>
                        <td style="font-size:.85rem">${e.specialite}</td>
                        <td><span class="badge badge-success">${e.grade}</span></td>
                        <td>${e.telephone}</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/dashboard/enseignants?action=modifier&id=${e.id}"
                               class="btn btn-warning btn-sm">Modifier</a>
                            <a href="${pageContext.request.contextPath}/dashboard/enseignants?action=supprimer&id=${e.id}"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Confirmer la suppression ?')">Suppr.</a>
                        </td>
                    </tr>
                </c:forEach>
            </c:otherwise>
        </c:choose>
        </tbody>
    </table>
</div>

<jsp:include page="../footer.jsp"/>
