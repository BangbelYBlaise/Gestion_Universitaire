<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Page introuvable" scope="request"/>
<jsp:include page="layout-header.jsp"/>

<div style="max-width:500px;margin:80px auto;text-align:center;">
    <div style="font-size:80px;font-weight:900;color:#e2e8f0;line-height:1;">404</div>
    <h2 style="color:#1a3c5e;margin:16px 0 8px;">Page introuvable</h2>
    <p style="color:#64748b;margin-bottom:24px;">La page que vous cherchez n'existe pas ou a été déplacée.</p>
    <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-primary">
        🏠 Tableau de bord
    </a>
</div>

<jsp:include page="layout-footer.jsp"/>
