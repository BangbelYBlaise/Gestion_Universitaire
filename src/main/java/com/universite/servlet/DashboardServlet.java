package com.universite.servlet;

import com.universite.dao.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * Servlet du tableau de bord
 * Charge les statistiques et les listes pour les formulaires rapides
 */
public class DashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Statistiques
        req.setAttribute("nbEtudiants",   new EtudiantDAO().count());
        req.setAttribute("nbEnseignants", new EnseignantDAO().count());
        req.setAttribute("nbFilieres",    new FiliereDAO().count());
        req.setAttribute("nbUE",          new UEDAO().count());
        req.setAttribute("nbNotes",       new NoteDAO().count());

        // Listes pour formulaires rapides du dashboard
        req.setAttribute("filieres",  new FiliereDAO().findAll());
        req.setAttribute("niveaux",   new NiveauDAO().findAll());
        req.setAttribute("etudiants", new EtudiantDAO().findAll());
        req.setAttribute("ueList",    new UEDAO().findAll());

        req.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(req, resp);
    }
}
