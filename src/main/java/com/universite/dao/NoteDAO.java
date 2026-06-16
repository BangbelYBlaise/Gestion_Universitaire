package com.universite.dao;

import com.universite.model.Note;
import com.universite.util.DBConnection;
import java.sql.*;
import java.util.*;

public class NoteDAO {

    private static final String SELECT_BASE =
        "SELECT n.*, CONCAT(u.prenom,' ',u.nom) AS nom_etudiant, e.matricule, " +
        "ue.code_ue, ue.nom_ue, ue.coefficient " +
        "FROM note n " +
        "JOIN etudiant e ON n.id_etudiant = e.id_etudiant " +
        "JOIN utilisateur u ON e.id_user = u.id_user " +
        "JOIN unite_enseignement ue ON n.id_ue = ue.id_ue ";

    public List<Note> findAll(String anneeAcad) {
        List<Note> list = new ArrayList<>();
        String sql = SELECT_BASE + "WHERE n.annee_acad = ? ORDER BY u.nom, ue.code_ue";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, anneeAcad);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<Note> findByEtudiant(int idEtudiant, String anneeAcad) {
        List<Note> list = new ArrayList<>();
        String sql = SELECT_BASE +
            "WHERE n.id_etudiant = ? AND n.annee_acad = ? ORDER BY ue.semestre, ue.code_ue";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idEtudiant); ps.setString(2, anneeAcad);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public boolean insertOrUpdate(Note note) {
        String checkSql = "SELECT id_note FROM note WHERE id_etudiant=? AND id_ue=? AND annee_acad=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement psCheck = conn.prepareStatement(checkSql)) {
            psCheck.setInt(1, note.getIdEtudiant());
            psCheck.setInt(2, note.getIdUE());
            psCheck.setString(3, note.getAnneeAcad());
            ResultSet rs = psCheck.executeQuery();
            if (rs.next()) {
                int idNote = rs.getInt("id_note");
                String updateSql = "UPDATE note SET note_cc=?, note_exam=? WHERE id_note=?";
                PreparedStatement psUpd = conn.prepareStatement(updateSql);
                psUpd.setDouble(1, note.getNoteCC());
                psUpd.setDouble(2, note.getNoteExam());
                psUpd.setInt(3, idNote);
                return psUpd.executeUpdate() > 0;
            } else {
                String insertSql = "INSERT INTO note (id_etudiant,id_ue,note_cc,note_exam,annee_acad) VALUES (?,?,?,?,?)";
                PreparedStatement psIns = conn.prepareStatement(insertSql);
                psIns.setInt(1, note.getIdEtudiant());
                psIns.setInt(2, note.getIdUE());
                psIns.setDouble(3, note.getNoteCC());
                psIns.setDouble(4, note.getNoteExam());
                psIns.setString(5, note.getAnneeAcad());
                return psIns.executeUpdate() > 0;
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean delete(int idNote) {
        String sql = "DELETE FROM note WHERE id_note = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idNote);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public double getMoyenneEtudiant(int idEtudiant, String anneeAcad) {
        String sql = "SELECT SUM(n.note_finale * ue.coefficient) / SUM(ue.coefficient) AS moyenne " +
                     "FROM note n JOIN unite_enseignement ue ON n.id_ue = ue.id_ue " +
                     "WHERE n.id_etudiant = ? AND n.annee_acad = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idEtudiant); ps.setString(2, anneeAcad);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getDouble("moyenne");
        } catch (SQLException e) { e.printStackTrace(); }
        return 0.0;
    }

    public int count() {
        String sql = "SELECT COUNT(*) FROM note";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    private Note mapRow(ResultSet rs) throws SQLException {
        Note n = new Note();
        n.setId(rs.getInt("id_note"));
        n.setIdEtudiant(rs.getInt("id_etudiant"));
        n.setNomEtudiant(rs.getString("nom_etudiant"));
        n.setMatriculeEtudiant(rs.getString("matricule"));
        n.setIdUE(rs.getInt("id_ue"));
        n.setCodeUE(rs.getString("code_ue"));
        n.setNomUE(rs.getString("nom_ue"));
        n.setCoefficient(rs.getDouble("coefficient"));
        n.setNoteCC(rs.getDouble("note_cc"));
        n.setNoteExam(rs.getDouble("note_exam"));
        n.setNoteFinale(rs.getDouble("note_finale"));
        n.setAnneeAcad(rs.getString("annee_acad"));
        return n;
    }
}
