<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Unites d enseignement" />
<jsp:include page="../header.jsp"/>

<c:if test="${param.msg == 'ok'}">
    <div class="alert alert-success">&#10003; UE enregistree avec succes.</div>
</c:if>
<c:if test="${param.msg == 'supprime'}">
    <div class="alert alert-danger">&#10005; UE supprimee.</div>
</c:if>

<div class="card">
    <div class="card-header">
        <h2>Unites d enseignement</h2>
        <a href="${pageContext.request.contextPath}/dashboard/ue?action=nouveau"
           class="btn btn-primary btn-sm">&#43; Nouvelle UE</a>
    </div>
    <table>
        <thead>
        <tr>
            <th>#</th><th>Code</th><th>Nom UE</th><th>Filiere</th>
            <th>Niveau</th><th>Sem.</th><th>Credits</th><th>Coeff.</th>
            <th>Enseignant</th><th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:choose>
            <c:when test="${empty ueList}">
                <tr><td colspan="10" style="text-align:center;padding:40px;color:#94a3b8">
                    Aucune UE trouvee.
                </td></tr>
            </c:when>
            <c:otherwise>
                <c:forEach var="ue" items="${ueList}" varStatus="s">
                    <tr>
                        <td style="color:#94a3b8">${s.count}</td>
                        <td><span class="badge badge-info">${ue.code}</span></td>
                        <td><strong>${ue.nom}</strong></td>
                        <td style="font-size:.85rem">${ue.nomFiliere}</td>
                        <td><span class="badge badge-purple">${ue.libelleNiveau}</span></td>
                        <td style="text-align:center">
                            <span class="badge badge-warning">S${ue.semestre}</span>
                        </td>
                        <td style="text-align:center;font-weight:600">${ue.credits}</td>
                        <td style="text-align:center;font-weight:600">${ue.coefficient}</td>
                        <td style="font-size:.82rem;color:#64748b">
                            ${not empty ue.nomEnseignant ? ue.nomEnseignant : '---'}
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/dashboard/ue?action=modifier&id=${ue.id}"
                               class="btn btn-warning btn-sm">Modifier</a>
                            <a href="${pageContext.request.contextPath}/dashboard/ue?action=supprimer&id=${ue.id}"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Supprimer cette UE ?')">Suppr.</a>
                        </td>
                    </tr>
                </c:forEach>
            </c:otherwise>
        </c:choose>
        </tbody>
    </table>
</div>

<jsp:include page="../footer.jsp"/>
