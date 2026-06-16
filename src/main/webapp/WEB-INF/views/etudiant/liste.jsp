<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:set var="pageTitle" value="Etudiants" />

<jsp:include page="../header.jsp"/>

<c:if test="${param.msg == 'ok'}">
    <div class="alert alert-success">
        ✓ Opération effectuée avec succès.
    </div>
</c:if>

<c:if test="${param.msg == 'supprime'}">
    <div class="alert alert-danger">
        ✕ Étudiant supprimé.
    </div>
</c:if>

<div class="card">

    <div class="card-header">
        <h2>
            Liste des étudiants
            (${empty etudiants ? 0 : fn:length(etudiants)})
        </h2>

        <div style="display:flex;gap:10px;align-items:center">

            <form method="get"
                  action="${pageContext.request.contextPath}/dashboard/etudiants"
                  class="search-bar">

                <input type="text"
                       name="q"
                       value="${keyword}"
                       placeholder="Rechercher nom, matricule...">

                <button type="submit" class="btn btn-outline btn-sm">
                    Rechercher
                </button>

                <c:if test="${not empty keyword}">
                    <a href="${pageContext.request.contextPath}/dashboard/etudiants"
                       class="btn btn-outline btn-sm">
                        ✕
                    </a>
                </c:if>

            </form>

            <a href="${pageContext.request.contextPath}/dashboard/etudiants?action=nouveau"
               class="btn btn-primary btn-sm">
                + Nouveau
            </a>

        </div>
    </div>

    <table>
        <thead>
        <tr>
            <th>#</th>
            <th>Matricule</th>
            <th>Nom complet</th>
            <th>Email</th>
            <th>Filière</th>
            <th>Niveau</th>
            <th>Sexe</th>
            <th>Téléphone</th>
            <th>Actions</th>
        </tr>
        </thead>

        <tbody>

        <c:choose>

            <c:when test="${empty etudiants}">
                <tr>
                    <td colspan="9"
                        style="text-align:center;padding:40px;color:#94a3b8">
                        Aucun étudiant trouvé.
                    </td>
                </tr>
            </c:when>

            <c:otherwise>

                <c:forEach var="e"
                           items="${etudiants}"
                           varStatus="s">

                    <tr>

                        <td style="color:#94a3b8;font-size:.8rem">
                            ${s.count}
                        </td>

                        <td>
                            <span class="badge badge-info">
                                ${e.matricule}
                            </span>
                        </td>

                        <td>
                            <strong>${e.nomComplet}</strong>
                        </td>

                        <td style="color:#64748b;font-size:.82rem">
                            ${e.email}
                        </td>

                        <td>${e.nomFiliere}</td>

                        <td>
                            <span class="badge badge-purple">
                                ${e.libelleNiveau}
                            </span>
                        </td>

                        <td>
                            <c:choose>

                                <c:when test="${e.sexe eq 'M'}">
                                    <span class="badge badge-info">M</span>
                                </c:when>

                                <c:otherwise>
                                    <span class="badge badge-warning">F</span>
                                </c:otherwise>

                            </c:choose>
                        </td>

                        <td style="color:#64748b">
                            ${e.telephone}
                        </td>

                        <td>

                            <a href="${pageContext.request.contextPath}/dashboard/etudiants?action=modifier&id=${e.id}"
                               class="btn btn-warning btn-sm">
                                Modifier
                            </a>

                            <a href="${pageContext.request.contextPath}/dashboard/releve?idEtudiant=${e.id}"
                               class="btn btn-outline btn-sm">
                                Relevé
                            </a>

                            <a href="${pageContext.request.contextPath}/dashboard/etudiants?action=supprimer&id=${e.id}"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Confirmer la suppression ?');">
                                Supprimer
                            </a>

                        </td>

                    </tr>

                </c:forEach>

            </c:otherwise>

        </c:choose>

        </tbody>

    </table>

</div>

<jsp:include page="../footer.jsp"/>