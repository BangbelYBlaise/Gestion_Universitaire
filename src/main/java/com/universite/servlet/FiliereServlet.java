package com.universite.servlet;

import com.universite.dao.FiliereDAO;
import com.universite.model.Filiere;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class FiliereServlet extends HttpServlet {
    private final FiliereDAO dao = new FiliereDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";
        switch (action) {
            case "nouveau":
                req.getRequestDispatcher("/WEB-INF/views/filiere/form.jsp").forward(req, resp);
                break;
            case "modifier":
                req.setAttribute("filiere", dao.findById(Integer.parseInt(req.getParameter("id"))));
                req.getRequestDispatcher("/WEB-INF/views/filiere/form.jsp").forward(req, resp);
                break;
            case "supprimer":
                dao.delete(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect(req.getContextPath() + "/dashboard/filieres?msg=supprime");
                return;
            default:
                req.setAttribute("filieres", dao.findAll());
                req.getRequestDispatcher("/WEB-INF/views/filiere/liste.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Filiere f = new Filiere();
        f.setNom(req.getParameter("nom"));
        f.setCode(req.getParameter("code"));
        f.setDescription(req.getParameter("description"));
        boolean ok;
        if ("modifier".equals(req.getParameter("action"))) {
            f.setId(Integer.parseInt(req.getParameter("id")));
            ok = dao.update(f);
        } else {
            ok = dao.insert(f);
        }
        if (ok) resp.sendRedirect(req.getContextPath() + "/dashboard/filieres?msg=ok");
        else {
            req.setAttribute("erreur", "Erreur lors de l enregistrement.");
            req.setAttribute("filiere", f);
            req.getRequestDispatcher("/WEB-INF/views/filiere/form.jsp").forward(req, resp);
        }
    }
}
