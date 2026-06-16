package com.universite.servlet;

import com.universite.dao.*;
import com.universite.model.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class ReleveServlet extends HttpServlet {

    private final EtudiantDAO etudiantDAO = new EtudiantDAO();
    private final NoteDAO     noteDAO     = new NoteDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String annee = req.getParameter("annee");
        if (annee == null || annee.isBlank()) annee = "2024-2025";

        String idStr = req.getParameter("idEtudiant");
        if (idStr != null && !idStr.isBlank()) {
            int      idEtudiant = Integer.parseInt(idStr);
            Etudiant etudiant   = etudiantDAO.findById(idEtudiant);
            List<Note> notes    = noteDAO.findByEtudiant(idEtudiant, annee);
            double moyenne      = noteDAO.getMoyenneEtudiant(idEtudiant, annee);
            req.setAttribute("etudiant", etudiant);
            req.setAttribute("notes",    notes);
            req.setAttribute("moyenne",  String.format("%.2f", moyenne));
            req.setAttribute("annee",    annee);
            req.setAttribute("mention",  getMention(moyenne));
        }
        req.setAttribute("etudiants", etudiantDAO.findAll());
        req.setAttribute("annee",     annee);
        req.getRequestDispatcher("/WEB-INF/views/releve/releve.jsp").forward(req, resp);
    }

    private String getMention(double m) {
        if (m >= 16) return "Tres Bien";
        if (m >= 14) return "Bien";
        if (m >= 12) return "Assez Bien";
        if (m >= 10) return "Passable";
        return "Insuffisant";
    }
}
