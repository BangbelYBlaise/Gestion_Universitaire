package com.universite.servlet;

import com.universite.dao.*;
import com.universite.model.UniteEnseignement;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class UEServlet extends HttpServlet {
    private final UEDAO         ueDAO         = new UEDAO();
    private final FiliereDAO    filiereDAO    = new FiliereDAO();
    private final NiveauDAO     niveauDAO     = new NiveauDAO();
    private final EnseignantDAO enseignantDAO = new EnseignantDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";
        switch (action) {
            case "nouveau":
                chargerListes(req);
                req.getRequestDispatcher("/WEB-INF/views/ue/form.jsp").forward(req, resp);
                break;
            case "modifier":
                req.setAttribute("ue", ueDAO.findById(Integer.parseInt(req.getParameter("id"))));
                chargerListes(req);
                req.getRequestDispatcher("/WEB-INF/views/ue/form.jsp").forward(req, resp);
                break;
            case "supprimer":
                ueDAO.delete(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect(req.getContextPath() + "/dashboard/ue?msg=supprime");
                return;
            default:
                req.setAttribute("ueList", ueDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/views/ue/liste.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        UniteEnseignement ue = new UniteEnseignement();
        ue.setCode(req.getParameter("code"));
        ue.setNom(req.getParameter("nom"));
        String cr = req.getParameter("credits");
        ue.setCredits(cr != null && !cr.isBlank() ? Integer.parseInt(cr) : 3);
        String co = req.getParameter("coefficient");
        ue.setCoefficient(co != null && !co.isBlank() ? Double.parseDouble(co) : 1.0);
        String sm = req.getParameter("semestre");
        ue.setSemestre(sm != null && !sm.isBlank() ? Integer.parseInt(sm) : 1);
        ue.setIdFiliere(Integer.parseInt(req.getParameter("idFiliere")));
        ue.setIdNiveau(Integer.parseInt(req.getParameter("idNiveau")));
        String idEns = req.getParameter("idEnseignant");
        ue.setIdEnseignant(idEns != null && !idEns.isBlank() ? Integer.parseInt(idEns) : 0);

        boolean ok;
        if ("modifier".equals(req.getParameter("action"))) {
            ue.setId(Integer.parseInt(req.getParameter("id")));
            ok = ueDAO.update(ue);
        } else {
            ok = ueDAO.insert(ue);
        }
        if (ok) resp.sendRedirect(req.getContextPath() + "/dashboard/ue?msg=ok");
        else {
            req.setAttribute("erreur", "Erreur lors de l enregistrement.");
            req.setAttribute("ue", ue);
            chargerListes(req);
            req.getRequestDispatcher("/WEB-INF/views/ue/form.jsp").forward(req, resp);
        }
    }

    private void chargerListes(HttpServletRequest req) {
        req.setAttribute("filieres",    filiereDAO.findAll());
        req.setAttribute("niveaux",     niveauDAO.findAll());
        req.setAttribute("enseignants", enseignantDAO.findAll());
    }
}
