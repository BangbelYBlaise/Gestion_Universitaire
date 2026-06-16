<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Filieres" />
<jsp:include page="../header.jsp"/>

<c:if test="${param.msg == 'ok'}">
    <div class="alert alert-success">&#10003; Filiere enregistree avec succes.</div>
</c:if>
<c:if test="${param.msg == 'supprime'}">
    <div class="alert alert-danger">&#10005; Filiere supprimee.</div>
</c:if>

<div class="card">
    <div class="card-header">
        <h2>Liste des filieres</h2>
        <a href="${pageContext.request.contextPath}/dashboard/filieres?action=nouveau"
           class="btn btn-primary btn-sm">&#43; Nouvelle filiere</a>
    </div>
    <table>
        <thead>
        <tr>
            <th>#</th><th>Code</th><th>Nom de la filiere</th><th>Description</th><th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:choose>
            <c:when test="${empty filieres}">
                <tr><td colspan="5" style="text-align:center;padding:40px;color:#94a3b8">
                    Aucune filiere trouvee.
                </td></tr>
            </c:when>
            <c:otherwise>
                <c:forEach var="f" items="${filieres}" varStatus="s">
                    <tr>
                        <td style="color:#94a3b8">${s.count}</td>
                        <td><span class="badge badge-info">${f.code}</span></td>
                        <td><strong>${f.nom}</strong></td>
                        <td style="color:#64748b;font-size:.85rem">${f.description}</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/dashboard/filieres?action=modifier&id=${f.id}"
                               class="btn btn-warning btn-sm">Modifier</a>
                            <a href="${pageContext.request.contextPath}/dashboard/filieres?action=supprimer&id=${f.id}"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Supprimer cette filiere ?')">Suppr.</a>
                        </td>
                    </tr>
                </c:forEach>
            </c:otherwise>
        </c:choose>
        </tbody>
    </table>
</div>

<jsp:include page="../footer.jsp"/>
