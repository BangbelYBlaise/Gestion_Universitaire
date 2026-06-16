<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Produits" scope="request"/>
<c:set var="currentPage" value="produits" scope="request"/>
<jsp:include page="../layout-header.jsp"/>

<c:if test="${param.msg == 'ok'}">
    <div class="alert alert-success" data-auto-close>✅ Produit enregistré avec succès.</div>
</c:if>
<c:if test="${param.msg == 'supprime'}">
    <div class="alert alert-info" data-auto-close>🗑️ Produit supprimé.</div>
</c:if>

<div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:18px;">
    <div></div>
    <a href="${pageContext.request.contextPath}/produits/nouveau" class="btn btn-accent">+ Nouveau produit</a>
</div>

<div class="card">
    <div class="card-header">
        <h3>📦 Catalogue produits (${produits.size()})</h3>
    </div>
    <div class="table-responsive">
        <table>
            <thead>
                <tr>
                    <th>Référence</th>
                    <th>Produit</th>
                    <th>Catégorie</th>
                    <th>Prix vente</th>
                    <th>Stock</th>
                    <th>Expiration</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
            <c:forEach var="p" items="${produits}">
                <tr>
                    <td><code style="background:#f1f5f9;padding:2px 6px;border-radius:4px;">${p.reference}</code></td>
                    <td>
                        <strong>${p.nom}</strong>
                        <c:if test="${p.stockBas}">
                            <span style="margin-left:6px;">🔴</span>
                        </c:if>
                    </td>
                    <td><span class="badge badge-secondary">${p.categorie}</span></td>
                    <td><strong><fmt:formatNumber value="${p.prix}" type="number" maxFractionDigits="0"/> FCFA</strong></td>
                    <td>
                        <c:set var="pct" value="${p.stockMinimum > 0 ? (p.stock * 100 / (p.stockMinimum * 3)) : 100}"/>
                        <c:if test="${pct > 100}"><c:set var="pct" value="100"/></c:if>
                        <div class="stock-bar-wrap">
                            <div class="stock-bar">
                                <div class="stock-bar-fill ${p.stockBas ? 'danger' : 'ok'}"
                                     style="width:${pct}%"></div>
                            </div>
                            <span style="font-weight:700;color:${p.stockBas ? '#dc2626' : '#1e293b'}">
                                ${p.stock}
                            </span>
                        </div>
                    </td>
                    <td>
                        <c:choose>
                            <c:when test="${empty p.dateExpiration}">
                                <span style="color:#94a3b8;font-size:13px;">—</span>
                            </c:when>
                            <c:when test="${p.expire}">
                                <span class="exp-expire">⛔ <fmt:formatDate value="${p.dateExpiration}" pattern="dd/MM/yy"/></span>
                            </c:when>
                            <c:when test="${p.expirationProche}">
                                <span class="exp-proche">⚠️ <fmt:formatDate value="${p.dateExpiration}" pattern="dd/MM/yy"/></span>
                            </c:when>
                            <c:otherwise>
                                <span class="exp-ok">✅ <fmt:formatDate value="${p.dateExpiration}" pattern="dd/MM/yy"/></span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <div style="display:flex;gap:6px;">
                            <a href="${pageContext.request.contextPath}/produits/modifier/${p.id}"
                               class="btn btn-outline btn-sm">✏️</a>
                            <a href="${pageContext.request.contextPath}/produits/supprimer/${p.id}"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Supprimer ce produit ?')">🗑️</a>
                        </div>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty produits}">
                <tr><td colspan="7" style="text-align:center;color:#94a3b8;padding:32px;">Aucun produit trouvé.</td></tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="../layout-footer.jsp"/>
