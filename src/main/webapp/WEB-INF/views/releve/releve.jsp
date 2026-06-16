<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Releve de notes" />
<jsp:include page="../header.jsp"/>

<!-- Formulaire de selection -->
<div class="card no-print" style="margin-bottom:24px">
    <div class="card-header">
        <h2>Generer un releve de notes</h2>
    </div>
    <div style="padding:20px">
        <form method="get" action="${pageContext.request.contextPath}/dashboard/releve"
              style="display:flex;gap:14px;flex-wrap:wrap;align-items:flex-end">
            <div class="form-group" style="flex:1;min-width:260px">
                <label>Etudiant *</label>
                <select name="idEtudiant" required>
                    <option value="">-- Selectionner un etudiant --</option>
                    <c:forEach var="e" items="${etudiants}">
                        <option value="${e.id}" ${param.idEtudiant == e.id ? 'selected' : ''}>
                            [${e.matricule}] ${e.nomComplet} &mdash; ${e.nomFiliere} ${e.libelleNiveau}
                        </option>
                    </c:forEach>
                </select>
            </div>
            <div class="form-group">
                <label>Annee academique</label>
                <select name="annee">
                    <option value="2025-2026" ${annee=='2025-2026'?'selected':''}>2025-2026</option>
                    <option value="2024-2025" ${annee=='2024-2025'?'selected':''}>2024-2025</option>
                    <option value="2023-2024" ${annee=='2023-2024'?'selected':''}>2023-2024</option>
                </select>
            </div>
            <button type="submit" class="btn btn-primary">&#128269; Afficher le releve</button>
        </form>
    </div>
</div>

<!-- Document releve -->
<c:if test="${not empty etudiant}">
<div id="releve-doc" style="background:#fff;border-radius:12px;padding:40px;
     box-shadow:0 1px 4px rgba(0,0,0,.08)">

    <!-- En-tete -->
    <div style="display:flex;justify-content:space-between;align-items:flex-start;
         margin-bottom:28px;padding-bottom:20px;border-bottom:3px solid #1a56db">
        <div>
            <div style="font-size:1.4rem;font-weight:900;color:#1a56db">UNIVERSITE &mdash; ENASTIC</div>
            <div style="font-size:.9rem;color:#64748b;margin-top:2px">
                Departement Informatique &bull; L2 DAWM
            </div>
            <div style="font-size:1.05rem;font-weight:700;margin-top:10px;color:#0f172a">
                RELEVE OFFICIEL DE NOTES
            </div>
            <div style="font-size:.88rem;color:#64748b">
                Annee academique : <strong>${annee}</strong>
            </div>
        </div>
        <div style="text-align:right;font-size:.8rem;color:#94a3b8">
            Genere le : <%= new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm").format(new java.util.Date()) %>
        </div>
    </div>

    <!-- Infos etudiant -->
    <div style="background:#f8fafc;border-radius:10px;padding:18px 22px;
         margin-bottom:24px;display:grid;grid-template-columns:1fr 1fr;gap:10px;font-size:.9rem">
        <div><span style="color:#64748b">Nom et Prenom :</span>
             <strong style="margin-left:6px">${etudiant.nomComplet}</strong></div>
        <div><span style="color:#64748b">Matricule :</span>
             <strong style="margin-left:6px">${etudiant.matricule}</strong></div>
        <div><span style="color:#64748b">Filiere :</span>
             <strong style="margin-left:6px">${etudiant.nomFiliere}</strong></div>
        <div><span style="color:#64748b">Niveau :</span>
             <strong style="margin-left:6px">${etudiant.libelleNiveau}</strong></div>
        <div><span style="color:#64748b">Email :</span>
             <span style="margin-left:6px">${etudiant.email}</span></div>
        <div><span style="color:#64748b">Telephone :</span>
             <span style="margin-left:6px">${etudiant.telephone}</span></div>
    </div>

    <!-- Tableau des notes -->
    <table style="width:100%;border-collapse:collapse;font-size:.88rem;margin-bottom:24px">
        <thead>
        <tr style="background:#1a56db;color:#fff">
            <th style="padding:12px 14px;text-align:left;border-radius:6px 0 0 0">Code UE</th>
            <th style="padding:12px 14px;text-align:left">Unite d enseignement</th>
            <th style="padding:12px 14px;text-align:center">Coeff.</th>
            <th style="padding:12px 14px;text-align:center">CC (40%)</th>
            <th style="padding:12px 14px;text-align:center">Exam (60%)</th>
            <th style="padding:12px 14px;text-align:center">Finale</th>
            <th style="padding:12px 14px;text-align:center">Mention</th>
            <th style="padding:12px 14px;text-align:center;border-radius:0 6px 0 0">Resultat</th>
        </tr>
        </thead>
        <tbody>
        <c:choose>
            <c:when test="${empty notes}">
                <tr>
                    <td colspan="8" style="text-align:center;padding:30px;color:#94a3b8">
                        Aucune note enregistree pour cette annee.
                    </td>
                </tr>
            </c:when>
            <c:otherwise>
                <c:forEach var="n" items="${notes}" varStatus="s">
                    <tr style="background:${s.index % 2 == 0 ? '#fff' : '#f8fafc'};
                               border-bottom:1px solid #e2e8f0">
                        <td style="padding:11px 14px;font-weight:700;color:#1a56db">${n.codeUE}</td>
                        <td style="padding:11px 14px">${n.nomUE}</td>
                        <td style="padding:11px 14px;text-align:center">${n.coefficient}</td>
                        <td style="padding:11px 14px;text-align:center">
                            <fmt:formatNumber value="${n.noteCC}" maxFractionDigits="2"/>
                        </td>
                        <td style="padding:11px 14px;text-align:center">
                            <fmt:formatNumber value="${n.noteExam}" maxFractionDigits="2"/>
                        </td>
                        <td style="padding:11px 14px;text-align:center;font-weight:800;font-size:1rem;
                                   color:${n.noteFinale >= 10 ? '#065f46' : '#be123c'}">
                            <fmt:formatNumber value="${n.noteFinale}" maxFractionDigits="2"/>
                        </td>
                        <td style="padding:11px 14px;text-align:center">
                            <c:choose>
                                <c:when test="${n.noteFinale >= 16}">Tres Bien</c:when>
                                <c:when test="${n.noteFinale >= 14}">Bien</c:when>
                                <c:when test="${n.noteFinale >= 12}">Assez Bien</c:when>
                                <c:when test="${n.noteFinale >= 10}">Passable</c:when>
                                <c:otherwise>Insuffisant</c:otherwise>
                            </c:choose>
                        </td>
                        <td style="padding:11px 14px;text-align:center">
                            <c:choose>
                                <c:when test="${n.noteFinale >= 10}">
                                    <span style="background:#d1fae5;color:#065f46;
                                          padding:3px 10px;border-radius:12px;font-size:.75rem;font-weight:700">
                                        Valide
                                    </span>
                                </c:when>
                                <c:otherwise>
                                    <span style="background:#fee2e2;color:#9f1239;
                                          padding:3px 10px;border-radius:12px;font-size:.75rem;font-weight:700">
                                        Echec
                                    </span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>
            </c:otherwise>
        </c:choose>
        </tbody>
    </table>

    <!-- Moyenne generale -->
    <div style="display:flex;justify-content:flex-end;margin-bottom:28px">
        <div style="background:linear-gradient(135deg,#1a56db,#6c3fc5);color:#fff;
             border-radius:14px;padding:22px 36px;text-align:center;min-width:220px">
            <div style="font-size:.82rem;opacity:.85;margin-bottom:6px;letter-spacing:.04em">
                MOYENNE GENERALE PONDEREE
            </div>
            <div style="font-size:3rem;font-weight:900;line-height:1">${moyenne}</div>
            <div style="font-size:.9rem;margin-top:4px;opacity:.8">/ 20</div>
            <div style="margin-top:12px;background:rgba(255,255,255,.2);
                 border-radius:8px;padding:6px 14px;font-weight:700;font-size:.95rem">
                ${mention}
            </div>
        </div>
    </div>

    <!-- Signatures -->
    <div style="display:grid;grid-template-columns:1fr 1fr;gap:30px;
         margin-top:20px;padding-top:20px;border-top:1px solid #e2e8f0">
        <div style="text-align:center;font-size:.85rem;color:#64748b">
            <div style="margin-bottom:50px">Signature du responsable pedagogique</div>
            <div style="border-top:1px solid #94a3b8;padding-top:6px">Nom et Signature</div>
        </div>
        <div style="text-align:center;font-size:.85rem;color:#64748b">
            <div style="margin-bottom:50px">Sceau de l etablissement</div>
            <div style="border-top:1px solid #94a3b8;padding-top:6px">Cachet officiel</div>
        </div>
    </div>
</div>

<!-- Boutons impression -->
<div class="no-print" style="margin-top:18px;display:flex;gap:12px">
    <button onclick="window.print()" class="btn btn-primary">
        &#128438; Imprimer le releve
    </button>
    <a href="${pageContext.request.contextPath}/dashboard/releve" class="btn btn-outline">
        &#8592; Nouveau releve
    </a>
</div>
</c:if>

<jsp:include page="../footer.jsp"/>
