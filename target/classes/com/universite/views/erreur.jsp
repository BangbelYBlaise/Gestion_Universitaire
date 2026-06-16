<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Erreur" scope="request"/>
<jsp:include page="layout-header.jsp"/>

<div style="max-width:600px;margin:60px auto;text-align:center;">
    <div style="font-size:64px;margin-bottom:20px;">⚠️</div>
    <h2 style="color:#dc2626;margin-bottom:12px;">Une erreur est survenue</h2>
    <div class="alert alert-danger" style="text-align:left;">
        <c:choose>
            <c:when test="${not empty erreur}">${erreur}</c:when>
            <c:when test="${not empty exception}">${exception.message}</c:when>
            <c:otherwise>Erreur inattendue. Veuillez réessayer.</c:otherwise>
        </c:choose>
    </div>
    <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-primary" style="margin-top:16px;">
        🏠 Retour au tableau de bord
    </a>
</div>

<jsp:include page="layout-footer.jsp"/>
