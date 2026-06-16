package com.universite.servlet;

import com.universite.dao.EnseignantDAO;
import com.universite.model.Enseignant;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class EnseignantServlet extends HttpServlet {
    private final EnseignantDAO dao = new EnseignantDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";
        switch (action) {
            case "nouveau":
                req.getRequestDispatcher("/WEB-INF/views/enseignant/form.jsp").forward(req, resp);
                break;
            case "modifier":
                req.setAttribute("enseignant", dao.findById(Integer.parseInt(req.getParameter("id"))));
                req.getRequestDispatcher("/WEB-INF/views/enseignant/form.jsp").forward(req, resp);
                break;
            case "supprimer":
                dao.delete(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect(req.getContextPath() + "/dashboard/enseignants?msg=supprime");
                return;
            default:
                String keyword = req.getParameter("q");
                if (keyword != null && !keyword.isBlank()) {
                    req.setAttribute("enseignants", dao.search(keyword.trim()));
                    req.setAttribute("keyword", keyword);
                } else {
                    req.setAttribute("enseignants", dao.findAll());
                }
                req.getRequestDispatcher("/WEB-INF/views/enseignant/liste.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        Enseignant ens = new Enseignant();
        ens.setNom(req.getParameter("nom"));
        ens.setPrenom(req.getParameter("prenom"));
        ens.setEmail(req.getParameter("email"));
        ens.setMatricule(req.getParameter("matricule"));
        ens.setSpecialite(req.getParameter("specialite"));
        ens.setGrade(req.getParameter("grade"));
        ens.setTelephone(req.getParameter("telephone"));
        boolean ok;
        if ("modifier".equals(action)) {
            ens.setId(Integer.parseInt(req.getParameter("id")));
            ens.setIdUser(Integer.parseInt(req.getParameter("idUser")));
            ok = dao.update(ens);
        } else {
            String mdp = req.getParameter("motDePasse");
            if (mdp == null || mdp.isBlank()) mdp = "enseignant123";
            ok = dao.insert(ens, mdp);
        }
        if (ok) resp.sendRedirect(req.getContextPath() + "/dashboard/enseignants?msg=ok");
        else {
            req.setAttribute("erreur", "Erreur lors de l enregistrement.");
            req.setAttribute("enseignant", ens);
            req.getRequestDispatcher("/WEB-INF/views/enseignant/form.jsp").forward(req, resp);
        }
    }
}
