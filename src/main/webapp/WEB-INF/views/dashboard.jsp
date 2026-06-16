<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Tableau de bord" />
<jsp:include page="header.jsp"/>

<!-- HERO BANNER -->
<div style="background:linear-gradient(135deg,#1a56db 0%,#6c3fc5 100%);border-radius:16px;padding:32px 36px;margin-bottom:28px;color:#fff;display:flex;justify-content:space-between;align-items:center;">
    <div>
        <div style="font-size:1.7rem;font-weight:800;margin-bottom:6px">
            Bienvenue, ${sessionScope.user.prenom} !
        </div>
        <div style="opacity:.85;font-size:1rem">
            Systeme de gestion universitaire &mdash; Annee academique <strong>2025-2026</strong>
        </div>
        <div style="margin-top:14px;display:flex;gap:10px;flex-wrap:wrap">
            <a href="${pageContext.request.contextPath}/dashboard/etudiants?action=nouveau"
               style="background:#fff;color:#1a56db;padding:9px 18px;border-radius:8px;text-decoration:none;font-weight:700;font-size:.9rem;display:inline-flex;align-items:center;gap:6px">
                &#43; Nouvel etudiant
            </a>
            <a href="${pageContext.request.contextPath}/dashboard/notes?action=saisir"
               style="background:rgba(255,255,255,.18);color:#fff;padding:9px 18px;border-radius:8px;text-decoration:none;font-weight:600;font-size:.9rem;display:inline-flex;align-items:center;gap:6px;border:1px solid rgba(255,255,255,.4)">
                &#43; Saisir une note
            </a>
        </div>
    </div>
    <div style="font-size:5rem;opacity:.25;user-select:none">&#127979;</div>
</div>

<!-- STATS CARDS -->
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:16px;margin-bottom:28px">

    <a href="${pageContext.request.contextPath}/dashboard/etudiants" style="text-decoration:none">
        <div class="stat-card" style="border-top:4px solid #1a56db;transition:transform .15s;cursor:pointer" onmouseover="this.style.transform='translateY(-4px)'" onmouseout="this.style.transform='translateY(0)'">
            <div class="stat-icon blue">&#127890;</div>
            <div>
                <div class="stat-value" style="color:#1a56db">${nbEtudiants}</div>
                <div class="stat-label">Etudiants inscrits</div>
            </div>
        </div>
    </a>

    <a href="${pageContext.request.contextPath}/dashboard/enseignants" style="text-decoration:none">
        <div class="stat-card" style="border-top:4px solid #057a55;transition:transform .15s;cursor:pointer" onmouseover="this.style.transform='translateY(-4px)'" onmouseout="this.style.transform='translateY(0)'">
            <div class="stat-icon green">&#128104;</div>
            <div>
                <div class="stat-value" style="color:#057a55">${nbEnseignants}</div>
                <div class="stat-label">Enseignants</div>
            </div>
        </div>
    </a>

    <a href="${pageContext.request.contextPath}/dashboard/filieres" style="text-decoration:none">
        <div class="stat-card" style="border-top:4px solid #d97706;transition:transform .15s;cursor:pointer" onmouseover="this.style.transform='translateY(-4px)'" onmouseout="this.style.transform='translateY(0)'">
            <div class="stat-icon orange">&#127979;</div>
            <div>
                <div class="stat-value" style="color:#d97706">${nbFilieres}</div>
                <div class="stat-label">Filieres</div>
            </div>
        </div>
    </a>

    <a href="${pageContext.request.contextPath}/dashboard/ue" style="text-decoration:none">
        <div class="stat-card" style="border-top:4px solid #6c3fc5;transition:transform .15s;cursor:pointer" onmouseover="this.style.transform='translateY(-4px)'" onmouseout="this.style.transform='translateY(0)'">
            <div class="stat-icon purple">&#128218;</div>
            <div>
                <div class="stat-value" style="color:#6c3fc5">${nbUE}</div>
                <div class="stat-label">Unites d enseignement</div>
            </div>
        </div>
    </a>

    <a href="${pageContext.request.contextPath}/dashboard/notes" style="text-decoration:none">
        <div class="stat-card" style="border-top:4px solid #c81e1e;transition:transform .15s;cursor:pointer" onmouseover="this.style.transform='translateY(-4px)'" onmouseout="this.style.transform='translateY(0)'">
            <div class="stat-icon red">&#128221;</div>
            <div>
                <div class="stat-value" style="color:#c81e1e">${nbNotes}</div>
                <div class="stat-label">Notes enregistrees</div>
            </div>
        </div>
    </a>

</div>

<!-- ACTIONS RAPIDES + FORMULAIRE RAPIDE -->
<div style="display:grid;grid-template-columns:1fr 1fr;gap:20px;margin-bottom:20px">

    <!-- Bloc Ajouter etudiant rapide -->
    <div class="card">
        <div class="card-header" style="background:linear-gradient(90deg,#1a56db,#3b82f6);color:#fff">
            <h2 style="color:#fff">&#43; Ajout rapide etudiant</h2>
        </div>
        <div style="padding:20px">
            <form action="${pageContext.request.contextPath}/dashboard/etudiants" method="post">
                <input type="hidden" name="action" value="ajouter">
                <div style="display:grid;grid-template-columns:1fr 1fr;gap:10px;margin-bottom:10px">
                    <div class="form-group">
                        <label>Nom *</label>
                        <input type="text" name="nom" required placeholder="Nom">
                    </div>
                    <div class="form-group">
                        <label>Prenom *</label>
                        <input type="text" name="prenom" required placeholder="Prenom">
                    </div>
                    <div class="form-group">
                        <label>Email *</label>
                        <input type="email" name="email" required placeholder="email@etudiant.td">
                    </div>
                    <div class="form-group">
                        <label>Matricule *</label>
                        <input type="text" name="matricule" required placeholder="ETU-2025-XXX">
                    </div>
                    <div class="form-group">
                        <label>Filiere *</label>
                        <select name="idFiliere" required>
                            <option value="">-- Choisir --</option>
                            <c:forEach var="f" items="${filieres}">
                                <option value="${f.id}">${f.code} - ${f.nom}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Niveau *</label>
                        <select name="idNiveau" required>
                            <option value="">-- Choisir --</option>
                            <c:forEach var="n" items="${niveaux}">
                                <option value="${n.id}">${n.libelle}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Sexe</label>
                        <select name="sexe">
                            <option value="M">Masculin</option>
                            <option value="F">Feminin</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Annee inscription</label>
                        <input type="number" name="anneeInscription" value="2025" min="2000" max="2099">
                    </div>
                </div>
                <input type="hidden" name="telephone" value="">
                <input type="hidden" name="adresse" value="">
                <input type="hidden" name="dateNaissance" value="">
                <button type="submit" class="btn btn-primary" style="width:100%;justify-content:center;margin-top:4px">
                    Enregistrer l etudiant
                </button>
            </form>
        </div>
    </div>

    <!-- Bloc Saisir note rapide -->
    <div>
        <div class="card" style="margin-bottom:20px">
            <div class="card-header" style="background:linear-gradient(90deg,#d97706,#f59e0b);color:#fff">
                <h2 style="color:#fff">&#43; Saisie rapide note</h2>
            </div>
            <div style="padding:20px">
                <form action="${pageContext.request.contextPath}/dashboard/notes" method="post">
                    <input type="hidden" name="annee" value="2025-2026">
                    <div style="display:flex;flex-direction:column;gap:10px">
                        <div class="form-group">
                            <label>Etudiant *</label>
                            <select name="idEtudiant" required>
                                <option value="">-- Choisir --</option>
                                <c:forEach var="e" items="${etudiants}">
                                    <option value="${e.id}">[${e.matricule}] ${e.nomComplet}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Unite d enseignement *</label>
                            <select name="idUE" required>
                                <option value="">-- Choisir --</option>
                                <c:forEach var="ue" items="${ueList}">
                                    <option value="${ue.id}">[${ue.code}] ${ue.nom}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div style="display:grid;grid-template-columns:1fr 1fr;gap:10px">
                            <div class="form-group">
                                <label>Note CC (40%)</label>
                                <input type="number" name="noteCC" id="dCC" min="0" max="20" step="0.25" required placeholder="0-20">
                            </div>
                            <div class="form-group">
                                <label>Note Examen (60%)</label>
                                <input type="number" name="noteExam" id="dEX" min="0" max="20" step="0.25" required placeholder="0-20">
                            </div>
                        </div>
                        <div style="background:#f0f9ff;border-radius:6px;padding:8px 12px;font-size:.85rem;color:#1e40af">
                            Finale = <strong id="dPrev">---</strong> / 20
                        </div>
                        <button type="submit" class="btn btn-warning" style="width:100%;justify-content:center">
                            Enregistrer la note
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Info systeme -->
        <div class="card">
            <div class="card-header"><h2>&#8505; Informations</h2></div>
            <div style="padding:16px;font-size:.88rem;line-height:2.2">
                <p><strong>Application :</strong> Gestion Universite ENASTIC</p>
                <p><strong>Cours :</strong> Java Avancee JSP/Servlet</p>
                <p><strong>Connecte :</strong>
                    <span class="badge badge-info">${sessionScope.role}</span>
                    ${sessionScope.user.nomComplet}
                </p>
            </div>
        </div>
    </div>

</div>

<script>
var dcc = document.getElementById('dCC');
var dex = document.getElementById('dEX');
function calcD() {
    var v = (parseFloat(dcc.value)||0)*0.4 + (parseFloat(dex.value)||0)*0.6;
    document.getElementById('dPrev').textContent = v ? v.toFixed(2) : '---';
}
if(dcc) dcc.addEventListener('input', calcD);
if(dex) dex.addEventListener('input', calcD);
</script>

<jsp:include page="footer.jsp"/>
