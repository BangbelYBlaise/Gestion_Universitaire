package com.universite.dao;

import com.universite.model.UniteEnseignement;
import com.universite.util.DBConnection;
import java.sql.*;
import java.util.*;

public class UEDAO {

    private static final String SELECT_BASE =
        "SELECT ue.*, f.nom_filiere, n.libelle, CONCAT(u.prenom,' ',u.nom) AS nom_enseignant " +
        "FROM unite_enseignement ue " +
        "JOIN filiere f ON ue.id_filiere = f.id_filiere " +
        "JOIN niveau n ON ue.id_niveau = n.id_niveau " +
        "LEFT JOIN enseignant ens ON ue.id_enseignant = ens.id_enseignant " +
        "LEFT JOIN utilisateur u ON ens.id_user = u.id_user ";

    public List<UniteEnseignement> findAll() {
        List<UniteEnseignement> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(SELECT_BASE + "ORDER BY ue.code_ue")) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public UniteEnseignement findById(int id) {
        String sql = SELECT_BASE + "WHERE ue.id_ue = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public boolean insert(UniteEnseignement ue) {
        String sql = "INSERT INTO unite_enseignement (code_ue,nom_ue,credits,coefficient,semestre,id_filiere,id_niveau,id_enseignant) VALUES (?,?,?,?,?,?,?,?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1,ue.getCode()); ps.setString(2,ue.getNom());
            ps.setInt(3,ue.getCredits()); ps.setDouble(4,ue.getCoefficient());
            ps.setInt(5,ue.getSemestre()); ps.setInt(6,ue.getIdFiliere());
            ps.setInt(7,ue.getIdNiveau());
            if (ue.getIdEnseignant() > 0) ps.setInt(8, ue.getIdEnseignant());
            else ps.setNull(8, Types.INTEGER);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean update(UniteEnseignement ue) {
        String sql = "UPDATE unite_enseignement SET code_ue=?,nom_ue=?,credits=?,coefficient=?,semestre=?,id_filiere=?,id_niveau=?,id_enseignant=? WHERE id_ue=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1,ue.getCode()); ps.setString(2,ue.getNom());
            ps.setInt(3,ue.getCredits()); ps.setDouble(4,ue.getCoefficient());
            ps.setInt(5,ue.getSemestre()); ps.setInt(6,ue.getIdFiliere());
            ps.setInt(7,ue.getIdNiveau());
            if (ue.getIdEnseignant() > 0) ps.setInt(8, ue.getIdEnseignant());
            else ps.setNull(8, Types.INTEGER);
            ps.setInt(9,ue.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM unite_enseignement WHERE id_ue = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public int count() {
        String sql = "SELECT COUNT(*) FROM unite_enseignement";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    private UniteEnseignement mapRow(ResultSet rs) throws SQLException {
        UniteEnseignement ue = new UniteEnseignement();
        ue.setId(rs.getInt("id_ue"));
        ue.setCode(rs.getString("code_ue"));
        ue.setNom(rs.getString("nom_ue"));
        ue.setCredits(rs.getInt("credits"));
        ue.setCoefficient(rs.getDouble("coefficient"));
        ue.setSemestre(rs.getInt("semestre"));
        ue.setIdFiliere(rs.getInt("id_filiere"));
        ue.setNomFiliere(rs.getString("nom_filiere"));
        ue.setIdNiveau(rs.getInt("id_niveau"));
        ue.setLibelleNiveau(rs.getString("libelle"));
        ue.setIdEnseignant(rs.getInt("id_enseignant"));
        ue.setNomEnseignant(rs.getString("nom_enseignant"));
        return ue;
    }
}
