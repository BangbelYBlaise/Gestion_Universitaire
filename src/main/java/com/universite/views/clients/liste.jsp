<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Clients" scope="request"/>
<c:set var="currentPage" value="clients" scope="request"/>
<jsp:include page="../layout-header.jsp"/>

<c:if test="${param.msg == 'ok'}">
    <div class="alert alert-success" data-auto-close>✅ Client enregistré avec succès.</div>
</c:if>
<c:if test="${param.msg == 'supprime'}">
    <div class="alert alert-info" data-auto-close>🗑️ Client supprimé.</div>
</c:if>

<!-- Barre de recherche -->
<div class="search-bar">
    <form method="get" action="" style="display:flex;gap:10px;flex:1;">
        <div class="search-input-wrap" style="flex:1;">
            <span class="search-icon">🔍</span>
            <input type="text" name="q" value="${terme}" placeholder="Rechercher par nom, téléphone, email...">
        </div>
        <button type="submit" class="btn btn-primary">Rechercher</button>
        <c:if test="${not empty terme}">
            <a href="${pageContext.request.contextPath}/clients/" class="btn btn-outline">Effacer</a>
        </c:if>
    </form>
    <a href="${pageContext.request.contextPath}/clients/nouveau" class="btn btn-accent">+ Nouveau client</a>
</div>

<div class="card">
    <div class="card-header">
        <h3>👥 Liste des clients (${clients.size()})</h3>
    </div>
    <div class="table-responsive">
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Nom complet</th>
                    <th>Téléphone</th>
                    <th>Email</th>
                    <th>Ville</th>
                    <th>Achats</th>
                    <th>Total dépensé</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
            <c:forEach var="c" items="${clients}">
                <tr>
                    <td>${c.id}</td>
                    <td>
                        <strong>${c.nomComplet}</strong>
                    </td>
                    <td>${c.telephone}</td>
                    <td style="font-size:13px;">${c.email}</td>
                    <td>${c.ville}</td>
                    <td style="text-align:center;font-weight:700;">${c.nombreAchats}</td>
                    <td><strong><fmt:formatNumber value="${c.totalDepense}" type="number" maxFractionDigits="0"/> FCFA</strong></td>
                    <td>
                        <div style="display:flex;gap:6px;">
                            <a href="${pageContext.request.contextPath}/clients/historique/${c.id}"
                               class="btn btn-outline btn-sm" title="Historique">📋</a>
                            <a href="${pageContext.request.contextPath}/clients/modifier/${c.id}"
                               class="btn btn-outline btn-sm" title="Modifier">✏️</a>
                            <a href="${pageContext.request.contextPath}/clients/supprimer/${c.id}"
                               class="btn btn-danger btn-sm" title="Supprimer"
                               onclick="return confirm('Supprimer ce client ?')">🗑️</a>
                        </div>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty clients}">
                <tr><td colspan="8" style="text-align:center;color:#94a3b8;padding:32px;">Aucun client trouvé.</td></tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="../layout-footer.jsp"/>
