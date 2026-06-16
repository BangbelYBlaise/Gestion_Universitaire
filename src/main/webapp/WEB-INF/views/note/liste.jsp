<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Notes" />
<jsp:include page="../header.jsp"/>

<c:if test="${param.msg == 'ok'}">
    <div class="alert alert-success">&#10003; Note enregistree avec succes.</div>
</c:if>
<c:if test="${param.msg == 'err'}">
    <div class="alert alert-danger">&#10005; Erreur lors de l enregistrement.</div>
</c:if>
<c:if test="${param.msg == 'supprime'}">
    <div class="alert alert-danger">&#10005; Note supprimee.</div>
</c:if>

<div class="card">
    <div class="card-header">
        <h2>Notes &mdash; Annee : <strong>${annee}</strong></h2>
        <div style="display:flex;gap:10px;align-items:center">
            <form method="get" action="${pageContext.request.contextPath}/dashboard/notes"
                  style="display:flex;gap:8px;align-items:center">
                <label style="font-size:.82rem;color:#64748b;margin:0">Annee :</label>
                <select name="annee" onchange="this.form.submit()"
                        style="padding:6px 10px;border:1.5px solid #e2e8f0;border-radius:8px;font-size:.85rem">
                    <option value="2024-2025" ${annee=='2024-2025'?'selected':''}>2024-2025</option>
                    <option value="2025-2026" ${annee=='2025-2026'?'selected':''}>2025-2026</option>
                    <option value="2023-2024" ${annee=='2023-2024'?'selected':''}>2023-2024</option>
                </select>
            </form>
            <a href="${pageContext.request.contextPath}/dashboard/notes?action=saisir&annee=${annee}"
               class="btn btn-primary btn-sm">&#43; Saisir note</a>
        </div>
    </div>
    <table>
        <thead>
        <tr>
            <th>#</th>
            <th>Matricule</th>
            <th>Etudiant</th>
            <th>Unite d enseignement</th>
            <th style="text-align:center">CC 40%</th>
            <th style="text-align:center">Exam 60%</th>
            <th style="text-align:center">Finale</th>
            <th style="text-align:center">Mention</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:choose>
            <c:when test="${empty notes}">
                <tr><td colspan="9" style="text-align:center;padding:40px;color:#94a3b8">
                    Aucune note enregistree pour l annee ${annee}.
                </td></tr>
            </c:when>
            <c:otherwise>
                <c:forEach var="n" items="${notes}" varStatus="s">
                    <tr>
                        <td style="color:#94a3b8">${s.count}</td>
                        <td><span class="badge badge-info">${n.matriculeEtudiant}</span></td>
                        <td><strong>${n.nomEtudiant}</strong></td>
                        <td>
                            <span class="badge badge-purple">${n.codeUE}</span>
                            <small style="display:block;color:#94a3b8;font-size:.75rem;margin-top:2px">
                                ${n.nomUE}
                            </small>
                        </td>
                        <td style="text-align:center;font-weight:600">
                            <fmt:formatNumber value="${n.noteCC}" maxFractionDigits="2"/>
                        </td>
                        <td style="text-align:center;font-weight:600">
                            <fmt:formatNumber value="${n.noteExam}" maxFractionDigits="2"/>
                        </td>
                        <td style="text-align:center">
                            <span style="font-size:1rem;font-weight:800;
                                color:${n.noteFinale >= 10 ? '#065f46' : '#9f1239'}">
                                <fmt:formatNumber value="${n.noteFinale}" maxFractionDigits="2"/>
                            </span>
                        </td>
                        <td style="text-align:center">
                            <c:choose>
                                <c:when test="${n.noteFinale >= 16}">
                                    <span class="badge badge-success">Tres Bien</span>
                                </c:when>
                                <c:when test="${n.noteFinale >= 14}">
                                    <span class="badge badge-success">Bien</span>
                                </c:when>
                                <c:when test="${n.noteFinale >= 12}">
                                    <span class="badge badge-info">Assez Bien</span>
                                </c:when>
                                <c:when test="${n.noteFinale >= 10}">
                                    <span class="badge badge-warning">Passable</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge badge-danger">Insuffisant</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/dashboard/notes?action=supprimer&id=${n.id}&annee=${annee}"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Supprimer cette note ?')">Suppr.</a>
                        </td>
                    </tr>
                </c:forEach>
            </c:otherwise>
        </c:choose>
        </tbody>
    </table>
</div>

<jsp:include page="../footer.jsp"/>
