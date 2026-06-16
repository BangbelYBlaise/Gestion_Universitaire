<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Notes" />
<jsp:include page="../header.jsp"/>

<div style="margin-bottom:16px">
    <a href="${pageContext.request.contextPath}/dashboard/notes?annee=${annee}"
       class="btn btn-outline btn-sm">&#8592; Retour</a>
</div>

<div class="form-card" style="max-width:580px">
    <h2 style="margin-bottom:6px;font-size:1.15rem;font-weight:700">Saisir une note</h2>
    <p style="color:#64748b;font-size:.85rem;margin-bottom:22px">
        Formule de calcul : <strong>Finale = CC &times; 40% + Examen &times; 60%</strong>
    </p>

    <form action="${pageContext.request.contextPath}/dashboard/notes" method="post">
        <input type="hidden" name="annee" value="${annee}">

        <div style="display:flex;flex-direction:column;gap:14px">
            <div class="form-group">
                <label>Etudiant *</label>
                <select name="idEtudiant" required>
                    <option value="">-- Selectionner un etudiant --</option>
                    <c:forEach var="e" items="${etudiants}">
                        <option value="${e.id}">
                            [${e.matricule}] ${e.nomComplet} &mdash; ${e.nomFiliere} ${e.libelleNiveau}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <div class="form-group">
                <label>Unite d enseignement *</label>
                <select name="idUE" required>
                    <option value="">-- Selectionner une UE --</option>
                    <c:forEach var="ue" items="${ueList}">
                        <option value="${ue.id}">
                            [${ue.code}] ${ue.nom} &mdash; S${ue.semestre} &mdash; Coeff: ${ue.coefficient}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <div style="display:grid;grid-template-columns:1fr 1fr;gap:14px">
                <div class="form-group">
                    <label>Note CC (0 - 20) *</label>
                    <input type="number" name="noteCC" id="noteCC"
                           min="0" max="20" step="0.25" required placeholder="Ex: 14.50">
                </div>
                <div class="form-group">
                    <label>Note Examen (0 - 20) *</label>
                    <input type="number" name="noteExam" id="noteExam"
                           min="0" max="20" step="0.25" required placeholder="Ex: 16.00">
                </div>
            </div>

            <div class="form-group">
                <label>Annee academique</label>
                <select name="annee">
                    <option value="2025-2026" ${annee=='2025-2026'?'selected':''}>2025-2026</option>
                    <option value="2024-2025" ${annee=='2024-2025'?'selected':''}>2024-2025</option>
                    <option value="2023-2024" ${annee=='2023-2024'?'selected':''}>2023-2024</option>
                </select>
            </div>

            <!-- Previsualisation -->
            <div id="preview-box" style="background:#f0f9ff;border:1.5px solid #bfdbfe;
                 border-radius:10px;padding:14px 18px;display:none">
                <div style="font-size:.8rem;color:#1d4ed8;margin-bottom:4px;font-weight:600">
                    PREVISUALISATION NOTE FINALE
                </div>
                <div style="display:flex;align-items:center;gap:16px">
                    <div style="font-size:2rem;font-weight:900;color:#1d4ed8" id="prev-val">---</div>
                    <div>
                        <div style="font-size:.8rem;color:#64748b">/ 20</div>
                        <div id="prev-mention" style="font-size:.85rem;font-weight:700;margin-top:2px"></div>
                    </div>
                </div>
            </div>
        </div>

        <div style="background:#fffbeb;border:1px solid #fde68a;border-radius:8px;
             padding:10px 14px;margin:16px 0;font-size:.82rem;color:#92400e">
            Si une note existe deja pour cet etudiant/UE/annee, elle sera mise a jour automatiquement.
        </div>

        <div class="form-actions">
            <button type="submit" class="btn btn-primary">&#10003; Enregistrer la note</button>
            <a href="${pageContext.request.contextPath}/dashboard/notes?annee=${annee}"
               class="btn btn-outline">Annuler</a>
        </div>
    </form>
</div>

<script>
var cc   = document.getElementById('noteCC');
var exam = document.getElementById('noteExam');
var box  = document.getElementById('preview-box');
var val  = document.getElementById('prev-val');
var men  = document.getElementById('prev-mention');

function getMention(v) {
    if (v >= 16) return {t:'Tres Bien', c:'#065f46'};
    if (v >= 14) return {t:'Bien',      c:'#065f46'};
    if (v >= 12) return {t:'Assez Bien',c:'#1d4ed8'};
    if (v >= 10) return {t:'Passable',  c:'#b45309'};
    return {t:'Insuffisant', c:'#be123c'};
}

function calc() {
    var c = parseFloat(cc.value)   || 0;
    var e = parseFloat(exam.value) || 0;
    if (cc.value === '' && exam.value === '') { box.style.display='none'; return; }
    var v = c * 0.4 + e * 0.6;
    var m = getMention(v);
    val.textContent = v.toFixed(2);
    val.style.color = m.c;
    men.textContent = m.t;
    men.style.color = m.c;
    box.style.display = 'block';
}

cc.addEventListener('input', calc);
exam.addEventListener('input', calc);
</script>

<jsp:include page="../footer.jsp"/>
