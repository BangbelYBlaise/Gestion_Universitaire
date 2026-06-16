package com.universite.servlet;

import com.universite.dao.*;
import com.universite.model.Note;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class NoteServlet extends HttpServlet {

    private final NoteDAO     noteDAO     = new NoteDAO();
    private final EtudiantDAO etudiantDAO = new EtudiantDAO();
    private final UEDAO       ueDAO       = new UEDAO();

    private static final String ANNEE_COURANTE = "2024-2025";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";
        String annee = req.getParameter("annee");
        if (annee == null || annee.isBlank()) annee = ANNEE_COURANTE;

        switch (action) {
            case "saisir":
                req.setAttribute("etudiants", etudiantDAO.findAll());
                req.setAttribute("ueList",    ueDAO.findAll());
                req.setAttribute("annee",     annee);
                req.getRequestDispatcher("/WEB-INF/views/note/form.jsp").forward(req, resp);
                break;
            case "supprimer":
                noteDAO.delete(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect(req.getContextPath() + "/dashboard/notes?msg=supprime&annee=" + annee);
                return;
            default:
                req.setAttribute("notes", noteDAO.findAll(annee));
                req.setAttribute("annee", annee);
                req.getRequestDispatcher("/WEB-INF/views/note/liste.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Note note = new Note();
        note.setIdEtudiant(Integer.parseInt(req.getParameter("idEtudiant")));
        note.setIdUE(Integer.parseInt(req.getParameter("idUE")));
        note.setNoteCC(Double.parseDouble(req.getParameter("noteCC")));
        note.setNoteExam(Double.parseDouble(req.getParameter("noteExam")));
        String annee = req.getParameter("annee");
        if (annee == null || annee.isBlank()) annee = ANNEE_COURANTE;
        note.setAnneeAcad(annee);
        boolean ok = noteDAO.insertOrUpdate(note);
        resp.sendRedirect(req.getContextPath() + "/dashboard/notes?msg=" + (ok ? "ok" : "err") + "&annee=" + annee);
    }
}
