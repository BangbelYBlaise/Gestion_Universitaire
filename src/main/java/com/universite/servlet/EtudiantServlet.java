package com.universite.servlet;

import com.universite.dao.*;
import com.universite.model.Etudiant;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

public class EtudiantServlet extends HttpServlet {

    private final EtudiantDAO etudiantDAO = new EtudiantDAO();
    private final FiliereDAO  filiereDAO  = new FiliereDAO();
    private final NiveauDAO   niveauDAO   = new NiveauDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "nouveau":
                req.setAttribute("filieres", filiereDAO.findAll());
                req.setAttribute("niveaux",  niveauDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/views/etudiant/form.jsp").forward(req, resp);
                break;
            case "modifier":
                req.setAttribute("etudiant", etudiantDAO.findById(Integer.parseInt(req.getParameter("id"))));
                req.setAttribute("filieres", filiereDAO.findAll());
                req.setAttribute("niveaux",  niveauDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/views/etudiant/form.jsp").forward(req, resp);
                break;
            case "supprimer":
                etudiantDAO.delete(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect(req.getContextPath() + "/dashboard/etudiants?msg=supprime");
                return;
            default:
                String keyword = req.getParameter("q");
                if (keyword != null && !keyword.isBlank()) {
                    req.setAttribute("etudiants", etudiantDAO.search(keyword.trim()));
                    req.setAttribute("keyword", keyword);
                } else {
                    req.setAttribute("etudiants", etudiantDAO.findAll());
                }
                req.getRequestDispatcher("/WEB-INF/views/etudiant/liste.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        Etudiant e = buildFromRequest(req);
        boolean ok;
        if ("modifier".equals(action)) {
            e.setId(Integer.parseInt(req.getParameter("id")));
            e.setIdUser(Integer.parseInt(req.getParameter("idUser")));
            ok = etudiantDAO.update(e);
        } else {
            String mdp = req.getParameter("motDePasse");
            if (mdp == null || mdp.isBlank()) mdp = "etudiant123";
            ok = etudiantDAO.insert(e, mdp);
        }
        if (ok) {
            resp.sendRedirect(req.getContextPath() + "/dashboard/etudiants?msg=ok");
        } else {
            req.setAttribute("erreur", "Une erreur est survenue. Verifiez les donnees.");
            req.setAttribute("etudiant", e);
            req.setAttribute("filieres", filiereDAO.findAll());
            req.setAttribute("niveaux",  niveauDAO.findAll());
            req.getRequestDispatcher("/WEB-INF/views/etudiant/form.jsp").forward(req, resp);
        }
    }

    private Etudiant buildFromRequest(HttpServletRequest req) {
        Etudiant e = new Etudiant();
        e.setNom(req.getParameter("nom"));
        e.setPrenom(req.getParameter("prenom"));
        e.setEmail(req.getParameter("email"));
        e.setMatricule(req.getParameter("matricule"));
        String dn = req.getParameter("dateNaissance");
        if (dn != null && !dn.isBlank()) e.setDateNaissance(Date.valueOf(dn));
        e.setSexe(req.getParameter("sexe"));
        e.setTelephone(req.getParameter("telephone"));
        e.setAdresse(req.getParameter("adresse"));
        e.setIdFiliere(Integer.parseInt(req.getParameter("idFiliere")));
        e.setIdNiveau(Integer.parseInt(req.getParameter("idNiveau")));
        String ai = req.getParameter("anneeInscription");
        if (ai != null && !ai.isBlank()) e.setAnneeInscription(Integer.parseInt(ai));
        return e;
    }
}
